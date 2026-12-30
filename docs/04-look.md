# 04. The look

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

A workshop at night: dark walls, one warm lamp, a solid wooden bench, and everything in its
place. Benchtop is where the user works on their lab, and it should feel like a room they
know and not like a website. Done means someone who has seen the example would recognise
this as the same product.

It's calm, because it sits behind real work all day. The surfaces are dark and plain. The
warmth comes from the wood and from one accent colour, used sparingly.

**The example at https://demo.boyolabstech.com/benchtop is the reference for style.** Looking at it
before you build is required, and `PROMPT.md` says how. This
chapter has the exact values. The artwork is in `art/`.

Screenshots of the example are in `art/reference/`: `desktop`, `drawer`, `console`, `settings`,
`panels` and `lock` at 1440 x 900, and `phone-home`, `phone-app`, `phone-shade`, `phone-recents`,
`phone-split`, `phone-drawer`, `phone-console` and `phone-lock` at 393 x 851, saved at twice that. If you can't open those either, every screen is described in words at
https://demo.boyolabstech.com/benchtop/about.html.

## Shape

### Colour

| Name | Value | Used for |
|---|---|---|
| `bg` | `#13171b` | Behind everything, app backgrounds, inside text boxes |
| `card` | `#1c2227` | Taskbar, title bars, menus, panels |
| `panel` | `#262e35` | Raised things on a card: buttons, tiles, hover |
| `border` | `#313a43` | Quiet lines between things |
| `line` | `#4e5a65` | Stronger edges: windows, menus, a hovered button |
| `text` | `#f1f4f6` | Text |
| `dim` | `#9aa6b1` | Second-level text, icons at rest |
| `accent` | `#d0804f` | Cedar. See below |
| `accent-soft` | the accent at 14% | Behind something that's selected |
| `on-accent` | `#1a1408` | Text on an accent background |

Define these once as CSS variables and use only the variables. The accent changes with a
setting, so a colour written straight into a rule will stay behind when it does.

`line` is for lines. It's too faint for text.

**The accent means "this one".** The app in front, the thing that's selected, a switch that's
on, the button to press, a link. If everything is cedar, nothing is. Never use it for
decoration or for bad news.

**Accent choices,** in this order in Settings: cedar `#d0804f` (default), amber `#dc9527`,
teal `#2bb3a3`, green `#6cbf4a`, blue `#4a9fe0`, red `#e0584a`, violet `#a77ce0`. All of them
take the dark `on-accent` text. White is hard to read on every one.

**Colours that mean something,** the same whatever the accent:

| Meaning | Value |
|---|---|
| Running, fine | `#6cbf4a` |
| Stopped, failed | `#e0584a` |
| Worth a look | `#e0a84a` |
| Close button when hovered | `#b3372f`, with white |
| A security alert | `#d04a3e` |
| Error text on a dark surface | `#f0a090` |

Never let colour be the only sign. A stopped service has a red dot and also says "stopped".

**Wood,** for the logo and wallpaper only, never for controls: top `#dba36a`, grain
`#c48d55`, front edge `#b77a3f`, legs `#8f5a2b`, dog holes `#5a3a1c`.

### Type

- **Barlow,** in weights 400, 500 and 600, with system fonts behind it. The files are in
  `art/fonts/`. Serve them from the user's machine, never from a font service.
- Base size **15px**, line height 1.4. Nothing smaller than 11px, and that only for tags.
- Headings are 600 weight and barely larger: 17px in panels, 22px at the top of a page. Size
  isn't what makes something important here. Weight and colour are.
- **Barlow Semi Condensed** 600 is only for the two letters that stand in for an app with no
  icon.
- Fixed-width system type for the system widget, logs and code, at 12 to 13px.
- Numbers that change (clocks, readings, tables) use tabular figures, so they don't jiggle.
- Text boxes are 16px on touch screens. Smaller than that and iPhones zoom the page.

Sentence case everywhere: "Lock other devices", not "Lock Other Devices". Capitals only for
small group labels in Settings and notification tags.

### Shape and space

- **Corners are nearly square: 4px.** 6px for cards inside apps and for dialogs, 8px for
  sign-in keys and the phone's system card. Nothing is pill-shaped except switches and the
  unread count.
- **The phone is rounder,** because everything there is made for a finger: 14px for icon tiles, 16px for the
  shade's buttons and for notifications, 18px for the cards in recent apps, 20px for the dock and the shade's
  lower corners, and a round search box. Apps themselves stay square.
- **Flat.** Edges are 1px lines. Only things that float have a shadow: windows, menus, panels
  and toasts. Use `0 2px 4px rgba(0,0,0,.3), 0 16px 40px -12px rgba(0,0,0,.65)`.
- No gradients on controls. Gradients belong to the wallpaper and the lock screen.
- Blur only behind the system widget, the phone's system card and the lock screen.
- Controls are compact with a mouse and bigger for a finger: **at least 40px** on a touch
  screen. Decide with `@media (pointer: coarse)`, not by screen width.

| Part | Mouse | Touch |
|---|---|---|
| Taskbar height | 44px | 50px. The phone has its own two bars instead |
| Title bar height | 34px | 42px; none in the phone layout |
| The phone's top bar | | 30px, plus the notch |
| The phone's bottom bar | | 48px, plus the phone's own strip |
| The shade's buttons | | 52px high, two in a row |
| The phone's dock | | 70px |
| Minimize, maximize, close | 42px wide | 46px wide |
| Drop-down's bottom bar | 30px | 40px |
| Desktop icon | 102 x 92px cell, 48px tile, 26px drawing | same |

### Icons

- Drawn with lines: a 24 x 24 grid, no fill, round ends and corners, in the colour of the text
  around them. 1.7 thick at 18px, 1.5 thick at 26px.
- On the desktop and in the drawer, each sits on a plain square `panel` tile with a `border`
  edge. In the taskbar and title bars there's no tile.
- `art/app-icons.json` has one for every built-in app, and a general set for the user's
  services: console, terminal, files, music, website, chart, 3D printer and so on. Draw
  missing ones the same way.
- Don't redraw other companies' logos, and don't mix in a second icon set.
- An app with no drawing shows its first two letters.
- No emoji, anywhere in the interface.

### The logo

A woodworker's bench: a slanted top with dog holes, a thick front edge, two legs, and an end
vise.

| File in `art/` | Use |
|---|---|
| `benchtop.svg` | The app icon, on its dark tile |
| `benchtop-mark.svg` | Beside or above the word "Benchtop" |
| `benchtop-square.svg` | Home screen icons, where the phone cuts the shape |
| `favicon-16.svg` | The 16px tab icon. The full logo smears at that size |
| `menu-button.svg` | The menu button: the bench with a small round menu badge |
| `icons/` | All of those, ready made. `make-icons.sh` rebuilds them |

- **The menu button** is in the bottom left corner. Put the drawing straight into the page, so
  that the badge takes the colour of the button: `dim` at rest, `text` when hovered or open.
- Beside the mark, the word is Barlow 600 in `text`, with a gap about as wide as the bench's
  legs are tall.
- Use the `.ico` file for the browser tab, not the SVG. Browsers prefer an SVG when they're
  offered one, and shrink it into a smudge.
- Browsers and phones ask for `/favicon.ico` and `/apple-touch-icon.png` on their own, before
  sign-in. Answer both, or they'll show a blank icon.

The user may use a logo of their own instead. The word "Benchtop", its version and "by Boyo
Labs" stay, as `PROMPT.md` says.

### The wallpaper

`art/wallpaper/benchtop-workshop.webp` is the default: a pegboard wall in lamplight, the logo,
and a wooden bench across the bottom. The bench's front edge is blank.

**If the user has a name for their Benchtop, burn it into the bench.** Open
`art/wallpaper/wallpaper.html?name=Their Name` and follow the note at the top of that file.

Rules for any wallpaper made for Benchtop:

- Keep what matters in the middle 900 pixels of a 3840-wide picture. An upright phone shows
  about that much.
- Leave the top third quiet for the lock screen's clock, and the bottom 5% for the taskbar.
- Dark and soft. Icon labels sit on top of it, with a shadow behind the text to keep them
  readable on any picture.

Settings offers the default and any picture in the user's own wallpaper folder.

### Motion

Things ease out: quick to start, soft to land. One curve does nearly everything:
`cubic-bezier(.2, .9, .25, 1)`.

| What | How | Time |
|---|---|---|
| Window opens or comes back | fades in, grows from 92%, rises 28px | 200ms |
| Window minimizes | the reverse, sinking toward the taskbar | 160ms |
| Window closes | fades, shrinks to 94% | 160ms |
| Snap, maximize, restore | glides to its new place and size | 220ms |
| Console drops down | slides from the top | 260ms down, 200ms up |
| Panels: drawer, calendar, bell | background fades, panel rises 14px | 200ms |
| Right-click menu | fades, grows from 96% | 120ms |
| All windows view | windows shrink into a grid | 240ms |
| Toast | slides in from the right | 260ms |
| Lock screen: rest to unlock | wallpaper blurs, clock rises and shrinks to 42% | 500ms |
| Unlocking | fades, and grows by 3.5% | 380ms |
| Phone: an app opens | fades in, grows from 86% | 280ms, 200ms to leave |
| Phone: shade, recent apps | follow the finger, then settle | 260 to 280ms |
| Phone: new notification | comes down 30px from the top | 260ms |

- Animate only opacity and transform, except when a window glides.
- **Dragging, resizing and swiping are never animated.** They follow the pointer or the finger exactly.
- A hidden window uses `visibility`, not `display`. It keeps its size that way, so a terminal
  inside it isn't squeezed to nothing and redrawn.
- An invisible window must not catch clicks. Hide it at the end of its fade, and show it at the
  start.
- **Full, quick and off** in Settings. Quick is about 90ms for everything. Follow the device's
  reduced-motion setting as well.

**Waiting** is a ring, 22px across and 3px thick, in `border` with one quarter in the accent,
turning once every 0.8 seconds. No progress bars that aren't real, and no grey placeholder
shapes.

### The main surfaces

**Desktop:** wallpaper, icons in columns from the top left, the system widget in the bottom
right. Labels are 14px, 500 weight, white with a dark shadow. Hovering puts a faint grey behind
the icon.

**Taskbar:** `card`, with a line along the top. Left to right: menu button, one button for each
open app, desktop switcher, all windows, bell, full screen, clock with the date under it, and a
thin "show desktop" strip in the corner. An app's button has a 2px line under it: `line` when
open, accent on an accent-soft background when in front, faint and dim when minimized.

**Window:** `card` title bar with icon, name and a short description, then its small buttons,
then minimize, maximize and close, set a little apart. In the window in front, the icon and name
are in the accent. In the others they're dim. That's the only difference between them.

**App drawer:** a panel up from the menu button, 780px wide. A search box at the top, apps in
categories in two columns, and a bottom row with Arrange apps, Wallpaper, Settings and Lock.

**System widget:** 236px wide, fixed-width 12.5px type on see-through dark. Machine name, uptime,
processor and network with small graphs, memory, Wi-Fi signal and disk with thin bars, and the busiest programs.

**Phone:** the wallpaper runs behind everything. A thin bar at the top has the time, the unread count, "console"
in the accent, and the machine's load with its dot. Three line-drawn buttons sit at the bottom. The home screen
has four columns of icons, the system card, and a see-through dock with the bench in its middle. The shade is
`card`: a 34px clock, two columns of `panel` buttons that turn to the accent when they're on, the app on screen
with its buttons, the readings, and the notifications. In recent apps, live windows stand side by side at up to
72%, with their names above and buttons below.

**Sign-in:** centred on plain `bg`. The user's picture or the bench, their name, "Enter your
code", dots that fill in as they type, and a number pad with 8px corners. "Benchtop" sits
small at the bottom with the mark. A wrong code turns the dots red and shakes the pad.

**Lock screen:** `docs/07-lock.md` describes how it behaves. The clock is Barlow 500, between 78
and 140px depending on the screen. The user's picture is a 104px circle, or 68px above
the number pad. The pad's keys are round, 48 to 74px depending on the screen's height, see-through with a thin
light edge, and turn to the accent for a moment when they're pressed. The mark and "Benchtop"
sit small in the bottom left, or the top left on a phone.

**Built-in apps:** a slim `card` toolbar on top with the content under it on `bg`. They lay
themselves out by the width of their window, not the device. A narrow window on a computer looks
like the phone.

**Settings:** sections on the left, 230px wide. On the right, groups of rows, each with a name, a
short explanation in `dim`, and its control. In a narrow window, the list comes first, then one
section with a back arrow.

**Empty and broken:** one short sentence in the middle, in `dim`, saying what would be here or
what went wrong, with a button if there's something to do.

### Words

Short, plain and friendly. Say what something does for the user, not how it works. Errors say what
happened and what to try: "That file isn't there any more", "The server didn't answer. Try again
in a moment." No exclamation marks, no blame, no jokes in error messages.

### Changing the look

If the user wants something else, change the variables, the wallpaper and the artwork, and keep the
rest: near-square corners, one accent that means "this one", line icons, short motion. Record it in
`BENCHTOP.md`.

**Out of scope:** a light theme. There isn't one.

## Proof

1. Search the styles for colours written straight into rules. Each one is in the tables above, or
   is black or white with some transparency.
2. Change the accent to each choice in turn. Everything that was cedar changes, in the desktop, the
   lock screen and every built-in app.
3. Measure the contrast. Text and `dim` on `bg`, `card` and `panel`, and `on-accent` on every
   accent, are all at least 4.5 to 1.
4. Watch the page's requests. Fonts, icons and wallpaper all come from the user's machine.
5. Look at the browser tab, and at the icon after adding it to a phone's home screen. The bench is
   sharp and not cut off.
6. Look at the wallpaper upright on a phone and wide on a computer. The logo, and the name if there
   is one, are fully visible on both.
7. On a touch screen, measure the smallest thing that can be tapped. It's at least 40px in one
   direction and easy to hit.
8. Open, minimize, snap and close windows with motion on full, quick and off. Nothing blinks, and a
   dragged window never lags behind the pointer.
9. Put screenshots next to the example's: desktop with three windows, drawer, Settings, lock screen,
   and the phone layout. List every difference, and either fix it or write down why it's there.
