# 07. Sign-in and the lock screen

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Benchtop locks the way a computer does. Walk away and it locks. Lock it in one place
and it's locked everywhere. Done means someone who finds a signed-in phone still can't get
in, the user can lock everything from whatever is in their hand, and
it looks and feels like a real operating system's lock screen.

## Shape

### Two steps

1. **Sign-in:** a short code, on a page with a number pad that suits a phone. It proves
   the device may talk to Benchtop at all, and lasts 30 days. At least 6 digits, and longer at
   a public address. (The example uses 4, because it protects nothing.)
2. **The lock:** a password, on the lock screen. It opens the desktop.

They're different secrets, and the code alone never opens a new device. Once a phone has had the
password, the code is enough there from then on. See "Unlocking with the code".

### The rules

1. **Locking is for the whole system.** Lock on any device and every signed-in device
   locks.
2. **Every new sign-in starts locked.** So does any session the server doesn't
   recognise. There's no setting to turn this off.
3. **Unlocking is for one device.** Each one has to be unlocked itself. Unlocking the
   computer never opens a phone left on a table.
4. **The idle timer is per device.** A quiet phone locks itself without locking the
   computer in use.
5. **"Lock other devices"** locks every device but this one. It asks for the password,
   and Settings shows how many others are open right now.
6. **A phone that has had the password once can be unlocked with the code.** Every other device
   needs the password.

### Unlocking with the code

A password is a lot to type on a phone, over and over, all day. On the original, the idle lock was the most
annoying thing about the phone until this was added.

**How a device earns it:** when the password opens a device, the server notes on that session that the
code may open it from now on, and whether it's a phone or a computer. Nothing else sets that note. The page says
which kind it is as it sends the password. Lying about it gains nothing, since it takes the password to say it.

**Which devices** is a choice in Settings: phones (default), all, or off. Phones are where typing a password
hurts. A computer in an office is where someone may have watched the code being typed. Note the kind even when
the setting doesn't allow it, so that changing the setting works at once.

**What takes it away,** so that the password is needed again:

- **Four wrong codes in a row** on that device. Keep the count on disk with the session, so a restart or
  another network address doesn't give more tries. It's one less than the five that shut an address out, so the
  user lands at the password box without also having to wait.
- Signing out.
- A new password, or one set by the recovery command.
- "Lock other devices", for the others. It's the answer to a lost phone.

An ordinary lock, from any device, doesn't take it away.

**On the server:** check in this order. May this session use the code? Is the address shut out? Count the try,
and only then compare. Wrong codes also count toward the address's total, like any wrong try. If the code isn't
allowed, say that the device needs the password, whether the code was right or not.

**Tell the user what it means:** someone who has their phone in hand and knows the code gets in. The code should
be one that nobody would guess, and not the phone's own. If that isn't good enough for them, set it to off.

### The server enforces it

The lock screen on the page is only the face of the lock. While a session is locked, the
server refuses everything with a 423, except what the lock screen needs:

- the page itself, its own files, and the wallpaper;
- reading the settings (it's drawn with the user's colour and clock style);
- lock state, unlock, lock, and sign out.

Any 423 the page gets, from any call, brings up the lock screen. A built-in app's window
that reloads while locked gets a blank dark page with a 423.

**Sessions.** At sign-in, each device gets a random id in its signed cookie. The lock
state is kept on the server, under that id: locked or not, never unlocked yet, last
activity, last seen, and whether the code may unlock it. It can't be kept in the cookie, because an old copy of a cookie that
said "unlocked" would still be validly signed. It's saved to disk, so a restart unlocks
nothing. If the file is missing or damaged, every session counts as locked. Forget
sessions once they've gone unseen for longer than the cookie lasts.

**What a locked device may show:** the time, the date, the wallpaper, how many services
are running, and how many notifications are waiting. Only the counts, never names or
contents.

### Locking by itself

Choices: never, 1, 5, 10, 15, 30 or 60 minutes. Default 15.

- **The server keeps the clock,** so it still locks if the tab is closed or the device is
  asleep. The next request finds it locked.
- **Only real use counts.** The page reports clicks, keys, touches and scrolling, at most
  once every 15 seconds, along with how long ago the last one was. The page's own regular
  requests never count, or it would never lock.
- **Framed apps are invisible to the page.** Built-in apps send it a small "activity"
  message. The user's own services can do the same with a small helper
  (`docs/08-services.md`). Without it, Benchtop may lock while the user is busy inside
  that service. Tell them, and suggest a longer time if it bothers them.
- **Accept that message only from known apps,** and let it mean nothing except "the user
  is active".
- When the page sees the time run out, it asks the server and shows the lock screen
  straight away.
- An open page checks the lock state every 5 seconds while visible, and again as soon as
  it comes back into view, so a lock made elsewhere shows up quickly.

### The password

- 8 to 200 characters, stored as described in `docs/03-security.md`.
- Set in the terminal during setup. Changed in Settings, which asks for the current one.
- Unlocking, by password or code, changing the password and "lock other devices" share one count of wrong
  tries, so none of them can be used to guess faster.
- When it's time to wait, the box is disabled and counts down: "Too many tries. Try again
  in 45 s."

**Recovery** is a command run on the machine itself: set a new password, unlock every
session, or show the status. It works without restarting Benchtop, because the server
notices that the files changed. Write the exact commands in `BENCHTOP.md`. Being able to
run commands on the machine is what proves it's the user, so there's no "forgot password"
on the page.

### What it covers, and what it doesn't

The lock covers Benchtop. The framed services keep their own sign-ins, so locking hides
them and blocks touch and typing, but doesn't sign the user out of them. Someone with that
device and a service's address could open the service directly. Tell the user this. It's
also what keeps a broken Benchtop from locking them out of everything.

Apps keep running underneath. Music keeps playing.

### How it looks and behaves

Two states:

- **Rest:** the wallpaper, a large clock and the date. Below them, small and quiet, the
  service count with a green or red dot, and the notification count. A hint at the bottom:
  "Press any key or click to unlock", or "Swipe up or tap to unlock" on a touch screen.
- **Unlock:** the wallpaper blurs, the clock slides up, and the user's picture or the bench
  logo appears with the password box, a show-password button and an arrow. On a device where the code is
  enough, there's a number pad instead.

**The number pad:**

- The server says which one to show, in the lock state. Send that while the device is unlocked too, so that it's
  known the moment it locks and the screen never changes from one to the other in front of the user.
- Round keys in three columns, with Clear and delete beside the 0, and dots that fill in. If the code's length is
  known, it's sent by itself at the last digit.
- **They're buttons, not a text box,** so the phone's keyboard stays down.
- **Act when a key is pressed, not when it's let go.** With two thumbs, the second finger lands before the first
  one lifts, and the phone sends no click for it.
- A real keyboard's digits work too.
- "Use password" switches to the box until the next lock, and "Use code" switches back.
- When the code stops being enough, change to the password box and say why: "Too many wrong codes. Use your
  password."

Getting between them:

- Any key, click, tap or swipe up goes from rest to unlock. A letter typed at rest becomes
  the first letter in the box.
- Escape, or 30 seconds with nothing typed, goes back to rest.
- A brand-new sign-in opens straight at unlock, with "Enter your password to finish signing
  in".
- A wrong password shakes the box, says so, and selects the text. A wrong code shakes the dots and clears them.
- "Caps Lock is on" appears under the box, but never replaces an error.
- The right password gives a brief confirmation. Then the lock screen fades away.

Also on it: **Sign out**, which is the one time the page goes somewhere by itself, because
the user asked for it, and **Full screen** in the bottom right corner. The full screen
button doesn't wake the password box.

**While locked:**

- Everything under it is made inert: no clicks, focus or typing reach it. Drawing over the
  desktop isn't enough, since Tab still moves through what's underneath.
- Catch keys before any other handler, so desktop shortcuts do nothing.
- End any app's own full screen first, or the app stays on top of the lock screen.
- Close open menus and the phone's keyboard.
- Nothing is reloaded or closed. After unlocking, everything is where it was.
- If the page was opened while locked, build the desktop only after unlocking.

**Ways to lock:** a Lock button in the app drawer, `Alt+Shift+L`, and Settings. Avoid
`Ctrl+Alt+L` and `Win+L`, which the user's own computer already uses.

**Tell the server first, then show the screen.** The lock screen asks the server for its
state as it appears. If the lock hasn't arrived yet, the answer is "unlocked" and the screen
goes away again. If the server doesn't answer, show the screen anyway.

**Out of scope:** fingerprint or face unlock, per-app locks, and several users.

## Proof

Use two separate sign-ins, A and B, and a test password.

1. Sign in with the code. The lock screen shows, and no app or app list was requested.
2. While locked, call every address the server has with A's cookie. Only the short list
   above answers. The rest are 423.
3. Unlock A. B is still locked.
4. Unlock B too, then lock from A. B shows the lock screen within about 5 seconds.
5. Copy A's cookie while it's unlocked, lock, and then use the copy. Still locked.
6. Restart the server while locked. Still locked.
7. Delete the sessions file, then try a damaged one. Everything asks for the password.
8. Set the time to 1 minute and leave a page open. It locks, even though the page keeps
   making its regular requests. Do it again with the tab closed.
9. Use a built-in app without touching the desktop for longer than that. It doesn't lock.
10. Enter wrong passwords on A until it makes you wait. The countdown shows, and a right
    password is refused until it ends. From B, unlocked and at the same network address,
    changing the password is refused too.
11. While locked, press Tab, Escape and every desktop shortcut. Nothing underneath reacts.
12. Type into an app, lock, unlock. The text is still there. Playing music never stopped.
13. "Lock other devices" with a wrong password does nothing. With the right one it locks B,
    and A stays open.
14. Run each recovery command. It works without a restart.
15. On a phone-sized touch screen: swipe up, unlock, and lock again, with no keyboard
    shortcut.
16. On a phone, sign in for the first time and send the right code to the unlock address yourself. It's refused.
    Unlock with the password and lock it. The number pad shows, and the code opens it.
17. Enter three wrong codes, restart the server, and enter one more. The password box shows, with the reason. The
    right code is refused now too. Unlock with the password, and the code works again after the next lock.
18. Lock the phone from the computer. The code still opens it. Use "Lock other devices" from the computer, then
    change the password. After each, the phone needs the password.
19. Unlock the computer with the password. It still asks for the password after a lock, until the setting is "all
    devices". Set it to off, and the phone asks for the password too.
20. Type the code fast with two thumbs, on the real phone. No digit is missed, and the phone's keyboard never
    comes up.
