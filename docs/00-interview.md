# 00. The interview

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Find out enough to build this person's Benchtop and not a generic one. Done means
you can write a plan they recognise as theirs, and you won't have to stop halfway
to ask something you should have asked at the start.

## Shape

**Before asking anything,** tell them the four terms in `PROMPT.md` and get their
agreement. Then look over the machine and skip any question it already answers:
operating system, processor and memory, free disk, what's running and on which
ports, which languages are installed, what starts things at boot, and whether an
AI tool or local model is already there. Only look. Change nothing yet.

**How to ask:**

- A few questions at a time, in the order below, most important first.
- Plain words. Not everyone reading this runs a homelab.
- Offer a recommendation with every question, so "your pick" is always an answer.
- If they don't know, choose the safe default and tell them what you chose.

**1. The machine**

| Ask | Why it matters | Default |
|---|---|---|
| Is this the machine it will live on, and is it always on? | Benchtop is only there when the machine is | This one |
| Which user account should it run as? | It should have no more access than it needs | A regular account, never the administrator |
| Which folder should its file apps open and save in? | It's confined to that folder | A new folder of its own |

**2. How they'll reach it**

| Ask | Why it matters | Default |
|---|---|---|
| Only at home, or from anywhere? | This decides most of the security work | Home only |
| If from anywhere: a private network (VPN), or a public web address? | A public address puts a login page in front of the whole internet | Private network |
| Do they have a domain name? | Services sitting under one shared domain stay signed in when shown inside Benchtop | Not needed for home only |
| Which devices: computer, tablet, phone, which browsers? | Which layouts to check with care | One computer and one phone |

**3. What goes in it**

| Ask | Why it matters | Default |
|---|---|---|
| Which services do they already run, and at what addresses? | Each one becomes an app | None. The built-in apps are enough to start |
| Any that must never appear in it, or need extra care? | Some things shouldn't be one click away | None |
| Which calendar: Benchtop's own, or the online one they already use? | Benchtop's own is complete, stays on this machine and needs no account. An online one also shows on their phone and can be shared, but needs setting up | Benchtop's own |
| Which of these: weather, news, alerts by email, a real browser running on the server? | All optional. Some need an account, and `docs/13-connections.md` says what each one takes | Weather and news only |
| Should it tell them when there's a new release of Benchtop? | Once a day it asks GitHub, and nothing else is sent. It never installs anything by itself (`docs/13-connections.md`) | Yes |
| Should it be able to restart their services? | It needs carefully limited permission | View only |

**4. The AI console**

| Ask | Why it matters | Default |
|---|---|---|
| An AI agent, a plain terminal, or both? | It's the heart of Benchtop, but a terminal is a fine choice | AI agent |
| Which AI, and do they have an account, or should it be a model on this machine? | You'll need to walk them through setting it up. Paid accounts cost money, and local models need memory | Whatever they already use |
| May the agent change things without asking each time? | It's acting on their real machine | It asks every time |

Explain this part properly. The console uses **their** account and **their** usage
limits. Benchtop doesn't come with an AI.

**5. Making it theirs**

| Ask | Why it matters | Default |
|---|---|---|
| Do they want a name of their own on it? | It goes beside the Benchtop credit, and on the bench in the wallpaper | None |
| Should the phone have three buttons at the bottom, for back, home and recent apps? | That's the default, and it can't clash with the phone's own swipes. Swipes instead, or a phone that looks like the computer's desktop, are extra work (`docs/06-phone.md`) | Three buttons only |
| Keep the workshop look, or change it? | Workshop is the default, and other colours are in Settings | Workshop |
| Any language or framework you must use, or avoid? | They may want to maintain it themselves | Python and plain JavaScript |
| Where should backups go? | Their notes, settings and layout live here | Ask. Don't skip this one |

**Things to raise yourself, if they apply:**

- They want a public address and have a console on the machine. Explain that
  anyone who gets past the sign-in can act as them, and what `docs/03-security.md`
  requires because of it.
- The machine is short on memory or disk for what they asked for.
- One of their services refuses to be shown inside another page. It will open in
  its own tab, and that's normal.

**Out of scope:** several people sharing one Benchtop. It's built for one user. If
they ask, say so, and suggest one Benchtop each.

## Proof

Before you build, check that you can answer all of these, and put the answers in
`BENCHTOP.md`:

1. The user has agreed to the terms.
2. You know the machine, the account it runs as, and the folder it may touch.
3. You know how it will be reached, and from which devices.
4. You have a list of apps to show: which services, which built-in apps, which
   connections.
5. You know what's behind the console, whose account it uses, and whether it asks
   before acting.
6. You know where backups go.
7. The user has seen a short plan and said yes.
