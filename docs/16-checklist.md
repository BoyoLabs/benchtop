# 16. Before you say it's finished

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

One honest look at the whole thing, by you, before the user relies on it. Done means that every line below is
ticked, or is written down with the reason why it isn't.

The user will put real work in here, and possibly real access to their machine. "It should work" isn't an answer
to any of these.

## Shape

**How to do it**

- Go from top to bottom, on the finished build, after its last change. A check that passed last week, before
  three more features, doesn't count.
- Each line is one of: **passed**, **failed**, **couldn't check**, or **left out on purpose**. Write the last
  three into `BENCHTOP.md` with the reason.
- If you fix something, repeat the checks of that part, and `check.sh`.
- **Never mark something as passed because the code looks right.** Do it, and look at the result.

### 1. Terms

- [ ] The user has been told the terms and agreed.
- [ ] About shows "Benchtop 1.24 Ash by Boyo Labs" without scrolling, on a computer and on a phone. A name of
  the user's own stands beside it.
- [ ] `LICENSE.md` is in the build's folder, and About links to it.
- [ ] The note for later AI sessions is in the file that the user's AI reads.
- [ ] If the user plans to share it: it's called a fork of Benchtop 1.24 Ash by Boyo Labs, in the software and
  in its README, and nobody is charged.

### 2. Each chapter's own Proof

- [ ] The example was looked at before building started, and `BENCHTOP.md` says how. The finished build has been
  compared with it, or with its screenshots, side by side on both screen sizes.
- [ ] 01 Principles
- [ ] 02 How it's put together
- [ ] 03 Security
- [ ] 04 The look
- [ ] 05 The desktop
- [ ] 06 The phone
- [ ] 07 Sign-in and lock
- [ ] 08 Services
- [ ] 09 The console
- [ ] 10 Built-in apps
- [ ] 11 Notifications
- [ ] 12 Settings
- [ ] 13 Connections: the first five, and those for whatever is connected
- [ ] 14 Running it
- [ ] 15 Problems already solved

### 3. Security, once more

These are worth doing twice, because features that came later can undo them.

- [ ] List every address that the server and the console have, from the code. Call each without signing in. Only
  the public ones answer.
- [ ] Call them all again while signed in and locked. Only the lock's own list answers.
- [ ] Neither one can be reached directly from another device. If there's a public address, try it from outside
  the user's home, for example with a phone that's off the Wi-Fi.
- [ ] Neither one runs as the administrator.
- [ ] Search the code, page, logs, `git` history and backup for every secret. None are readable.
- [ ] Every test account, password, file, service and permission is gone.
- [ ] Nothing from outside can start the agent. The Update button types a request, and only the user sends it.
- [ ] The user has set the sign-in code and the lock password themselves, and they're different.
- [ ] The user can get into the machine without Benchtop, and has just done it.
- [ ] You have told them in plain words what someone could do who gets past both screens.

### 4. A day with it

Do this in one go, the way that the user would.

1. Sign in on the computer and unlock.
2. Open three services and two built-in apps. Snap two side by side.
3. Write a note. Leave half a sentence in the text editor, unsaved.
4. Ask the console to do something small, such as adding a line to a test file, and allow it. With a terminal,
   run a command.
5. Add something to the calendar for later today.
6. Lock from the computer. On the phone, sign in and unlock with the password. The same apps are in recent apps.
   Lock it, and unlock it with the code.
7. On the phone, finish the note and use the console. Start a song or a timer.
8. Change the accent on the phone. The computer follows once it's unlocked.
9. Restart Benchtop. Both pages carry on.
10. Go back to the computer and unlock. The half sentence is still there.
11. Leave it alone until it locks by itself.

- [ ] All of it worked, with nothing in the browser's console or the server's log that you can't explain.

### 5. How it holds up

- [ ] With every app open and nobody using it for ten minutes, the server uses almost no processor, and its
  memory isn't growing.
- [ ] The desktop is ready within two seconds on the user's own network, not counting the services' pages.
- [ ] It has run for a whole day, and still does.
- [ ] The machine has been restarted, and everything came back.
- [ ] A backup was made by the schedule, and has been restored once.

### 6. Beside the example

- [ ] Your screenshots stand next to the example's: desktop, drawer, Settings, lock screen and phone. Each
  difference is on purpose.
- [ ] Read every word on the screen. They're short and plain, and nothing is left over from testing.

### 7. What only the user can check

Ask them to try these on their own devices, and wait for the answer.

- [ ] Typing on the phone, with the keyboard up.
- [ ] The three buttons, the phone's own back swipe, and turning the phone. Nothing leaves the browser by accident.
- [ ] Unlocking the phone with the code, typed fast.
- [ ] Pulling down the shade, and full screen.
- [ ] A photo, a video and a recording on the phone.
- [ ] Whether the sizes and the speed feel right.
- [ ] That a security alert reaches them outside Benchtop, if that's set up.

### 8. Handing it over

- [ ] **`BENCHTOP.md` is complete.** Someone with only that file and a backup could rebuild it. It has the
  version, the answers from the interview, what's in it, what was left out and why, the changes, and the
  commands to start, stop, change, back up and recover. It has no secrets.
- [ ] The user has the recovery table somewhere outside Benchtop.
- [ ] Show them around, in about ten minutes: open and snap a window, the drawer's search, the console and how
  to stop it, locking everywhere, the bell, Settings, and what to do when it doesn't open. On the phone: the three
  buttons, holding home, the shade, recent apps and splitting the screen.
- [ ] Tell them how to ask for changes: open the console and say what they'd like.

**Then report,** in this order: what works, what you couldn't check, what was left out, and anything that they
should do soon. Put problems first if there are any that matter. Don't bury one at the end of a long list of
successes.

**Out of scope:** nothing. If it's in the build, it's in here.

## Proof

1. Every box above has an answer, and every answer that isn't "passed" is in `BENCHTOP.md`.
2. Start a new session of the user's AI, with no memory of this one, and ask it: "What is this, which version,
   how do I change it, and what mustn't I do?" It answers correctly from the files alone, terms included.
3. The user has used it for something real, and said that it's theirs.
