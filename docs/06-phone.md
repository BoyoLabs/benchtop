# 06. The phone

*Part of Benchtop 1.15.1 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

The same desktop, arranged for a thumb. It isn't a cut-down version or a separate mobile site: same
wallpaper, icons, drawer, taskbar and open apps. Done means the user can run their lab from the sofa
with one hand, and pick up on the phone whatever they had open on the computer.

This chapter lists only what differs from `docs/05-desktop.md`. Everything else there still applies.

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

### Home screen

- The wallpaper, with icons in **four columns**.
- **Icon positions are the phone's own.** Which icons are there is shared with the computer. Where they
  sit isn't, because a four-column grid can't hold a wide screen's positions. An icon the phone has
  never placed goes in the free cell nearest to its spot on the computer. The first time the user moves
  one on the phone, save the places of all of them, so later changes on the computer don't shuffle the
  phone.
- **System card** at the bottom: machine name, uptime, and four tiles for processor, memory, network and
  disk. It asks for readings only while the home screen is showing. The icons stop above it. Settings can
  hide it.

**Long-press an icon** for its menu: Open, Open in new tab, Remove from desktop. **Keep holding and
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
- **Long-press an app in the drawer** for the same menu, with Add to desktop. Without it, an icon taken
  off on the phone can only be put back from a computer.

### Apps

An app fills the screen above the taskbar. It isn't a floating window.

**Its bar** is 40px high, with buttons in the corners where a thumb expects them:

| Left | Middle | Right |
|---|---|---|
| Snap to top, Snap to bottom | Icon and name. Tap for Reload and Open in new tab | Minimize, Close |

### Two apps at once

Each app is **full screen**, **top half** or **bottom half**. That's all the user has to know.

- Tap a snap button and the app takes that half. The button lights up, and tapping it again makes the
  app full screen.
- **Apps stack, like windows.** The one used last is on top. Going down from it, an app shows if the half
  it wants is still free. So there are never more than two on screen, and nothing has to be "paired".
- Tapping either one makes it the app in use, marked with a 2px accent outline.
- Between them is a line to drag, from 15% to 85%. Remember where it was left.
- If no app wants the other half, the home screen shows there. A full-screen app further down the stack
  shows there too. Touching the home screen doesn't put the app away.
- **Keep the keyboard up** when the user taps from one of the two apps into a text box in the other.
  Hiding it and showing it again makes the screen jump.

Whether an app is full, top or bottom is saved for the phone only. It has nothing to do with the same
app's window on the computer.

### Taskbar

- 50px high, left to right: menu button, open apps, bell, clock, home.
- Open apps scroll sideways, and are in the same order as on the computer.
- **Tap an app** to bring it up. **Tap the one in use** to minimize it. No menu.
- With two apps on screen, both are marked.
- The bell shows only when something is unread. The clock shows only the time, and opens the calendar.
- **Home** minimizes everything. If two apps were up together, opening either one brings both back.
- The desktop numbers, all windows and full screen buttons aren't here.

Minimizing or closing an app shows the next one that isn't minimized, or else the home screen.

### The back button

A phone's back button undoes the newest step in **any** frame. Left alone, it walks an app that isn't
even on screen backwards.

Add a history step of your own each time the user switches apps or opens a panel. Back then does the
first of these that applies: close the open panel, put the console away, go to the home screen. Inside an
app, back still works as usual after the user has moved around in it.

### When the keyboard is up

The keyboard takes half the screen, so give the app the rest. Hide the app's bar and the taskbar while
it's open, and bring them back when it closes.

- Detect it by height: a touch device whose visible height is over **140px less** than the tallest it has
  been at this width. Smaller changes are the address bar.
- Ignore changes while the user is zoomed in with two fingers.
- Drop the keyboard when switching apps, minimizing or going home, except between two apps on screen.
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
  line and the console's height.
- **An app in full screen** (a game or a video) is drawn outside the page, so the rotation can't reach it.
  There the browser does allow a real lock: `screen.orientation.lock('portrait')`. A setting lets full
  screen turn freely instead.
- Only on phones, with a short side under 600px. Tablets and handhelds turn as usual.
- Settings can switch it off. Benchtop then turns with the phone, and the app bars shrink to 34px, since
  height is scarce.

### Panels and menus

- The drawer has one column of categories, four apps across, and rows tall enough for a finger. The
  search box has 16px text and isn't focused by itself.
- The calendar and notifications open centred above the taskbar.
- Only icons and apps in the drawer have a long-press menu. Everything else in the computer's right-click
  menus has a button or a setting: snapping and closing on the app's bar, reload under its name, wallpaper and arranging in the
  drawer.
- An app can have a separate, smaller page to open on phones, if the service has one. See
  `docs/08-services.md`.

### The console

It drops over the app, covering 55% of the screen, with the rest dimmed. Tap the dimmed part to put it
away. Its pull tab hangs just under the app's bar, so that it never covers the buttons.
`docs/09-ai-console.md` has the rest.

- Don't focus its text box when it opens. That brings up the keyboard before the user has read anything.
- With the keyboard up, it takes the full height.

### What has been tried

The original is used every day on an Android phone with Chrome, in a tab and from the home screen.
**It hasn't been tried on an iPhone.** The iPhone notes here come from how Safari is documented to behave.
If the user has one, test every item in Proof on it, and tell them this part is new ground.

**Out of scope:** an app store app, working offline, swipe gestures for switching apps, and more than two
apps on screen.

## Proof

Emulate a phone, with touch and a screen of about 400 x 850, and repeat on the user's own phone where it
says so. Some of these can't be emulated.

1. Open three apps on the computer, then load Benchtop on the phone. The same three are in the taskbar in
   the same order, with the last one used in front.
2. Type in an app, then switch, snap, minimize, go home and come back. The text is still there, and the
   page loaded once.
3. Snap one app to the top, with nothing else open. The home screen shows below it, and touching it
   doesn't put the app away. Then snap another to the bottom. Both show. Bring up a third, full screen. It covers
   both. Minimize it. Both are back.
4. Drag the line between two apps as far as it goes each way. It stops at 15% and 85%, and is still there
   after a reload.
5. Go home from two apps and open one of them. Both come back.
6. Long-press an icon: the menu opens, and lifting the finger doesn't open the app. Then tap an app
   straight away: it opens.
7. Take an icon off the desktop and put it back, by touch alone. Long-press and drag an icon to another
   cell. It stays there after a reload, and the computer's icons
   haven't moved.
8. Swipe quickly across the icons. No menu opens and nothing moves.
9. **On the phone:** tap into a text box in an app. The bars hide, the line being typed is visible, and
   the layout stays the same. Close the keyboard. The bars return.
10. **On the phone:** pull down hard from the top of an app and of the home screen. Nothing reloads.
11. **On the phone:** press back from an app, from the drawer and with the console down. It goes home,
    closes the drawer and puts the console away. An app that isn't on screen never moves.
12. **On the phone:** turn it sideways, in a tab and from the home screen. Benchtop stays upright. Turned
    sideways in a tab, open an icon's menu, then move an icon and the split line. The menu opens at the
    finger, and the others follow it.
13. Switch the upright setting off and turn it. The layout is still the phone's, and everything fits.
14. Attach a mouse, if the phone allows it. The layout doesn't change.
15. Make a computer's window narrow, then wide. The layout switches both ways, and no app reloads.
16. Measure the buttons on the app's bar and taskbar. Each is at least 40px in one direction, and none is
    under a notch or a rounded corner.
17. Using one thumb, open an app, find a file, change a setting and lock Benchtop.
