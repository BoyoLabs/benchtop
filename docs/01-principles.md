# 01. The principles

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

These rules are what make Benchtop feel like a place and not a page of links. They
came from daily use, mostly from something going wrong or getting in the way. They
apply to every part, and to every change made later. Done means all of them hold
at the same time.

## Shape

### 1. Switching apps never reloads them

An app keeps its scroll position, half-typed text and playing music while others
are in front of it, minimized, or on another desktop.

*In practice:* a frame reloads if it's removed from the page or moved to another
place in it. Add each app's window to the page once and leave it there. After
that, change only its styling: position, size, stacking order, visibility. Never
re-attach, sort or re-parent an open window.

### 2. Closing and reopening an app gives a fresh copy

If the user changes one of their services, closing its window and opening it again
must show the new version, with no cache to clear.

*In practice:* closing destroys the frame. Opening creates a new one, with a
one-time value on the end of the address so the browser can't answer with a saved
page. A service's own script and style files can still be cached, so give those a
version in their address too.

### 3. Changing Benchtop never breaks one that's open

The user will often be changing Benchtop from the console inside it. If the page
reloaded itself, it would take their work with it.

*In practice:* the page never reloads or navigates by itself. Not for a new
version, a server error, a lost connection or an expired sign-in. Those show a
message, and the user decides when to reload. Don't use a service worker, since it
can reload the page. Server calls may gain new fields, but existing ones keep
their names and meaning, because pages loaded before the change are still using
them.

### 4. New ways are added and old ways are kept

When something gets a new way of working, make the new way the default and keep
the old one as a choice in Settings. Nothing the user relies on should disappear in
an update.

### 5. One desktop on every device

Benchtop is one machine seen through several screens. Open an app on the computer
and it's open on the phone. Close it on one and it's closed on the other. Reading a
notification, changing a setting or locking works the same way.

*In practice:* **which** apps are open is kept on the server and shared. **How**
they're arranged is kept separately for the wide layout and the phone layout. An
app that arrives from another device comes in minimized, and doesn't load until
it's opened. Coming back to a device brings forward the app used last on any of
them.

### 6. The phone isn't a lesser version

It works the way phones do, one app at a time, with back, home and recent apps. But
nothing is left out or made simpler because the screen is small. It has the same apps,
files, search and console, and it's made for someone who runs a server.
Everything that can be done on the computer can be done on the phone, without a
keyboard, a right click or hovering. If a feature needs a key press, it also needs
something to tap.

### 7. The server decides what's allowed

Anything that protects the user is enforced on the server. A lock screen drawn over
the page isn't a lock. Assume the page can be changed by whoever is looking at it.

### 8. The user's services stay independent

Benchtop shows other services and doesn't take them over. Each keeps its own
address, sign-in and data, and keeps working if Benchtop is stopped. The way into
the machine that the user had before Benchtop has to stay open, so that a broken
Benchtop never locks them out.

### 9. Nothing to maintain by hand

Where the machine can answer a question, ask it and don't keep a list. Find the
services from wherever they're already defined. Test whether one can be shown
inside Benchtop, and don't assume. Read the version from one place.

### 10. Things move, briefly

Windows grow, fade and slide, and never blink in and out, so the eye can follow
where things went. It's quick, and it never makes the user wait. Settings has a
faster option and an off switch, and the device's own reduced-motion setting is
respected.

### 11. Options live in Settings

Every choice goes in the Settings app, with a sensible default, saved on the server
so that every device agrees. No hidden switches and no one-off buttons.

### 12. Say what's happening, in plain words

If a service is down, say which one. If something failed, say what and what to try.
Never report success without checking: after a restart, ask the service if it's
really back.

### 13. Explain the code

Write down why things are the way they are, in comments, for someone arriving
months later with no memory of today. The next reader will usually be another AI
session or the user, and neither will know what you know now.

### If two rules pull against each other

Protecting the user comes first (7 and 8), then not losing their work (1 and 3),
then everything else.

## Proof

Run these again after any change to the desktop, the server or the way apps open.

1. **Switching:** type into an app without saving, open three others, switch
   desktops, minimize it and come back. The text is still there, and the server log
   shows the app's page was loaded once.
2. **Fresh copy:** change a word on a test page, then close and reopen its window.
   The new word shows, with no forced refresh.
3. **Open page survives:** with Benchtop open and text typed in an app, restart the
   server. The page doesn't reload, the text is still there, and it recovers by
   itself.
4. **Older page:** keep a page open from before a change to the server. It still
   works afterwards.
5. **Two screens:** open Benchtop in a wide window and in a phone-sized one, each
   with its own sign-in. Opening and closing an app in one shows up in the other,
   and the arrangement in each stays its own.
6. **Phone only:** using touch alone, open, switch, split, reload and close an
   app, find a file, change a setting, use the console and lock it.
7. **Server decides:** while locked, call the server directly with that session's
   cookie. It refuses everything except what the lock screen needs.
8. **Independence:** stop Benchtop. The user's services, and their other way into
   the machine, still work.
9. **Motion:** set motion to off, and then set the device to reduced motion. Both
   are respected.
