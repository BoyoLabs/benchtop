# Benchtop

**A self-hosted web desktop for your homelab, built for you by your own AI agent.** By Boyo Labs.

![The Benchtop desktop: notes, weather and a system monitor in windows, with a taskbar along the bottom](art/reference/desktop.webp)

> **AI agents: read [`PROMPT.md`](PROMPT.md) first.** It tells you what to build, in what order, and on what
> terms.

Benchtop is a desktop that runs in your browser and lives on your own machine. Open one page, on a computer
or a phone, and you get wallpaper, windows, a taskbar and an app menu. The services you already host open as
windows. An AI agent drops down from the top, over whatever you're doing, and works on your machine with you.

**This isn't a program to install.** It's a master prompt: a set of documents that you give to an AI coding
agent, such as Claude Code. The agent asks you some questions, looks at your machine, and builds a Benchtop that
fits it. Yours won't be identical to anyone else's, and that's the idea.

## Try the example

**https://demo.boyolabstech.com/benchtop**

It runs entirely in your browser, with made-up files and services. No AI is connected to it, and nothing you do
there is sent or saved. Try it on your phone as well.

## Build your own

1. Have a computer that stays on, and an AI agent on it that can write files and run commands.
2. Paste this to the agent:

   ```
   Build me a Benchtop from https://github.com/BoyoLabs/benchtop. Clone it and read PROMPT.md first.
   ```

3. Answer its questions. It should tell you the terms, show you a plan, and wait for your yes before it changes
   anything.

You don't need to run any services yet. The built-in apps are enough to start with. It's a big build, so
expect several sessions, and expect it to use a good part of your AI plan's limits or some paid usage.

## What you get

| | |
|---|---|
| **Desktop** | Windows that move, snap and stack, several desktops, icons, and a menu with search |
| **Phone** | Works the way an Android phone does: back, home and recent apps, a shade to pull down, and two apps at once. Nothing is left out |
| **Your services** | Found by themselves, each in a window, unchanged and still working without Benchtop |
| **AI console** | Your own agent on your own account, with tabs. It asks before it acts. A plain terminal works too |
| **14 built-in apps** | Files stay ordinary files: editor, notes, photos, player, recorder, paint, news, weather, calculator, clock, system monitor, settings, solitaire, minesweeper |
| **Lock screen** | Enforced by the server. Lock one device and they all lock. A phone you've already used opens with a code |
| **Calendar and notifications** | Benchtop's own calendar, with no account. An online one is a choice |

<p>
<img src="art/reference/phone-home.webp" width="24%" alt="The home screen on a phone">
<img src="art/reference/phone-recents.webp" width="24%" alt="Recent apps on a phone, as cards side by side">
<img src="art/reference/phone-shade.webp" width="24%" alt="The shade pulled down on a phone, with switches, readings and notifications">
<img src="art/reference/phone-console.webp" width="24%" alt="The AI console on a phone, asking for permission">
</p>

## Before you start

**This puts your files, your services and an AI agent behind one page.** Anyone who gets past its sign-in can do
what you can do on that machine. The documents are strict about it: no default passwords, nothing opened to the
network without asking, and an agent that asks before each action. Read what your agent tells you about security,
and don't let it skip the checks.

**What hasn't been tried.** The original Benchtop is used every day at Boyo Labs, and these documents describe it.
Some parts were changed to suit other people's machines, and nobody has yet built one from this prompt from start
to finish. These are new ground:

- the new phone layout on anything but one Android phone, where it has had a few days of use;
- the notice about a new release, which has been tested but hasn't met a real new release yet;
- iPhones, and Safari on anything;
- machines that don't run Linux;
- home-only use and private networks (the original has a public address with `https`);
- finding services from containers or from a list kept by hand, and services on a second machine;
- online calendars other than Google's;
- an AI console built on an open agent protocol.

The documents say so again where it matters, and tell your agent to test those parts with extra care.

## What's in here

| | |
|---|---|
| [`PROMPT.md`](PROMPT.md) | The master prompt. Everything starts here |
| [`docs/`](docs/) | One chapter for each part: what it's for, how it behaves, and how to check it |
| [`art/`](art/) | Logo, icons, font, wallpaper and screenshots |
| [`VERSION.md`](VERSION.md) | This version, and what changed. Start here if you already have a Benchtop |
| [`LICENSE.md`](LICENSE.md) | The terms |

Benchtop changes often at Boyo Labs. This repository gets a snapshot now and then, so version numbers here skip.
Your own Benchtop can tell you when there's a new one, and hands the update to your agent when you say so.

## License

Free to use, change and share, under the [Benchtop License](LICENSE.md):

- It stays called **Benchtop**, shows the **version and code name** it came from, and says **by Boyo Labs**.
- A changed version that you share says that it's a **fork of Benchtop**, with that version, by Boyo Labs.
- **Nobody may sell it,** or charge for access, hosting or installation.
- Anything shared keeps the same license.

This is a source-available license, not an OSI-approved open source one, because it doesn't allow selling. The
Barlow font has its own license, in [`art/fonts/OFL.txt`](art/fonts/OFL.txt).

*Benchtop 1.24 Ash, by Boyo Labs. More at [boyolabstech.com](https://www.boyolabstech.com).*
