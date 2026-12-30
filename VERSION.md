# Version

**Benchtop 1.23 Ash**, by Boyo Labs. Snapshot from December 30, 2026.

This is the second public release of the prompt. The first was 1.15.1.

## How the numbers work

- **1.23** is the version. The first number is the major version, and the second
  goes up with each round of new features. A third number, when there is one, is a
  round of fixes.
- **Ash** is the code name. It belongs to the major version, so every 1.x is Ash.
  Code names are trees in alphabetical order, and the next one is Birch.

Benchtop is in daily use at Boyo Labs and changes often. This repository gets a
snapshot now and then, and always for a new major version, so the numbers here
skip. A release can go from 1.15 to 1.37 with nothing missing.

## Your build's version

Your Benchtop shows the version of the prompt it was built from. Your own changes
don't change that number. If you want to number your own changes, give them a
separate number beside your own name:

> Miller's Workshop 3, a fork of Benchtop 1.23 Ash by Boyo Labs

## What's new

### 1.23 Ash

Mostly the phone. If you already have a Benchtop, tell your AI agent: "Update my Benchtop from
https://github.com/BoyoLabs/benchtop." It reads this list and adds what's new without rebuilding the rest.

**The phone works like an Android phone now** (`docs/06-phone.md`, written new)

- Three buttons at the bottom: back, home and recent apps. Holding home drops the AI console down.
- Back closes what's open inside an app first, then goes home. It doesn't leave Benchtop.
- Recent apps are the real apps as cards, side by side. Flick one up to close it, or split the screen with it.
- A shade comes down from the top bar: buttons for search, files, services, sound, full screen and staying upright, the app
  on screen with its buttons, the machine's readings, and the notifications.
- A home screen with a dock, and all apps on a page of their own with search.
- Full screen that comes back by itself with the next touch after the phone has turned it off.
- The earlier phone layout, a small desktop with a taskbar, is still described as a choice. So are swipes in place of
  the buttons, along with why they aren't the default: they get mixed up with the phone's own.

**Unlocking a phone with the code** (`docs/07-lock.md`)

- Once a phone has been opened with the password, the sign-in code unlocks it from then on, on a number pad.
- Four wrong codes, signing out, a new password or "Lock other devices" bring the password back. A new device
  always needs the password.
- It can be for phones only (the default), for every device, or off.

**Smaller things**

- The system widget shows the machine's Wi-Fi signal, if it's on Wi-Fi (`docs/05-desktop.md`).
- Apps can use a plugged-in music keyboard and choose the speakers (`docs/05-desktop.md`).
- The rows for all this in Settings (`docs/12-settings.md`), nine new entries in the gotchas
  (`docs/15-gotchas.md`), and new pictures and sizes for the phone (`docs/04-look.md`).

**Updating a build from 1.15.1:** do the lock first, then the phone, then the smaller things. Where the user has changed
their phone layout themselves, ask before replacing it, and keep the old one as a choice if they like it. Run
the Proof sections of 06 and 07 again in full.

### 1.15.1 Ash

The first public release: the master prompt, seventeen documents, the art and
the license.
