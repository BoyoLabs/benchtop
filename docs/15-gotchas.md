# 15. Problems already solved once

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Each of these cost time on the original. Most of them look like something else while they're happening. Done
means that none is met for the first time on the user's machine.

Read this before building, and again when something behaves strangely. A number in brackets is the chapter with
the whole story.

## Shape

### Windows and frames

| What you see | Why | What to do |
|---|---|---|
| An app starts over when its window comes forward | A frame reloads when it's moved in the page | Add it once and change only its style (01) |
| A drag stops halfway | The pointer went over a frame, which took it | Turn off pointer events on every frame during a drag (05) |
| A right-click menu won't close | The click landed in a frame, where Benchtop can't see it | A see-through layer behind the menu (05) |
| Clicking in an app doesn't bring it forward | Same reason | Watch which frame has the keyboard (05) |
| An app jumps in front by itself | It focused its own text box while loading | Check that the pointer is over it (05) |
| A terminal redraws or goes blank when it's hidden | `display: none` gave it no size | `visibility: hidden` (04) |
| Black text on black in a window | Plain pages set no background | White behind a loaded frame (05) |
| A link to `#something` opens at the top | The one-time value was put after the `#` | Put it before (05) |
| Clicks do nothing in one part of the screen | An invisible panel is still on top | Hide it properly at the end of its fade (04) |
| `preventDefault` on `pointerdown` stops an app from working | It also cancels the mouse events that follow | Use it only where you handle everything yourself |

### Sign-ins inside frames

| What you see | Why | What to do |
|---|---|---|
| A service signs out as soon as it's opened in a window | The browser counts it as another site | Same domain, or same address for both (08) |
| A white box where a service should be | It refuses to be framed, or it's `http` inside `https` | Test for it first (08) |
| Sign-in works and is then forgotten | A `Secure` cookie over plain `http` | Set it only on `https` (03) |
| Signing in to one thing signs out of another | Two services on one address use the same cookie name. Ports don't separate them | A name of its own (02) |
| Every visitor seems to have the same address, and one person's wrong tries shut out everybody | Requests come through a proxy | Read the header it sets, and only from it (03) |

### Things that stay old

| What you see | Why | What to do |
|---|---|---|
| New page, old behaviour | A proxy or browser kept the scripts for hours, whatever the server said | A build number on every address (02) |
| A new logo doesn't show | Icons are kept even longer | The same number on icons, and count them when making it |
| A blank icon in bookmarks | Browsers ask for `/favicon.ico` by themselves and got the sign-in page | Answer it without a sign-in (04) |
| The page reloads itself in the middle of work | A service worker, or code that reloads on an error | Have neither (01) |
| A restart seems to change nothing | The old process is still running, and the new one couldn't start | Check that the process is new, not only that it answers |

### Saving

| What you see | Why | What to do |
|---|---|---|
| The newest change is lost | Several saves overtook each other | One at a time, always with what's true now (05) |
| A closed app comes back | A page that was left open saved its old list | Send events, not lists (02) |
| A window closes just after opening | An answer from before it opened arrived late | A counter, and messages in order (02) |
| Icons are scrambled after using a small screen | It saved positions that were made to fit | Show them somewhere else, and don't save that (05) |
| The desktop is empty after a crash | A half-written file | Write a new one and swap (02) |
| A new setting disappears | The code that reads the file drops what it doesn't know | Add it to the reader too (02) |
| "Changed somewhere else", but it wasn't | The first save arrived and only its answer was lost | Compare the text before asking (10) |
| A file's version never matches | The number is too long for JavaScript | Send it as text (10) |

### Phones

| What you see | Why | What to do |
|---|---|---|
| The layout flips while typing | The keyboard changed the height | Never decide by height (06) |
| Everything reloads after one swipe down | Pull-to-refresh | `overscroll-behavior: none` (06) |
| Back moves an app that isn't on screen | A history step in any frame counts | Steps of your own (06) |
| The second Back in a row leaves Benchtop, with every app in it | Chrome skips steps that were added with no touch in between | Add them only on a touch (06) |
| That one can't be reproduced in a test | Pressing keys counts as a touch, and a browser without a window doesn't skip steps | Real touches, in a browser with a window (06) |
| Swiping up for home leaves the browser | The edge of the glass belongs to the phone, and a page can't change that | Buttons. Nothing depends on a swipe from the edge (06) |
| The first tap after a flick does nothing | The browser thinks that the page is still coasting, and the tap stops it | Cancel `touchmove` on surfaces that handle their own swipes (06) |
| A tap in the list of apps sometimes does nothing | Fresh data redrew the list under the finger | Wait for the finger, and don't redraw when nothing changed (06) |
| A button on the bar misses taps | The thumb slid a little, so there was no click | Count it if it lets go on the same button (06) |
| Fast typing on the number pad loses digits | The second thumb landed before the first one lifted | Act when it's pressed, not on the click (07) |
| Benchtop's bars vanish after full screen | The height changed so much that it looked like a keyboard | Measure the height again (06) |
| Full screen turns itself off | Phones do that, and only a touch can turn it back on | Remember the choice, and use the next touch (06) |
| A long press does nothing on an iPhone, or happens twice on Android | One sends no event, and the other does | Time it yourself (06) |
| The next tap is ignored after a long press | A block for a click that never came | Let it run out (06) |
| Dragging goes sideways when the phone is turned | The page was turned back, but measurements weren't | One pair of helper functions (06) |
| The page zooms when a box is tapped | Text smaller than 16px | 16px (04) |
| Card suits are emoji | The phone's choice of font | Add `U+FE0E` (10) |
| An app in full screen covers the lock screen | Full screen is on top of the page | End it first (07) |

### The server

| What you see | Why | What to do |
|---|---|---|
| It works by hand and not after a restart | A short `PATH` | Full paths (14) |
| Saving stops after some maintenance | An administrator now owns a file | Give it back (14) |
| Wrong tries aren't counted properly, and saves overwrite each other | Several worker processes | One process, with threads (02) |
| A private file can be read through a public folder | `..` in the address | Refuse it before comparing (03) |
| A restart "worked", and the service is down | Its tool said yes too early | Ask the service, twice (10) |
| A program hangs for no reason | Nobody reads its output, and it filled up | Read it, or send it to a file |
| Two copies after a restart | Programs that were started by the old one lived on | End them with it, or before starting |
| Stopping a program by searching for its name stops the wrong thing | The search finds itself, or the console that's running it | Keep the process id, and use that |
| The lock never locks | The page's own requests counted as activity | Count only real use (07) |
| The processor is busy with no one there | Readings are taken all the time | Measure only while someone asks (05) |

### Colours, sound and pictures

| What you see | Why | What to do |
|---|---|---|
| Part of the page keeps the old accent | A colour written straight into a rule | Variables only (04) |
| A picture in a style variable isn't found | Its address is worked out from the style sheet that uses the variable, not the one that sets it | Write the full address |
| No sound | The browser waits for a first tap | Get it ready on the tap that starts something (10) |
| Phone photos lie on their side | The camera only wrote down which way is up | Turn them when making the small picture (10) |
| A video can't be skipped, or doesn't play in Safari | The server sends only whole files | Answer requests for parts (10) |

### Outside services

| What you see | Why | What to do |
|---|---|---|
| The calendar disconnects every week | A Google app that's still in testing | Put it in production, or use a robot account (13) |
| An all-day event lasts a day too long | The end date is the day after | Take one off (13) |
| A moved meeting is suddenly an hour long | Only the start was sent | Keep its length (13) |
| 1.10 isn't seen as newer than 1.9 | They were compared as text | Compare the numbers (13) |
| "Reload" on a notice about a release that isn't installed | Two kinds of update look the same | Mark which is which (11, 13) |
| Old headlines come back as new | Feeds bring them back with a new date | Remember them by their words, and limit the age (11) |
| A feed set to every hour comes every 75 minutes | The job ran a few seconds later than last time | Two minutes of slack (11) |

`docs/09-ai-console.md` has its own list for the AI agent.

### Working on Benchtop itself

- **Trust what the user sees.** If they say that it's broken and your check says that it isn't, your check is
  testing something else. Try their address, their device and their steps.
- **A test page in a browser you control isn't a phone.** The keyboard, the back button, turning it and the
  microphone have to be tried on the real one. Say which of these you couldn't try.
- **Change one thing at a time** when the user is working in it.
- **Never test against the user's real data,** services or accounts.

**Out of scope:** problems with the user's own services, and with browsers more than two years old.

## Proof

1. Go through every row and point to the place in the build that deals with it, or say why it can't happen here.
   Keep the list until the checklist is done.
2. For every row under Saving and Windows, make the situation happen on purpose. The problem doesn't appear.
3. When something new costs more than an hour, add it to a list like this in `BENCHTOP.md`: what it looked like,
   why it happened, and what fixed it.
