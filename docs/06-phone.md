# 06. The phone

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

On a phone, Benchtop works like Android, for someone who runs servers. One app fills the screen. Three
buttons at the bottom go back, home and to recent apps. A shade pulls down from the top. The hand already
knows all of it.

It isn't a cut-down version. It has the same apps, wallpaper, icons, search and console as the computer, and
the same apps are open on both. Everything that a title bar offers on the computer is one step away here, and
the shade shows what an ordinary phone's wouldn't: the machine's readings, its services and the console. Done
means the user can run their lab from the sofa with one hand, and pick up on the phone whatever they had open
on the computer.

This chapter lists what differs from `docs/05-desktop.md`. Everything else there still applies. Try the
example on a phone, or at 393 x 851 with touch switched on, before you build this. It says more than the
words do.

## Shape

### Which layout

Use the phone layout when the window is **820px wide or less**, or when it's a touch screen whose
**short side is under 600px** (a phone held sideways).

- Never decide by the current height. The on-screen keyboard changes it, and the layout would flip in
  the middle of a word.
- Detect touch with `navigator.maxTouchPoints`. The CSS pointer checks can give the wrong answer when
  a mouse is connected to a phone.
- If a window is resized past the limit, switch layouts in place, without reloading any app.
- A tablet or a handheld with a big enough screen gets the wide layout, with bigger buttons.
- **A narrow window on a computer without touch** gets the desktop-style phone layout, described near the end
  of this chapter, or the ordinary desktop if you don't build that one. Bars made for a thumb don't suit a
  mouse.

### The page setup

```html
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content">
```

- `interactive-widget=resizes-content` makes the page shorter when an Android keyboard opens, so it
  doesn't cover the line being typed. iPhones ignore it. For those, size the page from
  `window.visualViewport`.
- `overscroll-behavior: none` on the page turns off pull-to-refresh. Without it, one swipe too many
  reloads Benchtop and every app in it.
- `viewport-fit=cover` lets the wallpaper reach the edges. Keep buttons clear of notches and rounded
  corners with the `env(safe-area-inset-*)` values.
- **A web app manifest,** so it can be added to the home screen and open like an app: `standalone`,
  `portrait`, with the icons from `art/icons/`. No service worker (principle 3).

### The phone has gestures of its own

Read this before you plan any swipe.

Most phones keep the outer edges of the glass for themselves. A swipe up from the very bottom leaves the
browser, a swipe in from a side is the phone's own back, and **no web page can switch either of them off.** The
original first used a bar at the bottom for swipes, like a new Android phone. On a real phone the two got mixed
up within a day. Raising the bar wasn't enough, so buttons are the default now.

- **Nothing may depend on a swipe that starts at the edge of the screen.** If there's such a swipe, there's
  also something to tap.
- The phone's own back swipe is fine. It reaches the page as an ordinary browser "back", so it does what the
  back button does.
- Swipes that start further in are fine too: on the home screen, on a card, on a notification.

### The two bars

The wallpaper runs the full height, and the bars lie on top of it. Over an app they're `bg`. Over the home
screen, recent apps and open panels they're see-through, with a dark shadow behind the text.

**The top bar** is 30px high, plus the notch.

| Where | Shows | Tap |
|---|---|---|
| Left | The time | Calendar |
| Beside it | A bell and the number of unread notifications, red if one is a security alert. Nothing when there are none | The shade |
| Middle | "console" and a small arrow, in the accent | Drops the console down, and puts it away |
| Right | A dot and the machine's processor use and temperature. The dot is red, and the text says "2 down", when services are down. "No network" when the phone is offline | The shade |

**Pull down anywhere on it** for the shade. Ask for the readings every 10 seconds when only the bar shows them.
In full screen the phone hides its own battery level, so add it here if the browser gives it.

**The bottom bar** is 48px high, plus the phone's own strip. Three buttons, equally wide, drawn with lines like
the other icons:

| Button | Drawing | Tap | Hold |
|---|---|---|---|
| Back | A triangle pointing left | One step back | |
| Home | A circle | The home screen | The console, after about half a second, with a short vibration |
| Recent apps | A square | The cards. Again puts them away | |

A thumb often slides a little while it presses, and the browser then sends no click. Count it anyway if it lets
go on the same button.

### An app

It fills the space between the bars, and **has no title bar**. Opening grows it in from 86% while it fades in,
and leaving is the reverse. Closing an app shows the home screen, never whatever was under it.

What the title bar did is in two places: the shade, for the app on screen, and under the cards in recent apps.
They have the same buttons:

- **Split,** or Unsplit;
- **Reload;**
- **New tab;**
- **Service,** if the app is one of the user's services: its own row in the System Monitor, with its state and
  Restart;
- **Close.** Under the cards it's **Close all**, because each card has its own close button.

### Back

One press takes one step. It does the first of these that applies:

1. close the open panel, menu or shade;
2. stop choosing the second half of a split;
3. leave recent apps;
4. put the console away;
5. close what's open **inside** the app: a note, a picture, a dialog, a section of Settings, search results;
6. go to the home screen.

At the home screen it does nothing. **It never leaves Benchtop.** That would close every open app.

**The phone's back swipe and the button on the bar have to be the same thing,** so do it all with the browser's
history. The button calls `history.back()`. This is the part that's easiest to get wrong:

- **Keep a dozen empty steps of your own underneath,** and add one whenever an app or a panel opens. Number them,
  so that you know how many are left.
- **Add steps only while the user is touching the screen** (`navigator.userActivation.isActive`). Chrome takes a
  step that's added after a Back, with no touch in between, for a trap. From then on, its Back skips every step
  the page has, however many there are, and the second Back in a row leaves Benchtop. So a Back only uses steps
  up, and the next touch puts them back.
- **Built-in apps are asked.** They're Benchtop's own pages, so the page around them can call a function in
  them: "did you have something to close?" They then add no history steps of their own. Any that they left
  behind would be undone later, while another app is on screen.
- **The user's services aren't asked.** Back steps through their pages, as in a normal tab.
- **On arriving home, add eight empty steps.** The pages of the app that was left are still in the browser's one
  list, and Back would walk through them unseen.

### Recent apps

Each open app is a card, the newest at the right. Swipe through them, tap one to open it, or flick it up to
close it.

- **The cards are the real windows,** scaled down where they are with a `transform`. An app's frame is never
  moved in the page, or it would reload (principle 1). A layer on top holds the names, the close buttons, the
  touch and the edges of the cards.
- An app that hasn't been looked at on this phone yet has nothing to show. Its card is plain, with its icon and
  "Loads when you open it".
- The size is whatever fits between the names and the buttons, at most 72%. The next card shows at each side.
- While a finger moves the cards, they follow it exactly. Let go, and the nearest one slides to the middle. At
  the ends they give a little and spring back.
- A card closes with a quick flick up, or when it's dragged up more than a quarter of its height. Less than that
  puts it back.
- **Under them** are the buttons from "An app", for the card in the middle.
- Tapping beside the cards goes home. With nothing open, say "No open apps."

### Two apps at once

**Split** puts the app in the top half, and the cards ask for the other: "Pick the app to go under notes", with
an **All apps** button for one that isn't open yet. If it's the only open app, go straight to all apps.

- **There's one pair at most,** and it stays a pair. It has one card with both names, and it comes back
  together.
- Drag the line between them. The strip that catches the finger is taller than the line looks.
- **Drag it nearly to one end** (past 18% or 82%) and the bigger one is left, full screen.
- Tap the line twice to swap the halves.
- Close one of them, or unsplit, and the other is full screen.
- **Keep the keyboard up** when the user taps from one of them into a text box in the other. Hiding it and
  showing it again makes the screen jump.

Which apps are split is saved for the phone only. It has nothing to do with their windows on the computer.

### The shade

Pull it down from the top bar, or tap the bar's right end or the bell. **It's the same panel as the bell on the
computer,** with more above the list, so there's only one list of notifications. From the top:

1. **The time,** large, with the date under it. A tap opens the calendar. Beside it are Settings and Lock.
2. **Buttons,** two in a row, 52px high, each with an icon, a name and its state in small text. One that's on is
   in the accent.

   | Button | Does |
   |---|---|
   | Full screen | On or off. See below |
   | Console | Drops it down |
   | One of the user's own | The service they reach for most. A terminal, if they have one |
   | Services | "7 of 8 up". Opens the System Monitor there. The text is red if any are down |
   | Search | All apps, with the search box ready |
   | Sound | Notification sound on or off |
   | Upright | Whether the screen turns |
   | Recent apps | How many are open |

   The ones that switch something change where they are, and the shade stays open. The others close it.
3. **The app on screen,** with its name, its address and its buttons. Both, if two are up.
4. **The machine:** processor, memory, network and disk, with small graphs and bars, and the three busiest
   programs. Every 2 seconds while the shade is open. A tap opens the System Monitor.
5. **Notifications,** as in `docs/11-notifications.md`.

How it moves:

- Its lower edge follows the finger. Let go past 90px, or with a quick flick, and it opens. Otherwise it goes
  back up. The background darkens along with it.
- **It counts as reading the notifications only once it's really open,** not when it's let go halfway.
- Flick it up to close it, when its list has nothing left to scroll that way. Back and home close it too.
- **Swipe one notification sideways** and it goes away. One that this phone made is gone for good. One from the
  server is only put away on this phone. "Clear all" is still for every device.
- New notifications come down from the top, under the bar, as wide as the screen. Put them away when the shade
  or recent apps opens. A flick up does the same.

### Home screen

- The wallpaper, with icons in **four columns**, then the system card, then the dock. The icons stop above
  the card.
- **Swipe up anywhere for all apps, and down for the shade.** 46px is enough, and it has to be clearly more up
  or down than sideways.
- **Icon positions are the phone's own.** Which icons are there is shared with the computer. Where they
  sit isn't, because a four-column grid can't hold a wide screen's positions. An icon the phone has
  never placed goes in the free cell nearest to its spot on the computer. The first time the user moves
  one on the phone, save the places of all of them, so later changes on the computer don't shuffle the
  phone.
- **System card:** machine name, uptime, and four tiles for processor, memory, network and
  disk. It asks for readings only while the home screen is showing. Settings can
  hide it.

**The dock** is a rounded see-through strip, 70px high: up to four apps, with **all apps** in the middle, drawn
as the menu button. A small dot marks the ones that are open.

- Hold an icon, on the home screen or in all apps, and choose **Add to dock**. When it's full, the choice says
  which one it replaces. In the dock, the same menu has **Remove from dock**.
- Start it with the console, the services used most and the System Monitor.
- It's saved with the icon positions, so all the user's phones share it.

**Hold an icon** for its menu: Open, Open in new tab, Remove from home screen, Add to dock. **Keep holding and
drag** to move it.

- The menu opens after 450ms, with a tiny vibration where the phone allows it.
- Moving more than 10px before that is a swipe, and cancels it.
- Moving after the menu opens closes the menu, and the icon follows the finger. Let go, and it lands in
  the nearest free cell.
- **Time the press yourself.** iPhones don't send the browser's long-press event for a touch. Android
  does, so ignore it there, or the menu opens twice.
- Lifting the finger can send a click, which would open the app. Swallow that click, but only for
  0.7 seconds after the lift. Some phones never send one, and a leftover block would eat the user's next tap.
- Turn off the browser's own link preview on icons (`-webkit-touch-callout: none`).
- **An app in the all-apps list** has the same menu, with Add to home screen. Without it, an icon that was taken
  off on the phone can only be put back from a computer.

### All apps

The app drawer, over the whole screen, coming up from the bottom: the search box, then the categories, four apps
across, and Arrange apps, Wallpaper, Settings and Lock at the foot.

- The search box has 16px text and isn't focused by itself, except from the shade's Search button.
- Flick down to close it, when the list is at its top.
- **Don't redraw the list under a finger.** Fresh data arrives just as it opens. If the icons are replaced
  between the finger going down and coming up, the tap does nothing. Wait 0.7 seconds after a touch, and don't
  redraw at all if nothing changed, or the list jumps back to its top.

### Touch that feels right

- **Follow the finger exactly** while it's down, with no easing. Animate only after it lets go.
- **Speed counts as well as distance.** A short, quick flick means the same as a long, slow drag.
- **Tell the browser that you're handling the swipe.** On the home screen, the bars and the cards, cancel
  `touchmove` with a listener that isn't passive, and set `touch-action: none`. Otherwise Chrome treats the end
  of a quick swipe as a scroll that's still coasting, and swallows the next tap to stop it.
- **A `pointercancel` means the phone took the swipe for itself.** Put everything back, and do nothing else.
- Stop frames from catching the pointer while something is being dragged, as on the computer.

### Full screen

On a phone, it hides the phone's own bars. It's the first button in the shade, and it's also on the lock screen.

- **It's a mode that stays on.** Phones leave full screen by themselves, for a call or after switching apps,
  and a page may only ask for it again during a touch. So remember the choice, and let the next touch put it
  back.
- Remember it in this phone's browser, not on the server. It's about this screen, and the lock screen can't
  save anything.
- **Going in or out changes the height by more than an address bar does,** which looks like a keyboard. Forget
  the tallest height at that moment, and measure it again once the bars have finished sliding.
- Leave the button out where the browser can't do it, such as on an iPhone.

### When the keyboard is up

The keyboard takes half the screen, so give the app the rest. Hide both bars while
it's open, and bring them back when it closes.

- Detect it by height: a touch device whose visible height is over **140px less** than the tallest it has
  been at this width. Smaller changes are the address bar.
- Ignore changes while the user is zoomed in with two fingers.
- Drop the keyboard when switching apps, opening the shade or going home, except between two apps on screen.
- Never focus a text box for the user when a panel opens.

### Always upright

By default, Benchtop stays upright when the phone is turned, or laid flat on a table.

- **Added to the home screen:** the manifest says `portrait`, and that's enough.
- **In a browser tab:** browsers refuse to lock the screen, so turn the page back. When the phone is
  sideways, lay the page out tall and rotate the whole body the other way with a `transform`. The apps
  inside never know. Touches still land correctly, because the browser follows the rotation.
- **Anything you measure on the screen has to be turned back too.** While the page is rotated,
  `getBoundingClientRect` and pointer positions are in the phone's direction, not the page's. Send them
  through one pair of helper functions, or dragging goes sideways. That includes icons, menus, the split
  line, every swipe in this chapter and the console's height.
- **In full screen** the browser does allow a real lock: `screen.orientation.lock('portrait')`. Use it for
  Benchtop's own full screen. An app's full screen, such as a game or a video, is drawn outside the page, so the
  rotation can't reach it, and it needs the lock as well. A setting lets those turn freely instead.
- Only on phones, with a short side under 600px. Tablets and handhelds turn as usual.
- Settings and the shade can switch it off. Benchtop then turns with the phone.

### The console

It comes down from under the top bar, covering 55% of the screen, with the rest dimmed. Tap the dimmed part to
put it away, or press back or home, or tap its name in the top bar again. `docs/09-ai-console.md` has the rest.

- **Ways in:** its name in the top bar, holding the home button, the dock, the shade, or its icon.
- Don't focus its text box when it opens. That brings up the keyboard before the user has read anything.
- With the keyboard up, it takes the full height.
- It never goes past the bottom bar.

### Panels and menus

- The calendar and other panels open centred, just above the bottom bar.
- Everything in the computer's right-click menus has a place here: reload and closing in the shade and under
  the cards, wallpaper and arranging in all apps.
- An app can have a separate, smaller page to open on phones, if the service has one. See
  `docs/08-services.md`.
- **The first time on a phone,** say once in a notification what the three buttons do, that holding home opens
  the console, and that the top bar pulls down. After that, Settings has it.

### The other choices

The original has both of these in Settings. In a new build, do the part above first. Then build either of these
if the user wants it, and leave its row out of Settings if they don't. **If they already have a Benchtop whose
phone works like a desktop, keep that as a choice** (principle 4).

**Gestures instead of the three buttons.** Tell the user about the clash first. It suits a phone that has its own
three buttons switched on, or one that's kept in full screen.

- One bar, 46px high, with a short handle in its **upper** part, clear of the phone's strip, which is about 32px
  high. A lower bar of 26px is a choice in Settings.
- **Tap it, or swipe up,** for home. At the home screen, that opens all apps. The app shrinks away with the finger.
- **Swipe up and hold still** for recent apps: 170ms without moving, more than 50px up.
- **Swipe sideways** for the previous app. Keep the order as it was for 4 seconds after each one, or two swipes
  in a row only swap the same two.
- **Hold still** for the console.
- Over a panel or the console, the swipe puts that away and leaves the app where it is.
- **A back swipe of its own,** from a strip 14px wide at each side, with a small round arrow that turns to the
  accent when it's far enough. The strip lies over the app, so pass a plain tap on it through to what's
  underneath. For a service's page, that takes the helper in `docs/08-services.md`. This can be switched off.

**The phone as a small desktop.** This is how phones worked before 1.21.

- The taskbar stays: 50px high, with the menu button, the open apps, which scroll sideways, the bell when
  something is unread, the time, and home. Tap an app to bring it up. Tap the one in use to minimize it.
- An app fills the screen above it, and has a bar of 40px: snap to top and snap to bottom on the left, its icon
  and name in the middle, and minimize and close on the right. Tapping the name offers Reload and Open in new
  tab.
- Each app is full screen, top half or bottom half, and they stack like windows. The one used last is on top,
  and an app shows if the half it wants is still free. So there are never more than two on screen. The line
  between them drags from 15% to 85%.
- Minimizing or closing an app shows the next one that isn't minimized, or else the home screen.
- Back closes a panel, then the console, then goes home. The console's pull tab hangs under the app's bar.

Switching between any of these takes effect at once, and no app reloads.

### What has been tried

The original is used every day on one Android phone with Chrome. The three buttons came out of using the
gestures there for a day and finding that they clashed. They're new, and most of the details in this chapter have
been checked on an emulated phone. The desktop style was used for longer.

**It hasn't been tried on an iPhone.** The iPhone notes here come from how Safari is documented to behave.
If the user has one, test every item in Proof on it, and tell them this part is new ground.

**Out of scope:** an app store app, working offline, widgets of the user's own on the home screen, and more than
two apps on screen.

## Proof

Emulate a phone, with touch and a screen of about 400 x 850, and repeat on the user's own phone where it
says so. Some of these can't be emulated. **Send real touches.** A test that calls `click()`, or presses keys,
gives the page permissions that a finger's swipe doesn't, and hides the problems with Back.

1. Open three apps on the computer, then load Benchtop on the phone. The same three are in recent apps, with the
   last one used in front.
2. Type in an app, go home, open another, look at recent apps and come back. The text is still there, and the
   page loaded once.
3. In recent apps: swipe through the cards, flick one up, drag one up a little and let go. The second closes, and
   the third goes back. Close all leaves the home screen.
4. Split an app from the shade, and again from recent apps, once with an app that's open and once from all apps.
   Go home and come back through its one card. Both are there.
5. Drag the line between them, tap it twice, then drag it to the end. It resizes, swaps, and leaves one app.
6. Open a section of Settings and press back twice: the list, then home. Do the same with a note, a picture and
   a dialog, once with the button and once with the browser's own back.
7. **Press the browser's back ten times in a row without touching the page.** Benchtop is still there, and so are
   its apps. Then tap once, and do it again. Do this in a browser with a real window as well, because one that
   runs without a window doesn't skip steps the way a phone does.
8. Browse a few pages into a service, go home, and press back. That service hasn't moved when it's opened again.
9. Pull the shade down slowly and let go near the top. It goes back up, and the notifications are still unread.
   Pull it all the way. They're read, and every button in it does what it says.
10. Swipe one of the server's notifications away on the phone. It's still in the bell on the computer.
11. Flick up on the home screen and tap an app straight away. It opens on the first tap. Do it ten times.
12. Hold an icon: the menu opens, and lifting the finger doesn't open the app. Then tap an app straight away: it
    opens.
13. Take an icon off the home screen, put it back, and put it in the dock, by touch alone. Hold and drag an icon
    to another cell. It all stays after a reload, and the computer's icons haven't moved.
14. Swipe quickly across the icons. No menu opens and nothing moves.
15. Hold the home button over an app. The console drops down, and letting go doesn't also go home.
16. Turn full screen on, make the browser leave it, and tap somewhere. It's back. Neither step hides Benchtop's
    own bars. Turn it off in the shade. It stays off.
17. **On the phone:** tap into a text box in an app. The bars hide, the line being typed is visible, and
    the layout stays the same. Close the keyboard. The bars return.
18. **On the phone:** pull down hard from the top of an app and of the home screen. Nothing reloads.
19. **On the phone:** use each button on the bottom bar twenty times, at the user's normal speed, and the
    phone's own back swipe. None of them leaves the browser or does something else. This is the one that decides
    whether the bar is right, so let the user be the judge.
20. **On the phone:** turn it sideways, in a tab and from the home screen. Benchtop stays upright. Turned
    sideways in a tab, pull the shade, open an icon's menu, then move an icon and the split line. Each follows
    the finger.
21. Switch the upright setting off and turn it. The layout is still the phone's, and everything fits.
22. Attach a mouse, if the phone allows it. The layout doesn't change.
23. Make a computer's window narrow, then wide. The layout switches both ways, and no app reloads.
24. Measure everything on both bars, in the dock and in the shade. Each is at least 40px in one direction, except
    on the top bar, which can be pulled anywhere. None is under a notch or a rounded corner.
25. Using one thumb, open an app, find a file, change a setting and lock Benchtop.
26. For each of the other choices that was built: switch to it with three apps open, use it, and switch back.
    Nothing reloads, and nothing of one style is left on screen in the other.
