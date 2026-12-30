# 10. The built-in apps

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

The small programs people expect to find on any computer: an editor, notes, a calculator, a clock, photos, a
player. They make Benchtop useful on day one, even for someone with no services of their own. Done means each
one opens at once, does its few things well, works with a thumb, and never loses anything the user made.

They're kept small on purpose. If the user runs something bigger for the same job, such as a photo library or a
document editor, that belongs in the drawer beside these.

## Shape

### The set

| App | Id | What it's for |
|---|---|---|
| System Monitor | `monitor` | What the machine is doing, and restarting services |
| Text Editor | `editor` | Open, write and save text files |
| Notes | `notes` | Quick notes that save themselves |
| Calculator | `calculator` | Standard and scientific, with a history |
| Clock | `clock` | World clock, timer, stopwatch |
| Photos | `photos` | Every picture in the user's folder |
| Media Player | `player` | Their music and videos |
| Paint | `paint` | Draw, or mark up a picture |
| Weather | `weather` | Now, by the hour, and the week |
| News | `news` | Headlines by subject or by keyword |
| Voice Recorder | `recorder` | Record from this device's microphone |
| Solitaire | `solitaire` | Klondike |
| Minesweeper | `mines` | Three sizes |
| Settings | `settings` | `docs/12-settings.md` |

Their icons are in `art/app-icons.json`, under the same ids. The user can hide any of them, so build the whole
set unless they said in the interview to leave some out.

### How an app is built

- **Each app is a page of the Benchtop server,** shown in a frame like any other app. All of them share one
  small HTML shell, one stylesheet and one file of helpers. An app adds a single script of its own.
- **One list on the server** holds each app's id, name and description. Adding an app is a line in that list, a
  script and an icon. A Benchtop that's already open picks it up at its next refresh.
- They're behind the same gate and lock as the page around them.
- **The shared helpers** do the jobs every app needs, so they all behave alike: calls to the server that turn
  errors into a sentence, buttons and switches, a dialog, a small message at the bottom, the open and save
  dialogs, saved drafts, and the user's accent and clock style.
- **Layout goes by the window's width,** as `docs/04-look.md` says. Notes shows its list and the note side by
  side in a wide window, and one at a time in a narrow one.
- Sizes on buttons and touch come from `docs/04-look.md` as well.

**Messages between an app and the page around it.** Each side checks that a message comes from Benchtop's own
address and from the frame or parent it expects, and ignores everything else. `docs/08-services.md` has the
exact form of each message.

| Direction | Says | When |
|---|---|---|
| App to page | the user is active | At most every 10 seconds, on a click, key, touch, scroll or movement. It's what stops the idle lock while they work in an app (`docs/07-lock.md`) |
| App to page | lock now | Alt+Shift+L was pressed inside the app |
| App to page | do something on this screen | From Settings, such as "tidy up icons". A short fixed list |
| Page to app | open this | A file from search, or a service from a notification |
| Page to app | you're shown, or hidden | `docs/05-desktop.md` |
| Page to app, on a phone | did you have something to close? | Back was pressed. See below |
| Everyone, on this browser | settings changed | A `BroadcastChannel`. Each page reads the settings again |

**Opening an app at something.** A new window gets it in the address: `?open=notes/ideas.md`. An app that's
already open gets a message, because reloading it could cost unsaved text. The app then does what it would do if
the user had picked that file: the editor asks about unsaved changes first.

**Back, on a phone.** It closes what's open inside the app before it leaves the app (`docs/06-phone.md`). Each
built-in app offers one function that closes the newest such thing and answers yes, or answers no if there's
nothing: a dialog first, then a note back to the list, a picture back to the pictures, a search back to the feeds,
a Settings section back to the sections. The page around it calls that function directly, since it's the same site. In a tab of its own, an app
uses the browser's history as usual.

**Work is never lost by closing a window.** Closing throws the page away without asking, so an app that holds
unsaved work keeps a draft in the browser's storage as the user types, and brings it back next time. Storage can
be full or blocked. The app has to work without it.

**When something is hidden, it rests.** Regular requests and redrawing stop while the page isn't visible.

### The user's files

The apps open and save in the one folder the user chose. There's no import, and no second copy: a drawing saved
in Paint is in their files a moment later. The security rules for this are in `docs/03-security.md`, and they
aren't optional.

| Job | Notes |
|---|---|
| List a folder | Folders first, then files with size and date. Can show one kind only |
| Index a kind | Every picture, or all sound and video, newest first. Walk the folder when asked. A few thousand files take milliseconds, so there's no index to maintain |
| Search | By name and folder, and inside notes. How the results are ordered is in `docs/05-desktop.md` |
| Send a file | Known picture, sound and video types only, and in parts when the browser asks for a part. Without that a video can't be skipped through, and Safari won't play it |
| Small picture | A JPEG up to 360px, made on first request and kept in a cache folder by path, date and size. Turn it the way the camera says. See-through parts go on `panel` |
| Read text | Up to 2 MB, UTF-8. Also gives a **version**, line-ending style, and whether it can be changed |
| Save text | Sends that version back. See below |
| Save a drawing or recording | Checks that the contents match the type. A name that's taken gets a number: `drawing (2).png` |

**Saving text safely.** The version is the file's modified time in nanoseconds, sent as a string because the
number is too long for JavaScript to hold exactly. Take it before reading the file, not after.

- The version matches: write the new file and replace the old one in one step, as `docs/02-architecture.md` says
  for the state file. Keep its permissions.
- It doesn't match: answer 409 and change nothing. The AI in the console edits these same files, so this
  happens.
- No version sent: it's a new file. If the name exists, answer 409 and say that it exists.
- The user has been asked and wants theirs: save with an explicit "replace".
- If the file had Windows line endings, put them back. A browser's text box drops them without a word.

**The open and save dialogs** show one folder at a time, with the path across the top as buttons. Picking a file
in the save dialog fills in its name. Remember nothing about them except the folder of the file that's open.

### Text Editor

Plain text only, in a fixed-width face. New, Open, Save, Save as, Find, and Wrap.

- The name of the file is in the toolbar, with a dot in front while it has unsaved changes. A line at the bottom
  shows the line, the column, how much is selected, the folder, and "Read only" when it is.
- Keep a draft 400ms after typing stops, and again as the page closes. When it comes back, say so and offer
  Discard.
- It opens with the last file, as most editors do.
- **When the file changed somewhere else,** ask: Load that version, Save mine as, or Replace it with mine.
- Leaving a file with changes asks: Don't save, Cancel, Save.
- Find and replace: next, previous, replace, replace all, and a count. A text box doesn't scroll to a selection
  made by code, so work out the line and scroll there.
- Replace through the browser's own insert command, so that Ctrl+Z still undoes it.
- Tab types four spaces. Ctrl+S, Ctrl+Shift+S, Ctrl+O and Ctrl+F work.

### Notes

Each note is an ordinary `.md` file in a `notes` folder. Its first line is its title. There's no Save button.

- Save 700ms after typing stops, when the window is hidden, and before switching to another note. One save at a
  time. Show "Saving…" and "Saved".
- A new note becomes a file only once something is written in it.
- If a save fails, keep the text as a draft and try again every 4 seconds, saying so. A draft that never got to
  the server is put back into its note next time.
- **Changed on another device:** offer Keep both, or Use the other one. First check whether the text on the
  server is the same as this one. If it is, the last save arrived and only its answer was lost, so there's
  nothing to ask.
- **Deleting** moves the note to an `archive` folder, and the message says so. Its name gets the date in front.
  After 90 days Benchtop may remove it, but only files it put there itself.
- A search box filters the list. The list refreshes every 30 seconds, so a note written on the phone turns up on
  the computer.

### Calculator

The user types or taps a whole sum and sees the answer as they go. Enter or `=` puts it in the history. Tapping
an old answer uses it again.

- Write a small parser for it. Never run what's typed as code. The page's own security policy blocks that
  anyway.
- Understand `+ - × ÷ ^ % !`, brackets, a missing last bracket, `2(3)` and `2pi`.
- **Percent works as on a desk calculator:** `200 + 10%` is 220.
- Scientific, behind a button: sine, cosine and tangent with their inverses, roots, logs, pi, e, the last
  answer, and a switch for degrees or radians.
- Round what's shown to 12 digits. That hides the leftovers of binary arithmetic (`0.1 + 0.2`) and nothing real.
- An unfinished sum shows no error while it's being typed. Only Enter complains.
- After `=`, a digit starts a new sum and an operator carries on from the answer.
- On a phone, its own keys are the keyboard: set `inputmode="none"` on the box.
- Copy puts the plain number on the clipboard. The last 50 sums are kept, on this device.

### Clock

- **World clock:** the time here, large, and a list of cities with their time, weekday and difference from here.
  Add one by typing. The browser knows the time zones, so there's no list to maintain. Cities are saved on the
  server.
- **Timer:** hours, minutes and seconds, or one tap for 1, 3, 5, 10, 15, 30 or 60 minutes. Pause and reset.
- **Stopwatch,** with laps.

**Save when they started, not how far they've got.** They then stay right while the window is hidden, and carry
on if it's closed and opened again. The timer rings with the Clock window closed too, as long as Benchtop is
open on that device. `docs/11-notifications.md` has the details. Say so under the timer, in those words.

Don't add an alarm clock. A page can't ring once it's closed, and an alarm that rings only sometimes is worse
than none.

Browsers allow sound only after a tap, so get the sound ready when Start is pressed.

### Photos

A grid of every picture in the user's folder, newest first, or one folder at a time, with a search box.

- The grid uses the small pictures. The real file is fetched only when one is opened, with the small one shown
  until it arrives.
- Draw 60 at a time and more as the user scrolls. If a small picture can't be made, show the name.
- One picture: next and previous by button, arrow key or swipe. Zoom with the wheel, two fingers, a double-click
  or the buttons, up to 12 times, keeping the point under the pointer still. Drag to move around. Download.

### Media Player

A list of the user's sound and video, sorted by name so that track 2 comes before track 10. All, Music or
Videos, and a search box.

- Play, pause, next, previous, position, volume, shuffle, and full screen for video. Previous starts the track
  again if it's more than 4 seconds in.
- It keeps playing while other apps are in front, minimized or not, and while Benchtop is locked. Principle 1
  makes that work by itself.
- Fill in the browser's media session, so that a phone's lock screen and a keyboard's media keys control it.
- Not every browser can play every file. When one can't, say which file. Don't skip on in silence.

### Paint

Pen, eraser, line, rectangle, oval, fill, text, ten colours and any other, sizes 1 to 60, undo and redo.

- Start with a blank sheet (landscape, portrait, square or wallpaper) or open a picture to mark it up.
- **Saving always makes a new PNG.** The photo that was drawn on is never changed. Suggest "name edited.png".
- Preview shapes on a second canvas on top, and stamp them on release. Shift makes a square or a circle.
- Limit undo by memory and not by number of steps: about 200 MB, and from 3 to 40 steps. Each step is a copy of
  the whole sheet.
- Shrink pictures over 4000px on the long side. Phones run out of canvas beyond that.
- Fill accepts colours close to the one that was tapped, so that it reaches the soft edges of lines.
- Keep a draft when the sheet is small enough for the browser's storage. Ask before throwing away one that isn't
  saved.

### Weather

- The first time, it asks **Where?** and searches for the town. Never guess the place from the user's
  connection.
- Now: temperature, what it feels like, wind, humidity, sunrise and sunset. Then the next 24 hours, and seven
  days with the range drawn as a bar, so that a warm day stands out.
- Fahrenheit or Celsius, chosen in the app. The place and the unit are saved on the server.
- **The server fetches the forecast** and keeps it for 15 minutes, for every device. Send only the position,
  rounded to two decimals (about a kilometre), and nothing that identifies the user.
- If the service doesn't answer, show the last forecast with its time, and say that it's old.
- Hours and days are in the **place's** own time. Compare them with the "now" that came in the same answer, not
  with this device's clock.
- The original uses Open-Meteo, which needs no account or key. Name the service in the app, and check its
  current terms.

### News

Headlines only, as they were published. It never writes a summary. A model that shortens a headline can turn its
meaning around. It happened when Boyo Labs tried it.

- **Subjects:** politics, business, tech, sports, world, the user's own country, science, health, entertainment.
  Each is a short list of public feeds, merged, with repeats taken out by comparing the words of the headline.
- **Keyword feeds:** the user searches, sees what matches right away, and saves it as a feed with a name. Search
  tips: quotes for an exact phrase, OR between choices, a minus to leave a word out.
- **Each feed has two controls:** Notify, and how often. Every 15 minutes, hour, 3 hours or 6 hours, mornings,
  evenings, or both. Subjects start with Notify off.
- Tapping a feed shows its latest headlines with the outlet and how long ago. They open in a new tab.
- One source being down only means fewer headlines.

Choose the feeds with the user, for their country and interests, and test each one. Read its terms: many are for
personal use only, and that's what this is. `docs/11-notifications.md` covers how headlines reach the bell, and
`docs/13-connections.md` how to fetch feeds safely.

### Voice Recorder

One round button, the time, and a moving level while it records. Stop saves at once to a `recordings` folder,
named by date and time. There's never an unsaved take to lose. Below it, past recordings to play or download.

- Chrome and Firefox record WebM or Ogg, and Safari records MP4. Ask the browser what it can do, and use the
  first that works.
- It needs `https`, or the machine itself. On plain `http`, say that this is why.
- If the microphone is blocked, say how to allow it. If saving fails, keep the recording in the window and offer
  Try again.
- Say while recording that closing the window loses it.

### Solitaire and Minesweeper

**Solitaire** is Klondike, draw one or three. Drag cards, or tap one and it goes to the best place that fits.
Undo goes all the way back. The game in progress is kept on this device. When cards overlap too much for the
window, squeeze the columns.

The suit symbols become emoji on some phones. Add the text marker `U+FE0E` after each one.

**Minesweeper** comes in small, medium and large. The first square is always safe. Flag with a right-click, a
long press or a Flag switch. Pressing a number whose flags are all placed opens the squares around it. On a tall
window, turn the board.

Neither has scores, streaks or daily rewards. They're for passing five minutes, and shouldn't ask to be opened.

### System Monitor

Five tabs. On a narrow window, the row of tabs scrolls sideways.

**Programs:** name, processor, memory, account and id. Sort by any column, and filter by typing.

- Refresh every 2 seconds, only while the window can be seen. The server measures only while someone is asking,
  and stops 20 seconds after the last time.
- Processor use is a share of the whole machine, as in the system widget.
- For something like `python3`, show the script it's running. Forty rows called "python3" tell the user nothing.
- **Reuse the rows** when refreshing. If they're rebuilt, a click that lands during a refresh is lost.
- **End** stops the selected program, after asking. If it's still there 2 seconds later, offer to force it. Only
  programs that belong to Benchtop's own account can be ended, and never Benchtop itself. Send the program's
  start time with its id, because ids are used again and the wrong one could be hit.

**Performance:** processor with one small bar for each thread, memory, network, disk activity and temperatures.
Graphs hold two minutes.

**Disks:** each drive by a name the user knows, how full it is, and what's free.

**Services:** one row for each of the user's services, with its state, Restart and Log.

- Only services the user has allowed can be restarted, each through one exact command on a list on the server.
  The page sends the service's name and nothing else. `docs/14-operations.md` covers setting this up. Leave
  Restart out for the others.
- Ask first, and say what will happen: "It stops for a few seconds. Anyone using it now is cut off."
- **Never believe that a restart worked. Check.** Ask the service itself, at the address the user's devices use,
  every 2 seconds. Two good answers in a row count as back. One isn't enough, because the old process may still
  be answering, or the new one may be about to fall over. After 45 seconds, say that it didn't come back, say
  why if you know, and offer to try again.
- Restarting Benchtop from here cuts off the very request that asked for it. Expect no answer, and go straight
  to checking.

**Maintenance:** a few commands the user wants at hand, the logs, and the machine's scheduled jobs.

- Commands come from a list on the server, by name. One that only reads runs at once. One that changes something
  asks first.
- Logs are also from a list, and show the end of the file. A "Keep it updated" switch refreshes every 4 seconds.
  If the user has scrolled up to read, keep their place.
- Scheduled jobs are read only, with the times in plain words: "Every day at 3:00 AM".
- If the machine has none of this, leave the tab out.

**Out of scope:** installing apps from a store, rich text documents, editing video or photos beyond Paint,
folders and tags in Notes, updating or restarting the whole machine, and two people editing one file.

## Proof

Use a folder of test files, not the user's own.

1. Open each app wide, at 400px, and on an emulated phone. Nothing is cut off, and everything can be reached by
   touch.
2. Change the accent and the clock style in Settings. Every open app follows without reloading.
3. Type in the editor without saving, close the window, and open it again. The text is back, and Discard returns
   to the saved file.
4. Open a file in the editor, change it from a terminal, then save. It asks, and nothing is lost whichever
   answer is chosen.
5. Open a file with Windows line endings, change one word and save. A comparison shows one line changed.
6. With unsaved text in the editor, open another file from the drawer's search. It asks first, and the page
   doesn't reload.
7. Write a note and close the window within a second. The note is there. Do it again with the server stopped,
   then start it. The note arrives.
8. Change the same note on two devices. Keep both gives two notes. Delete one: it's in `archive`.
9. In the calculator: `200+10%` is 220, `0.1+0.2` is 0.3, `2(3)` is 6, `2^3^2` is 512, `sin(30)` is 0.5 in
   degrees. `8/0` explains itself, and `alert(1)` does nothing.
10. Start a one-minute timer and close the Clock. It rings on time.
11. Photos with a thousand pictures: the grid appears quickly, and the server log shows only small pictures
    until one is opened. A phone photo taken upright is upright.
12. Skip to the middle of a long video. The server answers with a part of the file (206). Play music, open three
    other apps and lock. It keeps playing.
13. Mark up a photo and save. The original's checksum hasn't changed.
14. Record ten seconds on the computer and on the phone. Both play back on the other device.
15. Cut the server off from the internet. Weather shows its last forecast and says how old it is, and News says
    what's wrong.
16. End a test program from the monitor. Try to end one that belongs to the system, and Benchtop itself, by
    calling the server directly. Both are refused. Send the right id with the wrong start time. Refused.
17. Restart a test service that starts normally, and one that's been set to fail. The first says it's back. The
    second says that it didn't come back.
18. Send the restart call a name that isn't on the list, and one with `;` and `../` in it. Refused.
19. Watch the server for a minute with every app open but hidden. The apps ask for nothing.
