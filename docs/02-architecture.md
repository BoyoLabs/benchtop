# 02. How it's put together

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

A small server, a plain web page, and a few files on disk. Simple enough that one
person and an AI can keep it running for years. Done means a server that starts on
the user's machine, serves the page only to them, remembers their desktop, and can
be changed without disturbing a page that's open.

## Shape

### The parts

```
 browser (computer, phone, tablet)
   |
   |  the Benchtop page: desktop, taskbar, drawer, windows, lock screen
   |     |-- window: built-in app        a page from the Benchtop server
   |     |-- window: one of their services   a page from that service itself
   |     '-- drop-down: the console      a page from the console service
   |
 their machine
   |-- Benchtop server    sign-in, lock, saved desktop, built-in apps, files
   |-- console service    the AI agent or terminal, as a process of its own
   '-- their services     whatever they already run, unchanged
```

- **Every app is a page in a frame** (`<iframe>`). Built-in apps are pages of the
  Benchtop server. The user's services are framed from their own addresses.
- **Benchtop doesn't proxy the services.** Each keeps its own sign-in, cookies and
  live connections, and nothing breaks if Benchtop restarts. The cost is signing in
  to each service once per device.
- **The console is its own process.** The user changes Benchtop from inside it, so
  restarting Benchtop must never kill the agent that's doing the work.

### The default stack

Use this unless the interview turned up a reason not to:

- **Server:** Python with Flask, listening on `127.0.0.1` only.
- **Page:** HTML, CSS and plain JavaScript. No framework and no build step, so any
  file can be read, changed and reloaded.
- **Storage:** small JSON files, plus ordinary files in the user's folder. No
  database.
- **System readings:** `psutil`. **Image thumbnails:** Pillow.

If you use something else, keep these properties: it listens where
`docs/03-security.md` allows, one process owns the saved state, and someone can
follow the code without special tools.

**Run one server process, with threads.** Failed sign-in counts and the lock around
the state file live in that process's memory. With several worker processes, each
has its own count, and two of them can overwrite each other's saves.

### Files

```
benchtop/
  LICENSE.md  BENCHTOP.md  AGENTS.md (or the file the user's AI tool reads)
  app.py            pages, the gate, the app list, saved state, settings
  lock.py           sessions, lock state, password, recovery commands
  files.py          the user's folder: list, read, save, search, thumbnails
  release.py        version, code name, what's new. The only place they're written
  check.sh          the checks to run before every restart
  static/           page, styles, scripts, fonts, icons, wallpapers
  private/          never served, never backed up in the clear, owner-only
    secrets.json    session key, sign-in code hash, lock password hash
    sessions.json   lock state of each signed-in device, and whether its code may unlock it
    restart.json    the services it may restart, if any
  data/
    state.json      the desktop: see below
    appdata.json    small things built-in apps remember
    inbox.json      server notifications
    calendar.json   Benchtop's own calendar
    services.json   names and categories for the user's services
    updates.json    the newest release on GitHub, and when it was last asked
```

Every path can be overridden by an environment variable, so a test copy can run on
another port with made-up data and never touch the real files.

### What's saved

All of it is on the server. The machine is the desktop, and each device is a window
onto it. Browser storage is only for things that belong to one device.

| In `state.json` | Holds | Shared? |
|---|---|---|
| `open` | which apps are open, in the order opened; the one used last; a change counter `rev` | Every device |
| `layouts.desktop`, `layouts.phone` | how each window sits, the active one, the current desktop, the phone's split pair and the line between them, and `places`: where each app was last time, open or not | Per layout |
| `desk` | which icons are on the desktop and where; the phone's own icon positions and its dock; wallpaper; drop-down height | Every device, except icon positions |
| `prefs` | the user's app order, and hidden apps | Every device |
| `settings` | only settings changed from their defaults | Every device |
| `inbox` | the highest notification id seen, and the highest cleared | Every device |

- **Sizes and positions are fractions of the work area,** from 0 to 1, so a layout
  made on one screen opens sensibly on another.
- **Save by replacing.** Write a temporary file beside the real one, flush it to
  disk, then rename it over the original. Read, change and write under one lock.
- **Clean everything that comes in.** Keep known fields, clamp numbers, cap list
  lengths and string lengths, and drop what doesn't fit. An unreadable state file
  means an empty desktop, not a crash. (Lock state is the exception: unreadable
  means locked.)
- **When you add a new section to the state, add it to the reader too.** If the
  reader only returns the sections it knows, the next save wipes the new one.

### Server calls

Choose your own paths. These are the jobs:

| Job | Notes |
|---|---|
| List apps | id, short label, name, description, category, address, can it be framed, is it up, is it hidden; plus the current version and a build number |
| Get the desktop | layouts, desk and open apps, in one call |
| Save a layout | one layout at a time; also accepts a page's last-moment save as it closes |
| Open, close or focus an app | one app per message, answered with the full list and `rev` |
| Save desk, order and hidden apps | separate from layouts, so an older page can't wipe them |
| Read and change settings | send only what changed; unknown keys and bad values are ignored |
| Lock calls | `docs/07-lock.md` |
| Files, notes, search | `docs/10-apps.md` |
| Notifications | `docs/11-notifications.md` |
| System readings | processor, memory, disk, temperatures, uptime, top processes |
| Version | current version, what's new, build number; the newest release on GitHub, and a call that asks now |

Answers are JSON. Errors have a short sentence the page can show as it is. Use the
status codes consistently, because the page acts on them: **401** not signed in,
**423** locked, **409** the file changed since it was opened, **429** too many tries.

### Sharing the open apps

This is the easiest part to get subtly wrong.

- **Send events, not lists.** A page says "opened X", "closed X" or "focused X". It
  never saves the whole list. A computer left on at home holds an old list, and if
  it saved that, it would undo everything the phone did since.
- **`rev` goes up with every change.** A page ignores any answer older than one it
  has already seen.
- **One message at a time, in order.** Only act on an answer when nothing of your own
  is still waiting to go. Otherwise an answer from just before "opened X" closes the
  window the user just opened. For the same reason, drop the answer to a read that
  was sent before one of your messages.
- **When a page catches up:** as it loads, when it comes back into view, and every
  30 seconds while visible. Only the first two bring the last-used app to the front.
  The 30-second one never moves anything under the user's hands.
- **Arrivals are quiet.** An app opened elsewhere appears minimized, and its page
  loads only when it's looked at, so a phone never starts six apps at once.
- **Unknown app in the list?** Leave it alone. This page may just be older than the
  app. Never close it on the server.

### Starting up

1. Ask for the lock state first. If locked, show the lock screen and build nothing
   else: no windows, no frames, no app list.
2. Get the app list and the desktop together.
3. Create the windows, in the order they were opened, from the shared list and this
   layout's own positions. Load only the visible ones.
4. Bring forward the app used last on any device.
5. Then load the settings, calendar, notifications and system readings.

If the server isn't answering, keep trying quietly every couple of seconds. Don't
show an error page.

### Versions and caching

Two different numbers:

- **The version,** "Benchtop 1.24 Ash", is for people. It lives in `release.py` with
  the code name and the what's-new list.
- **The build number** is a hash of the page's own files. Put it on the end of every
  script, style, icon and logo address. Proxies and browsers can keep those files for
  hours whatever you tell them, and a new address is the only sure way past that.

An open page compares its build number with the server's. If they differ, it says an
update is available and offers a Reload button. It never reloads by itself.

Pages and data are sent with `Cache-Control: no-cache`. Wallpapers and thumbnails may
be kept, but only by the user's own browser (`private`).

### What the framed pages can and can't do

- A frame shares the user's sign-in for its service only if the browser counts both
  as the **same site**: the same domain (`desk.example.com` and `files.example.com`),
  or the same machine address on different ports, with the same `http` or `https`.
  Different domains count as strangers, and their sign-in is usually blocked inside a
  frame.
- An `https` page can't show an `http` page in a frame. If Benchtop is on `https`, the
  services need it too.
- Cookies ignore port numbers. If Benchtop and a service are on the same address with
  different ports, give Benchtop's cookie a name nothing else would use.
- The microphone, copying to the clipboard and some notifications work only over
  `https` or on the machine itself. On plain `http` those features should explain why
  they're unavailable.
- Benchtop can't see inside a service's page: not its keys, its clicks or its
  contents. A few features need a small helper in the service's own page.
  `docs/08-services.md` covers when that's worth it.

**Out of scope:** several users, several machines behind one Benchtop, and working
offline.

## Proof

1. The server starts from a clean folder, creates its files, and answers.
2. Kill it in the middle of many quick saves, then start it again. `state.json` is
   still valid.
3. Put rubbish in `state.json` and restart. The desktop opens empty and the log says
   why.
4. Send it bad data: unknown settings, a window with a position of 9000, a list of ten
   thousand apps. Each is ignored or trimmed, and nothing breaks.
5. Two pages, with separate sign-ins: open, close and focus apps in both, quickly, for
   a minute. Both end up with the same list, and no window closes just after it was
   opened.
6. Leave a page open, close an app from the other one, then drag a window in the first.
   The closed app doesn't come back.
7. Save a layout from a computer-sized page. Open it at half that size. Every window
   is reachable.
8. Change a style file and reload normally. The change shows.
9. Restart Benchtop while the console is working on something. The console keeps going.
10. Start a second copy on another port with its own data. The real files don't change.
