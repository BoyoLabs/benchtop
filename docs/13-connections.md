# 13. Connections

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Links to things outside the machine: an online calendar, news, weather, email for alerts, a real browser.
Done means that the ones the user chose work and stay working, and that someone who wants none of them has a
Benchtop with nothing missing.

## Shape

### All of it is optional

**Benchtop is complete with no connections at all.** Offer each one once, in the interview. If the user says no,
record it in `BENCHTOP.md` and don't bring it up again. Nothing in Benchtop shows an error, an empty space or a
reminder because something isn't connected.

| Connection | Needs | Without it |
|---|---|---|
| Online calendar | An account, and some setup, once | **Benchtop's own calendar, with everything in it** |
| Weather | Nothing | Hide the app |
| News | Nothing | Hide the app |
| Alerts by email | An email account that can send | Alerts are in the bell |
| New releases of Benchtop | Nothing | The user looks at GitHub themselves |
| A real browser | A machine with memory to spare, and care | Links open in a new tab |

**Rules for every one:**

- Nothing leaves the machine until the user has turned it on. Tell them what will be sent, and to whom.
- Keys and sign-ins go in the private folder and never reach the page (`docs/03-security.md`). The user enters
  them in a terminal or on the other company's own page, never in the chat.
- Ask for the least access that does the job.
- If the other side doesn't answer, say so in one line where the user is looking. The rest of Benchtop carries
  on.
- Each one can be disconnected, in Settings or with a command that's written in `BENCHTOP.md`.
- These companies change their rules and their pages. Check the current documentation, terms and prices before
  starting. What's here was true in December 2026.

### The calendar

**Ask the user which one they want.** Both are full choices, and both open from the clock with the same panel
(`docs/05-desktop.md`), the same dot, and the same reminder ten minutes ahead.

| | Benchtop's own (the default) | An online calendar |
|---|---|---|
| Where events are kept | On the user's machine | With the calendar's company |
| Account | None | Theirs |
| Works without internet | Yes | No |
| On all their Benchtop devices | Yes | Yes |
| In their phone's own calendar app, or shared with family | No | Yes |
| Setup | None | Some, once. The steps are below |

If they're unsure, use Benchtop's own. They can connect one later and lose nothing.

#### Benchtop's own

One file, `data/calendar.json`, with a list of events: id, date, time (empty means all day), title and notes.
It's saved like the other files and is in the backup. **It makes no request to anyone.**

- It's not a trial version. Don't label it "not connected", put a warning on it, or suggest an account inside
  the calendar.
- In Settings, under Taskbar and calendar, one quiet row says "Your calendar is kept on this machine", with a
  Connect button for anyone who changes their mind.
- If the user has said that they never want an online one, leave that button and its code out. Note it in
  `BENCHTOP.md`.

#### An online calendar

The original uses Google Calendar, and only that has been tried. If the user has another provider, look for a
documented way in, build it the same way, and tell them it's new ground.

**One copy.** While it's connected, the online calendar is the only one. Benchtop reads and writes it directly.
Don't keep a second copy in step with it. There's then nothing to fall out of step.

**Two ways to connect to Google:**

| | The user signs in | A robot account |
|---|---|---|
| What it is | The usual "allow this app" page | A service account with an address of its own, that the user shares a calendar with |
| Good | Sees their calendars by itself | Never expires, and has no approval screens |
| Bad | The app must be set to "in production". While it's in testing, **the sign-in stops working every 7 days** | Each calendar is shared and added by hand. New events show the robot as their creator. It can't invite people from a personal account |

Both were built for the original, and the second is the one that lasted. Recommend the robot account for one
person with a personal account. The steps:

1. In Google's cloud console, make a project, turn on the Calendar API, and create a service account and a key
   for it. The user does this, with you explaining each screen.
2. Put the key file in the private folder, readable only by Benchtop's account.
3. In Settings, show the robot's address with a Copy button. The user shares their calendar with it, with "Make
   changes to events".
4. They add the calendar by its id, which for a personal one is their email address. If it isn't shared yet, say
   exactly that.

**Reading and writing events:**

- Ask only for the days on screen. Keep answers for 30 seconds, and the list of calendars for 5 minutes.
- Ask for repeating events already spelled out into single days.
- An event over several days shows on each. The end date of an all-day event is the day **after** it ends. One
  that ends at midnight belongs to the day before.
- Show times in the calendar's own time zone.
- Editing keeps the event's length. A two-hour meeting that's moved still lasts two hours. A new event with a
  time lasts one hour.
- Notes can have formatting that Benchtop shows as plain text. Send them back only if the user changed them, or
  fixing a typo in the title flattens the notes.
- Each calendar has a colour, a switch for whether it shows, and "view only" if the user can't change it. New
  events go to one that they pick.

**Moving between the two:**

- **Connecting** moves the events from Benchtop's own calendar into the online one, once. Say how many before
  starting. Skip any that are already there, with the same day and title, so that it can be run again if it
  stops halfway. Keep the old file under another name. If it fails, everything is still in Benchtop's own
  calendar.
- **Disconnecting** goes back to Benchtop's own calendar. The events that are online stay online and aren't
  copied back. **Say that before it happens.**
- If the connection breaks, say so in the calendar, with a link to Settings. Don't switch to the other calendar
  without a word. The user would think that their events were gone.

### Fetching from the internet

For news, weather and anything like them:

- The server fetches, never the page. The page's own rule of talking only to Benchtop stays as it is.
- Only from addresses written in the code or in a file on the server. The page sends a feed's name or some
  search words, never an address. Search words are encoded and put into one fixed address.
- Give each request 10 seconds and a size limit of 3 MB. Follow redirects only to public addresses, never to one
  inside the user's network.
- Use a feed reader that ignores external references and entities in XML. A hostile feed can use them to read
  files or eat memory.
- Accept only links that begin with `https://` or `http://`, and put titles into the page as text.
- Keep answers: 15 minutes for weather, 5 for headlines.
- Send nothing about the user. Use a plain program name in the request, without their address or name.

**News sources:** pick them with the user, with two or three for each subject so that one can fail. Many big
news sites publish feeds. Test that each one answers, is recent, and is about what it says it's about. For
keyword feeds you need a source that can be searched. The original uses Google News feeds, which are for
personal use only.

### New releases of Benchtop

Benchtop can tell the user when there's a new release of this prompt. Ask in the interview. Recommend yes, because most
people never hear about it otherwise.

**Once a day,** ask `https://api.github.com/repos/BoyoLabs/benchtop/releases/latest`. It needs no account and no key.
Compare its `tag_name` with the version that this build came from, in Benchtop's own list in `release.py`
(`docs/14-operations.md`), not with the user's own number.

- **Newer:** one `update` notification, "Benchtop 1.25 is available", with "You have 1.24", the release notes, and
  an **Update** button. One for each version, however often it's checked.
- **The same or older:** nothing.
- **No answer:** nothing in the bell. Being offline isn't news. Keep the last good answer, and try again in three hours.

**Update asks the agent. It doesn't install anything.** There's nothing to install, since every build is different. The
button drops the console down with a request typed in, and the user sends it (`docs/09-ai-console.md`):

> Benchtop 1.25 is out at https://github.com/BoyoLabs/benchtop. This Benchtop is 1.24. Read VERSION.md there for
> everything new since 1.24, and compare it with what I have, including my own changes. Show me a plan first, and don't
> change anything until I say yes.

**The rules that keep it safe:**

- **It never starts the agent by itself,** not even as a choice in Settings. Otherwise, whatever is published there would
  go straight to something that can change the user's machine.
- **Only the version number goes into the request,** and only if it's plainly one: digits and one or two dots, with or
  without a `v`. Refuse anything else. The words of the request are yours. The release notes are shown to the user, as
  plain text, and are never given to the agent.
- Send a plain program name and nothing about the user, their machine or their version. GitHub sees their address, as
  any site does. Tell them that.
- The address is fixed in the code. If the user has a fork of their own, change it there.

**Details:**

- Compare versions as numbers. 1.10 is newer than 1.9.
- Keep the time of the last check on disk, so a restart doesn't ask again. GitHub allows 60 of these an hour for each
  address.
- Look every ten minutes whether a day has passed. A timer of 24 hours never ends on a machine that sleeps at night.
- Only mark a version as told once the notification has been posted.
- **In the release notes, show only what's above the first line of three dashes.** Below it is for people who are new to
  Benchtop.
- Take the notification away once the user has that version, or when a newer one replaces it. An Update button for
  something old is confusing.

### Alerts outside Benchtop

The point is that a security alert reaches the user even if someone else is sitting at their Benchtop
(`docs/11-notifications.md`).

- Send email through the user's own provider, with an **app password**: a separate password for one program, that
  can be cancelled without changing the main one. It's kept in the private folder.
- One small function does it, with a subject and a text. Security alerts always use it. Other kinds use it only
  if the user has switched that on.
- **Send it in the background.** The sign-in page mustn't wait for a mail server, or stop working when that's
  down.
- If sending fails, write it in the log and put a notification in the bell. Don't lose the alert.
- It only ever sends to the user's own address, which is set on the server. Nothing in a request can change
  that.
- Leave out anything secret. An email says what happened, when, and what to do.

### A real browser

Most big websites refuse to be shown in a frame, so a window can't open them. A real browser that runs on the
machine can, and the user sees a picture of its screen.

Be clear about what it's like: it has no sound, video is choppy, and typing lags a little. **Suggest an ordinary
new tab first.** It's worth it for a site that has to be opened from home, or for a sign-in that should stay on
one machine.

It's also the most dangerous thing in this document. A web page in that browser is running **inside the user's
home**. If they want it:

- **Give it an account of its own,** with no access to the user's files or to Benchtop's.
- **Fence it in.** Block that account from the machine itself, from every private and local address, and from
  IPv6 if you can't fence that properly. Many services at home have no password, because nobody outside could
  reach them. Check the fence regularly, and close the browser if it isn't there.
- Keep the browser's own sandbox on. If it says that it can't start with it, fix that. Don't switch it off.
- It's a service with a sign-in of its own, and only Benchtop may frame it.
- Send the picture with an existing tool, such as a VNC server with noVNC in the page. The screen listens only
  on the machine.
- Restart the browser when it's been unused for a while and has grown large. It should bring its tabs back.
- Leave its profile out of the backups. It holds live sign-ins.
- If the user doesn't have an administrator's help to set up the account and the fence, leave this out.

**Out of scope:** keeping two calendars in step, sending invitations, several calendar companies at once,
music streaming services (the Media Player plays the user's own files), and phone notifications through
someone else's service.

## Proof

Run the first five whatever the user chose. Use test accounts and test calendars where you can.

1. **With nothing connected,** cut off the machine's internet and use Benchtop. Everything works. Weather and
   News say that they can't reach their source, or aren't there. Nothing suggests connecting anything.
2. **With Benchtop's own calendar,** add, change and delete events, on two devices. Restart the server. They're
   still there. Watch the machine's traffic while you do it, with the check for new releases off. Nothing goes out.
3. The reminder comes ten minutes before an event in Benchtop's own calendar.
4. Search the page, the log and the browser's stored data for every key and password. None are there.
5. Ask the server to fetch `http://127.0.0.1`, a private address, and a feed that redirects to one. All refused.
6. Connect an online calendar that already has one of Benchtop's three events. The other two are moved, and
   nothing is there twice. The old file is kept.
7. In the online calendar: an event over three days, one that repeats, one that ends at midnight, and one with
   bold notes. All show on the right days. Change the title of the last one. The notes are still bold.
8. Cut off the internet with an online calendar connected. It says that it can't reach it, and what was typed
   isn't lost.
9. Disconnect. It says what will happen first. Benchtop's own calendar is back and works.
10. Stop the mail server, or use a wrong password for it, and set off a security alert. Signing in is as quick
    as usual, and the bell has both the alert and the failure.
11. Feed the news reader a file with an XML entity bomb, one of 100 MB, and one with a `javascript:` link. It
    refuses all three and stays up.
12. Real browser: from inside it, try the machine's own address, the router, and each of the user's services on
    its private address. None load. Remove the fence as a test. The browser closes by itself.
13. New releases: have a test copy claim to be 1.15.1. One notification comes, with Update and no Reload. Check again and
    restart: still one. Then have it claim the newest version. The notification is gone, and About says it's up to date.
14. Point that copy at a stand-in for GitHub that answers with a version of `9.9; echo hi`, a draft, a web page, 100 MB,
    and nothing at all. No notification, nothing typed into the console, and Benchtop stays up. The notes contain
    `<img src=x onerror=alert(1)>`. It shows as those characters.
15. Look at what's sent: one request a day, with no cookie, key, version or name in it. Switch it off, and none.
