# 11. Notifications

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

One place where the machine tells the user things: a timer is done, a service stopped, someone is guessing at
the sign-in page. Done means they hear about what matters, read it once on whichever device is in their hand,
and never feel nagged.

A notification has to be worth looking up for. When in doubt, leave it out.

## Shape

### Two kinds

| | Made by the open page | Made on the server |
|---|---|---|
| What | Timers, events coming up, services that stop or come back | Security alerts, news, updates, and anything the user's scripts send |
| Kept | On that device | On the server, for every device |
| Read and cleared | On that device | Everywhere at once |
| Benchtop not open | Nothing happens | It's in the bell when they come back |

They look alike, and are in one list, newest first.

### Toasts

A new notification slides in above the taskbar on the right, with a title, one line of text and a close button.
On a phone it comes down from the top, under the bar, and is as wide as the screen.

- It stays 7 seconds. Security alerts, and a timer that's ringing, stay until they're closed.
- Three at most. A fourth pushes out the oldest, which is still in the bell.
- Clicking it opens what it's about: the calendar, the app, or the bell with that item open.
- It can have one extra button, such as Restart on a service that stopped. That opens the System Monitor with
  the question already asked. A toast never restarts anything by itself.
- Never take the keyboard for one. Mark it `role="status"`, so that screen readers mention it without
  interrupting.
- **Don't replay old ones.** A device shows a toast for a server notification only if it hasn't shown that one
  before, it's unread, and it's under 15 minutes old. Otherwise opening Benchtop in the morning sets off
  everything from the night. Those wait in the bell.

### The bell

On the taskbar, with the number of unread ones, up to "9+". The number turns red when a security alert is among
them. On a phone it's in the top bar, only when something is unread, and it opens the shade (`docs/06-phone.md`).
The shade has the same list.

Opening it shows the last 40 of each of the two kinds: the title, the time and the text. Server ones have a
small tag, such as Security, System, News or Benchtop.

- Opening the bell counts as reading everything in it.
- One with more to say, such as a list of headlines, opens in place to show it. Web addresses in it become links
  that open in a new tab.
- **Clear all** empties the list. Server notifications are cleared on every device.
- On a phone, swiping one sideways puts away just that one. One from the server stays on the other devices.
- Put away any server toasts when the bell opens. They're in the list.
- If it's empty, say what will show up there.
- All of it goes into the page as text, never as HTML. Headlines and script output come from outside.

### Timers

The Clock app writes down when its timer ends. The page around it reads that every second, on the same device.

- **Clock is open:** it rings by itself, and the page only shows the toast.
- **Clock is closed:** the page rings, three short beeps every 1.5 seconds for up to a minute, or until the
  toast is closed. It also clears the saved timer, or opening Clock later would ring it again.
- If it ended over 90 seconds ago, because the device was asleep, don't ring. Say "A timer finished", and when.

### Events coming up

Ten minutes before a calendar event that has a time. Fetch today's events every 5 minutes, and check the clock
every 20 seconds. Remember which ones have been announced, so that a reload doesn't repeat them.

### Services that stop

The page already asks which services are up, every 30 seconds.

- Speak up only after a service has been gone for **45 seconds**, and only if this page saw it working first.
  The user restarts services all the time, and doesn't want to hear about each one.
- Say when it stopped. Say when it's back, but only if they were told that it was gone.

This isn't monitoring. If no Benchtop is open, nobody is told. If the user needs to know about an outage while
they're out, that takes something that runs by itself, and preferably not on the same machine.

### Notifications from the server

One file, `inbox.json`, with a list and the next number to give out. Each item has:

| Field | Holds |
|---|---|
| `id` | A number that only ever goes up |
| `t` | When |
| `kind` | `security`, `system`, `news` or `update`. Add your own if the user needs one |
| `title` | Up to 200 characters |
| `text` | One line, up to 400 |
| `body` | Optional. The full text, up to 20,000 |
| `go` | Optional. The id of an app to open |

Keep the last 200.

- **Give the user's scripts a way in:** a small command on the machine, written down in `BENCHTOP.md`. The
  console's AI can use it as well. For example:
  `benchtop-notify system "Backup finished" "4.2 GB in 6 minutes"`
- Don't add an address on the web for this. A script on another machine can run the command through the remote
  access the user already has.
- **More than one program writes this file,** which isn't true of the others. Take a lock on a separate file
  around reading and writing, and replace the file in one step.
- Scripts that run as the administrator shouldn't write the file themselves. Have them run the command as
  Benchtop's own account.
- If the file is damaged, start a new one, and start its numbers from the current time in seconds. They're then
  higher than any before, so new items don't count as read.

**Read on one, read on all.** The server keeps two numbers in `state.json`: the highest id **seen** and the
highest **cleared**.

- Opening the bell sends "seen up to 57". Clear all sends "cleared up to 57", which also counts as seen.
- **They only go up.** The server keeps the higher of the old and the new, so a page that's behind can't make
  something unread again.
- Never accept a number above the newest real id. Otherwise one bad request hides notifications that haven't
  been written yet.
- Pages read the list every 30 seconds while visible, and when they come back into view.

### Security alerts

Send one when an address is shut out for too many wrong tries, at Benchtop's sign-in or lock screen or at the
console.

- **Say what happened and what to do:** "Someone entered the wrong code 5 times. That address is blocked for a
  minute. If it wasn't you, change your code."
- **Send them somewhere outside Benchtop as well,** if the user has set that up (`docs/13-connections.md`). An
  alert that's only in the bell can be cleared by the person it's about.
- There's no switch for these in Settings, on purpose, for the same reason. Say so there.
- Don't send one for every wrong try. One for each time an address is shut out is enough, and when many
  addresses try together, one for all of them.

### Benchtop's own updates

When Benchtop starts and the newest entry in its what's-new list hasn't been announced, it posts one `update`
notification with that entry's notes. Record the entry as announced in `state.json`, but only after the post worked. An ordinary
restart posts nothing.

- A page that's still running the old files adds a **Reload** button. A page that already has the new ones
  doesn't.
- Next to the button, say that reloading also reloads the apps that are open. The page never does it by itself
  (principle 3).
- **The other style,** in Settings: a line in the app drawer, a dot on the menu button, and "Updated" on the
  taskbar, with nothing in the bell.
- **"Available" isn't "out".** A newer release on GitHub is a different thing: it isn't on this machine yet, so its
  notification has **Update** and never Reload (`docs/13-connections.md`). Mark it, so that the page can tell them apart. It
  stays in the bell with either style.
- If the update was cleared from the bell and this page is still old, show the drawer's line anyway. A page
  shouldn't be out of date with no sign of it.

"Signed out" always uses the drawer and taskbar, or the phone's top bar, whichever style is chosen: "Signed out. Open apps keep working,
but changes to the layout aren't saved", with a link that signs in in a new tab.

### News

A scheduled job on the machine checks every 15 minutes which feeds are due, and posts **one notification for
each feed**, not one for each headline: "Space: 3 new". Opening it lists up to 8 headlines with links.

- Nothing new means no notification.
- **A new feed starts quietly.** On its first run, everything that's there counts as already told.
- Remember what each feed has told, by the words of the headline. Feeds bring old stories back, so skip anything
  over 36 hours old.
- Allow two minutes of slack in "every hour". Otherwise a job that runs a few seconds late slips to the next
  quarter.
- If posting fails, don't mark those headlines as told.

### Sound

One short, soft tone for each toast, with a setting to turn it off. A timer rings either way, because that's
what it was asked to do. Make the sounds in the browser. There's no need for files. Browsers block sound until
the user has touched the page once. If it's blocked, the toast is still there.

### While locked

The lock screen shows only how many are waiting. Toasts are under it, and nothing of what they say can be read.
A timer still rings.

**Out of scope:** notifications on a phone when Benchtop isn't open, snoozing, separate rules for each app, and
reading the notifications of the services in the windows.

## Proof

Use two devices or two separate sign-ins, A and B.

1. Send a notification with the command. It shows on A and B within 30 seconds, once each.
2. Open the bell on A. The number on B goes away within 30 seconds. Clear on B, and it's gone from A too.
3. Send one with B closed. Open B 20 minutes later. There's no toast, and the bell counts it.
4. Reload A five times. Nothing is shown again.
5. Send twenty at the same moment from twenty processes. All twenty arrive, each with its own number.
6. Replace `inbox.json` with rubbish and send one. It arrives, and it's unread.
7. Send "seen up to one million" straight to the server, then a new notification. It's unread.
8. Send a title of `<img src=x onerror=alert(1)>`, and the same in the text and the body. It shows as those
   characters.
9. Set a one-minute timer and close Clock. It rings, stops when the toast is closed, and doesn't ring again when
   Clock is opened.
10. Add an event 11 minutes from now. The toast comes once, and not again after a reload.
11. Stop a service for 20 seconds. Silence. Stop it for two minutes. One toast when it's gone and one when it's
    back. Its Restart button asks first.
12. Get an address shut out at the sign-in page. A security alert arrives, stays up, turns the bell red, and
    also goes to the outside address if there is one.
13. Add an entry to the what's-new list and restart. One notification, with Reload on the open page. Restart
    again. Nothing. Clear it, and the open page still says somewhere that it's out of date.
14. Save a news feed and run the job. No notification. Run it again when there's something new. One, however
    many headlines there are.
15. Lock Benchtop and send one. The count goes up, and its text is nowhere on the screen.
16. On a phone, the bell is hidden with nothing unread, and appears when something arrives.
