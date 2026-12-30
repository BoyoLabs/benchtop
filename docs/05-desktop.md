# 05. The desktop

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

A desktop the user already knows how to use: windows that move, snap and stack, a taskbar, icons,
a menu with a search box, and several desktops. Done means nobody has to be told how it works, and
the user's own services sit in it as if they'd been made for it.

This chapter covers the wide layout, for a computer, a tablet or a handheld with a big enough
screen. `docs/06-phone.md` covers what changes on a phone. Colours, sizes and motion are in
`docs/04-look.md`.

## Shape

### How the page is built

From back to front:

1. The wallpaper, with the icons and the system widget on it.
2. The windows.
3. The snap preview, the console drop-down and the all-windows view.
4. The taskbar, below the work area. A maximized window never covers it.
5. Panels: drawer, calendar, notifications, wallpaper picker, menus.
6. Toasts.
7. The lock screen, over everything.

The **work area** is everything above the taskbar. Window positions and sizes are fractions of it.

Every window is added to the work area once and stays there until it's closed (principle 1). To
bring a window forward, change its stacking order. Don't move it in the page.

### Opening an app

- **One window per app.** Opening an app that's already open brings its window forward, even from
  another desktop.
- **A window reopens where it was last time,** including maximized. Keep the places of closed apps
  for this.
- The first time, a window is 68% of the work area wide and 76% high, starting 10% from the left
  and 4% from the top. Each new one steps 2.8% right and 3.5% down, and starts over after six. If
  the work area is under 900px wide, open it maximized.
- Show the waiting ring until the page has loaded.
- Give the frame the permissions an app has in a normal tab: clipboard, microphone, sound, choice of
  speakers, full screen, gamepad and `midi`, for a music keyboard. The frames hold only the user's own services and the built-in apps.
- Once loaded, the frame's background is white. Plain text and data pages set no background of
  their own, and would be black on black.
- Each opening adds a one-time value to the address (principle 2). It goes **before** any `#part`,
  or the page gets a different `#part` than the one that was asked for.

**After a page load,** only windows that can be seen load their app. The rest load when they're
first looked at.

**When an app can't be shown:**

| Situation | What the window does |
|---|---|
| The service refuses to be framed | Opens in a new browser tab. If its window is already open, it says so and offers that button |
| The service is down | Says it isn't answering, checks again every 2 seconds, and loads it when it's back |

Ask whether the service is up only just after opening its window. Never replace a page that's
already running because a later check failed. The user may be in the middle of something, and the
check may be wrong.

### Windows

**Title bar,** left to right: icon, name, short description, reload, open in new tab, minimize,
maximize, close.

- **Move:** drag the title bar. Ignore the first 6px, so a click isn't a drag. A window can hang off
  the left or right side while it's dragged, and comes back to the left edge when it's let go. The
  title bar can't go above the top, or so low that it can't be reached.
- **Resize:** from all four edges and all four corners. The smallest size is 260 x 160px. The strips
  that catch the pointer are 4 to 6px on edges and 12 to 16px on corners.
- **Maximize:** the button, or a double-click on the title bar. The same again restores it.
- **Pulling a maximized window** by its title bar restores it under the pointer. If its restored
  size was nearly the whole screen, use 60% by 75%.
- **Minimize** hides the window and brings the next one forward. If none are left, no app is active.
- **Close** removes it. It fades out first, but it leaves the saved list at once, so reopening it
  quickly gives a fresh one.

**While dragging or resizing, stop every frame from catching the pointer** (`pointer-events: none`).
Otherwise the drag dies the moment the pointer crosses an app. Capture the pointer on the title bar
or edge being dragged.

**Clicking inside an app should bring its window forward,** but a click in another site's page is
invisible to Benchtop. What it can see is which frame has the keyboard. Check
`document.activeElement` about every 150ms. When it changes to a frame in another window, bring that
window forward, but only if the pointer is over it or it finished loading more than 3 seconds ago.
Without that condition, an app that focuses its own text box while loading jumps to the front.

**The keyboard follows the front window.** Focus its frame when it comes forward, except when the
user is typing in one of Benchtop's own text boxes.

**Tell an app when it's hidden.** A hidden app keeps its size, so it can't tell by itself. Send its
frame a message each time it's shown or hidden, and once after it loads. Most apps ignore it. One
that streams video can stop while nobody is looking. Address the message to that app only.

### Snapping

| Drag to | Result |
|---|---|
| Left or right edge | That half |
| Top or bottom edge | That half |
| Any corner | That quarter |

- An edge starts 16px in. A corner is the smallest of 90px, 12% of the width and 15% of the height.
- While dragging, a preview shows where the window will land: an accent outline with accent-soft
  inside.
- The top edge gives the top half. It doesn't maximize.
- The halves are also in the title bar's right-click menu.
- **Two windows that share an edge resize together.** Drag the line between them and both change. It
  works side by side and one above the other. "Sharing" means within 8px and overlapping along that
  edge.
- **Sending the left half to the right swaps the two.** It doesn't bury the other window.
- Snapping can be switched off in Settings.

### The taskbar

Left to right:

1. **Menu button.** Opens and closes the app drawer.
2. **Open apps** on this desktop, in the order they were opened. Never re-sort them by use. People
   remember where things are. The buttons share the space and shrink when there are many.
3. **A short note,** only when needed: "Signed out", or "Updated" if the user chose that style.
4. **Desktop numbers,** when there's more than one desktop.
5. **All windows.**
6. **Bell** (`docs/11-notifications.md`).
7. **Full screen.** Hidden where the browser can't do it.
8. **Clock and date.** Opens the calendar.
9. **Show desktop,** the thin strip in the corner. Once minimizes everything on this desktop. Again
   brings back exactly those windows.

Clicking an app's button brings it forward. Clicking the one in front minimizes it. Middle-click
closes it. Right-click opens its menu.

### The app drawer

It opens above the menu button, over whatever is running.

- **Search box** on top, already focused on a computer. On a touch screen, don't focus it, or the
  keyboard jumps up over the apps.
- **Apps in categories,** in two columns, four across in each. The user's own order applies inside a
  category. An app that isn't in one goes under "Other". Empty categories don't show.
- **Bottom row:** Arrange apps, Wallpaper, Settings, Lock.
- Apps that are open have a small dot. The one in front is in the accent. A service that's down is
  faded.
- Only the list scrolls. The search box and bottom row stay put.

Choose categories that suit what this user has. A starting point:

| Category | Apps |
|---|---|
| Work | the console, files, notes, text editor |
| Media | photos, player, recorder, news |
| Server | system monitor, and services that run the machine |
| Tools | calculator, clock, weather, paint, settings |
| Games | solitaire, mines |

**Searching** replaces the categories with one list, in this order:

1. **A sum.** `12.5*3+4` shows the answer, and choosing it copies it. Support `+ - * / ^` and
   brackets, and take `x` as times. Write a small parser for this. Never run what's typed as code.
2. **Apps,** by name and description. Include hidden ones, since that's the quick way back to one.
3. **Files,** by name and folder. Every word has to match. Best first: the name starts with it, the
   name contains it, then only the folder does. Newest first within each.
4. **Notes,** by what's written in them, shown by their first line.

- File search starts at two letters, and waits 180ms for a pause in the typing. Keep the last
  results up until the new ones arrive, so the list doesn't blink.
- Show 12 files at most, and say how many more there are.
- **Enter** takes the first result.
- **Each kind of file opens in its own app:** text in the editor, notes in Notes, pictures in
  Photos, sound and video in the player. Anything else opens in the user's file service if it can
  show it, or downloads. If the app is already open, ask it to switch to the file. Don't reload it,
  because it may hold text that isn't saved.

**Every app is a real link.** Ctrl-click and middle-click then open a new tab, as they do anywhere
else on the web.

### Arrange apps

A list of every app with a handle to drag it by and a Hide or Show button. Hidden apps stay in this
list, leave the drawer, and still turn up in search. The arrow keys move the row whose handle is
focused. The order is shared by every device. "Sign out" is at the bottom.

### Desktop icons

- **One click selects, a double-click opens.** With a finger, a tap opens.
- They sit on a grid of 106 x 98px cells. Drag one, and it lands in the nearest free cell.
- The first time, show the first ten apps in columns of five, from the top left.
- **If a saved cell doesn't exist on this screen,** show the icon in the nearest free one, and don't
  save that. Otherwise one visit from a small screen scrambles the big one.
- The click that ends a drag must not open the app.
- **Tidy up icons** lines them up in columns, in the user's order.
- Settings can hide them all.

### Right-click menus

| On | Items |
|---|---|
| Wallpaper | Apps, Tidy up icons, Change wallpaper, Arrange apps, Settings |
| Icon, or an app in the drawer | Open, Open in new tab, Add to or Remove from desktop. In the drawer, also Show in or Hide from app list |
| Title bar or taskbar button | Minimize or Restore, Maximize or Restore size, Left half, Right half, Top half, Bottom half, Reload, Open in new tab, Move to desktop 2, 3 or 4, Close |

Keep menus inside the screen. Put a see-through layer behind each one, because a click inside an
app's frame can't be seen by Benchtop and the menu would stay open. Esc closes it.

### Several desktops

- One to four, set in Settings. The default is two. With one, the numbers disappear from the
  taskbar.
- Each window belongs to one desktop, and the taskbar shows only that desktop's windows.
- In the taskbar, the current desktop's number is in the accent, and numbers with windows on them are
  brighter than empty ones.
- **Switching changes only what's visible.** Nothing reloads.
- If the number of desktops goes down, windows on the missing ones move to the last one left.
- Desktops belong to the wide layout. The phone shows every open app.

### All windows

A taskbar button shrinks every open window, from every desktop, into a grid. They're the real windows
and still live, not pictures.

- Pick the number of columns that makes the windows biggest. Never enlarge one past its real size.
- Only a `transform` changes. Inside, each app keeps its real size, so a terminal doesn't notice.
- A layer on top holds the names, the desktop numbers, the close buttons and the clicks.
- Clicking a window goes to it. Clicking an empty spot, or Esc, goes back.
- Dim the wallpaper behind it. If nothing is open, say so.

### Wallpaper

A picker with a small picture of each choice: the default, whatever is in the user's wallpaper
folder, and Plain. It changes behind the picker right away, with no save button. The wallpaper is the
same on every device and on the lock screen.

### System widget

In the bottom right, or the top right by choice. Machine name and system version, uptime, processor
with temperature and a graph, memory, Wi-Fi signal, network up and down with graphs, free disk space, and the
three busiest programs.

- Ask for readings every 2 seconds, and only while the widget is on screen. The graphs keep the last
  40.
- The server measures only while someone has asked in the last 30 seconds. An idle Benchtop costs
  nothing.
- Divide a program's processor use by the number of cores, so that 100% means the whole machine.
- Leave the temperature out if the machine doesn't report one. Never make one up.
- **Wi-Fi is the machine's own signal** to its access point, in percent and dBm. Leave the row out if it's on a
  cable. A browser is never told the signal of the device it runs on, so don't offer that one. On Linux, read
  `/proc/net/wireless`. It costs nothing, and starting a program every 2 seconds does.
- Clicks pass through it to the desktop.
- Settings can hide it, or only its program list.

### Calendar

The clock opens it, in the bottom right.

- A month with six full weeks, so it doesn't change height. Today is in the accent. Days with events
  have a dot. The buttons are back, forward and Today.
- Below it, the chosen day's events, and Add. An event has a title, a date, an optional time and
  notes. No time means all day.
- Click an event to change or delete it. Events that come from a calendar the user can't edit open to
  read, and say so.
- The clock has a dot when something is on today.
- **Benchtop has its own calendar, and it needs no account.** Events are stored on the server, so every
  device has them. Someone who already uses an online calendar can have it here in place of this one. It's
  their choice, and `docs/13-connections.md` covers both.
- If a save fails, say so and keep what was typed.
- In Settings: the week starts on Sunday or Monday, 12 or 24-hour clock, date on or off, dot on or
  off.

### Full screen

Full screen covers all of Benchtop, not one app.

Browsers use Esc to leave full screen, but terminals and AI consoles need that key. Where the browser
allows it (Chrome and Edge, over `https`), ask for it with
`navigator.keyboard.lock(['Escape', 'KeyW', 'KeyT', 'KeyN'])`. A tap of Esc then goes to the app, and
**holding** it leaves full screen. Ctrl+W, Ctrl+T and Ctrl+N reach the app too, and don't close the
tab that all of Benchtop is in. In other browsers Esc leaves full screen as usual. Let go of the keys
when full screen ends.

### Keyboard

| Key | Does |
|---|---|
| F12, or Ctrl+\` | Console down and up |
| Ctrl+Alt+Left or Right | Previous or next desktop |
| Alt+Shift+L | Lock |
| Esc | Close the open panel or menu, or leave all windows |
| Enter, in search | Take the first result |

**These work only when Benchtop itself has the keyboard.** Keys typed in a service's page never reach
it. The built-in apps can pass the lock key along, since they're Benchtop's own pages. Because of this
limit, everything here also has a button.

### Saving

- Save after each change, about 400ms after it settles.
- **One save at a time, always with what's true now.** If you send every change by itself, they
  overtake each other and the server keeps an older one. If something changes while a save is on its
  way, send another when it finishes.
- If the server doesn't answer, keep the change and try again every 5 seconds.
- When the page is hidden or closed, send what's left with `navigator.sendBeacon`. A phone can stop a
  page at any time.
- Save nothing until the desktop has finished loading. Otherwise a half-built, empty one overwrites
  the real one.
- If the user reorders or hides apps while an app list is on its way, their change wins.

**Out of scope:** two windows of the same app, dragging files between apps, tiling window managers,
and different wallpapers for each desktop.

## Proof

Use a real browser that you can control, with at least three services or test pages open.

1. Type in an app without saving. Move it, resize it, snap it, maximize it, send it to another
   desktop, open all windows, and come back. The text is still there, and the server log shows that
   the page loaded once.
2. Drag a window to each edge and each corner. The preview matches where it lands, all eight times.
3. Drag a window slowly across other apps, and then quickly. The drag never stops or gets stuck.
4. Put two windows side by side and drag the line between them. Both change. Send the left one right.
   They swap. Repeat with one above the other.
5. Drag a window as far as it goes in every direction and let go. Its title bar can always be reached.
6. Close a window and open it again. It's in the same place, with a fresh page.
7. Click inside an app that's behind another. It comes forward within a quarter of a second. Open an
   app that focuses its own text box, then click another window at once. The first doesn't jump back.
8. Stop a service and open it. The window says it isn't answering. Start the service. It loads without
   being touched.
9. Open a service that refuses to be framed. It opens in a new tab.
10. Search for an app, a hidden app, a file, words inside a note, and `2+3*4`. Each is found, and the
    sum says 14. Search for `alert(1)`. Nothing runs.
11. Reload with six apps open and one in front. The server log shows only the visible ones loading.
12. Rearrange the icons on a large window, make it small, then large again. They're back where they
    were.
13. Put windows on three desktops, then set the number to one. Every window is on the one that's left.
14. Go full screen in Chrome over `https`, with a terminal in front. Tap Esc and the terminal gets it.
    Hold Esc and full screen ends.
15. Add, change and delete a calendar event. Each shows on a second device within 5 minutes, or as
    soon as its calendar is opened.
16. Hide the widget. The page stops asking for readings, and half a minute later the server stops
    measuring.
17. Drag a window for ten seconds and count the saves. There are only a few. Then change something and
    close the tab at once. The change was kept.
18. With the mouse alone, and then a keyboard alone, reach every button on the taskbar and in the
    drawer. The focused one is visible.
