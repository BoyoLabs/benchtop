# 12. Settings

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

A real settings app, like the one on any computer, with every choice Benchtop offers in one place. Done means
the user can find an option without help, sees it take effect at once, and finds the same setting on their other
devices.

## Shape

### How it works

- **It's an app in a window,** like the others, so changes show on the desktop behind it as they're made.
- **There's no Save button.** Each change is saved as it's made, and "Saved" shows for a moment. If it wasn't,
  say so.
- Group quick changes for a quarter of a second, so that dragging a slider sends one request and not fifty.
- **Settings are for the whole system,** and every device follows. Settings that only make sense on a phone or
  on a computer say so.
- **It applies without a reload:**
  - Benchtop pages in the same browser hear about it at once, through a `BroadcastChannel`, and read the
    settings again;
  - other devices pick it up at their 30-second refresh;
  - the built-in apps follow the accent and the clock style live as well.
- **One table on the server** has every setting with its default and what it allows. The server keeps only what
  differs from the default, so a better default reaches everyone who never touched it.
- Send only what changed. Unknown names and values that aren't allowed are ignored, so an older page or a newer
  one can't break anything.
- **A few buttons act on the screen in front of the user:** tidy up icons, forget window positions, open the
  calendar. They go to the Benchtop page around the window. If Settings is open in a tab of its own, they're
  greyed out and say why.
- Secrets never go through the settings calls. The lock password has its own (`docs/07-lock.md`).

### How it's laid out

Sections on the left, groups of rows on the right, as in `docs/04-look.md`. In a narrow window, the list comes
first and a section opens over it, with a back arrow. The phone's back button does the same.

Each row has a name, a short explanation if it needs one, and its control. **Keep choices flat.** Show the
options themselves and don't hide a second choice behind the first.

| Control | For |
|---|---|
| Switch | On or off |
| A row of buttons | Two to four choices |
| A list | Five or more |
| Slider with its number | A size |
| Button | Something that happens once |

### Appearance

| Setting | Default | Choices |
|---|---|---|
| Wallpaper | The workshop | The default, any picture in the user's wallpaper folder, Plain |
| Accent | Cedar | Cedar, amber, teal, green, blue, red, violet |
| Animations | Full | Full, quick, off |

Say where the wallpaper folder is. A picture that's put there shows up here by itself.

### Desktop

| Setting | Default | Choices |
|---|---|---|
| How many desktops | 2 | 1 to 4. Computer only |
| Desktop icons | On | On, off |
| Tidy up icons | | Button |
| Snapping | On | On, off |
| App names on the taskbar | On | Off shows only icons, so that more fit |
| Forget window positions | | Button. Closed apps open in a fresh place. Open windows stay put |

### Widgets

| Setting | Default | Choices |
|---|---|---|
| System widget | On | On, off |
| Position | Bottom right | Bottom right, top right |
| Top processes | On | On, off |
| Card on the phone's home screen | On | On, off |

### Taskbar and calendar

| Setting | Default | Choices |
|---|---|---|
| 24-hour time | What's usual where the user lives | On, off |
| Show the date | On | On, off. The phone never shows it |
| Week starts on | What's usual where the user lives | Sunday, Monday |
| Dot on the clock | On | On, off |
| Open the calendar | | Button |

**Where the calendar is kept** is here too (`docs/13-connections.md`). With Benchtop's own calendar, it's one
row: "Your calendar is kept on this machine", with a Connect button. That's a finished state and not a warning.
With an online calendar, it shows which account, which calendars show, which one new events go to, and
Disconnect.

### Notifications

| Setting | Default | Choices |
|---|---|---|
| Planned events | On | Ten minutes ahead |
| Services | On | When one stops, and when it's back |
| Benchtop updates | Bell | Bell, or the app drawer |
| Look for new releases | As they answered in the interview | On, off. Say that it asks GitHub once a day, sends nothing about them, and never installs anything |
| Play a sound | On | A timer rings either way |

Any kind of notification the user adds gets a switch here. If they've set up somewhere outside Benchtop to send
to, each kind has a second switch for that, off to begin with. **Security alerts have no switch.** Say so in a
line, with the reason. News has its own controls, in the News app.

### Console

| Setting | Default | Choices |
|---|---|---|
| Height | 55% | 20% to 95%. Dragging the bar changes it too |
| Width on a computer | 76% | 40% to 100%. A phone uses the full width |
| Pull tab | On | On, off. On a phone, its name in the top bar |
| Type straight into it | On | It gets the keyboard as it drops down. Never on a phone |
| Open its links in Benchtop | On | Off opens a new browser tab |

Show the keys here as well, with the note that they reach Benchtop only while it has the keyboard.

If the pull tab is off, the console still has its icon and its place in the drawer. On a phone, holding the home
button works as well. If the icons are hidden, searching the drawer still finds it. Settings for the AI itself, such as its
model, belong in the console.

### Apps

Every app, with a switch for whether it's in the drawer, and arrows to move it up or down. It's the same order
and the same hiding as Arrange apps in the drawer. Mark the ones that open in a new tab, and the ones that are
down. A hidden app stays in this list and in search.

### Phone

| Setting | Default | Choices |
|---|---|---|
| Works like | Android | Android, or a small desktop |
| Bottom bar | Buttons | Buttons, or gestures |
| Bar height | Raised | With gestures only. Raised, low |
| Back swipe | On | With gestures only |
| Console in the top bar | On | The same setting as the pull tab |
| Always upright | On | Off turns with the phone. Also in the shade |
| Full screen can turn | Off | On lets a game or video turn when it's in full screen |
| Card on the home screen | On | The same setting as in Widgets |

The first four rows are only for a build that has those choices (`docs/06-phone.md`). When one of them changes, the
rows that depend on it appear or go away at once.

If one of the user's services has a smaller page for phones (`docs/08-services.md`), its switch goes here, and
it's on by default.

Under these, a few lines on how the phone works, for the style that's chosen: what the three buttons do, that holding
home drops the console down, pulling down the shade and what's in it, holding an icon, flicking a card away, and
full screen. It's where people look when they're lost.

### System

What the machine is doing now, refreshed every 2 seconds while it's showing: name, uptime, processor,
temperature, memory, disk, network and the busiest programs. Then how many services are answering, and which
aren't. The System Monitor has the rest.

### Lock and account

| Setting | Default | Choices |
|---|---|---|
| Lock now | | Button. Locks every device |
| Lock after | 15 minutes | Never, 1, 5, 10, 15, 30, 60 minutes |
| Unlock with your code | Phones | Phones, all devices, off. Say that a device needs the password once first, and again after four wrong codes |
| Lock other devices | | Asks for the lock password. Shows how many are open. They need the password again afterwards |
| Change password | | The current one, the new one, and the new one again |
| Sign out | | Button. This device only |

`docs/07-lock.md` has the rules. Say plainly here that on a new device the sign-in code gets as far as the lock screen and no
further, and that each service in a window keeps its own sign-in.

### About

This page is the one part of Benchtop with fixed content. The terms in `PROMPT.md` require it.

1. **The credit,** at the top and always visible, beside the logo:

   > Benchtop 1.24 Ash by Boyo Labs

   If the user has shared their own version, or means to, it's in the form the license gives:

   > Miller's Workshop, a fork of Benchtop 1.24 Ash by Boyo Labs

   Read the version from `release.py`. If the user has their own name or logo, put it beside this one. It
   doesn't replace it.
2. **The license,** a link to the `LICENSE.md` that came with it, with one line saying that Benchtop is free and
   can't be sold.
3. **The machine:** processor, cores, memory, graphics, drives, board and firmware. The system, kernel, number
   of packages and when it was last updated. A button copies it all, since this is what people ask for when
   helping.
4. **This device:** browser, system, screen size and touch. Only the browser knows these.
5. **What's new:** each version with its date and notes, the newest open. The user's own changes are listed
   separately from Benchtop's, with their own numbers (`VERSION.md`).
6. **Newest release:** "You're up to date. The newest one on GitHub is 1.24. Checked today at 3:24 PM." Or that a
   newer one is available, with **Update**. **Check now** asks at once, and works with the daily check off. If the
   last check failed, say so here and nowhere else.
7. **Build number,** small. It tells two copies of the same version apart when something seems out of date.

Read all of it from the machine and keep the answer for five minutes. Nothing here is typed in by hand. Leave
out anything the machine can't tell you, and never show serial numbers, since people post screenshots of this
page.

### Adding a setting

When Benchtop gains an option: add a line to the table on the server, a row in the section where someone would
look for it, and the code that applies it. If it changes how something works, the new way is the default and the
old way stays as a choice (principle 4). Check it on an open page, in an older open page, and on a second
device.

Don't add a setting nobody asked for because you couldn't decide. Decide, and write down why.

**Out of scope:** settings for each device, themes made from scratch, import and export, and settings of the
user's own services.

## Proof

1. Go through every row in the tables above. Change it, see the effect without reloading, reload, and see that
   it stayed. Then put it back.
2. With Benchtop open on a second device, change the accent. The second one follows within 30 seconds, and no
   app on it reloads.
3. Compare this chapter with every "Settings" in the other chapters. Each option that's mentioned exists.
4. Drag the width slider from end to end. The server gets a few requests, not dozens.
5. Stop the server and change something. It says that it wasn't saved. Start the server and try again. It works.
6. Send the server an unknown setting, a wrong value, a number out of range and a list where a word should be.
   It ignores or trims each one, and the rest still work.
7. Look in `state.json` after changing one setting. Only that one is there.
8. Open Settings in a tab of its own. The screen buttons are greyed out and say why. Everything else works.
9. In a narrow window and on a phone: open a section, go back with the arrow and with the phone's back button.
   It returns to the list and doesn't leave the app. On the phone, one more back goes home.
10. Change the password with a wrong current one, with two that don't match, and with a short one. Each says
    what's wrong. Search the server's log for what was typed. It isn't there.
11. Open About. The credit line is there without scrolling, in a wide window and on a phone. The license opens.
    The specs match what the machine reports.
12. Reach and change every control with the keyboard alone. A screen reader says each one's name and state.
