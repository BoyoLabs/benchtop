# 09. The AI console

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

**A real terminal that you can tap.** The user pulls it down over whatever they're doing, asks for
something, watches the work happen, and pushes it back up. It's how they run their machine, and how
they change Benchtop itself.

A terminal needs a keyboard with arrow keys, and a phone hasn't got one. So everything a terminal AI
tool does with keys, this does with things to tap. Done means the user can start a job at their desk,
approve the next step from the sofa, and come back to the same session on either one.

It should feel like a terminal and not like a chat app: one screen of scrolling text, no bubbles, no
avatars, no cards. But a control has to look like a control. A picker that blends in so well that
nobody sees it might as well not be there.

**Benchtop doesn't come with an AI.** The user brings their own.

## Shape

### Choose what's behind it

Settle this in the interview, and show the user the choices that fit them:

| Choice | Good for | Needs |
|---|---|---|
| **A. Their AI tool's own library** | The fullest version. Best if the tool has a library or SDK for building on | An account with that company |
| **B. An open agent protocol** | Tools without a library, or changing tools later. The Agent Client Protocol (agentclientprotocol.com) covers messages, permission, stopping and resuming, and many command-line agents speak it | A tool that supports it |
| **C. A model on their own machine** | Privacy, no bills | A strong graphics card, or patience |
| **D. A plain terminal** | No AI, or an AI tool they already like using in a terminal | Nothing more |

- **Read the tool's current documentation before writing any code.** These tools change every month,
  and what you remember is out of date.
- Whichever it is, **the tool must be able to stop and ask before it acts,** and wait for an answer from
  your page. If it can't, choose something else or use D.
- **Don't drive a terminal program by reading its screen.** Use a proper interface that sends
  structured messages. Reading a screen breaks with every update.
- The user can have an AI console and a plain terminal. The drop-down holds one, and the other is an
  ordinary app.

The original is built with A, using Claude Code and its Agent SDK, with C as an extra choice of model. D
is how it began. **B hasn't been tried by Boyo Labs.** It's here because it fits. Tell the user so if they
choose it.

### Accounts and costs

- The console uses **the user's own account** and their own limits. Say so before setting it up, and tell
  them what it costs, or where to look it up.
- **The user signs in with the AI company's own tool, in a terminal, on their machine.** Never build a
  sign-in page for the AI company. Never ask for that password, key or code in the chat, and never copy
  the tool's saved sign-in anywhere else.
- **Check the company's current terms** for using that kind of account this way. They differ, and they
  change. In December 2026, for example, Anthropic let a person run the Agent SDK on their own Claude plan,
  and asked for an API key in anything built for other people. Benchtop is for one person. Don't set it up
  so that others can use the user's account.
- Find out which account the tool will really use. A leftover API key in the environment can quietly
  override a subscription and run up a bill.

### It's a service of its own

- It runs as its own process with its own address, separate from the Benchtop server (principle 8).
  Restarting Benchtop doesn't touch it.
- It has its own sign-in and follows `docs/03-security.md` in full. The console can do whatever its
  account can do.
- It runs as a regular user, never the administrator. If that's the same account Benchtop runs as, the agent
  can read Benchtop's private folder. A second account avoids that, but then needs permission to change
  Benchtop. Explain the choice and let the user pick.
- It works on its own in a browser tab as well as inside Benchtop. If Benchtop is broken, the user needs
  it to fix Benchtop.

### The drop-down

It slides down from the top edge over everything, and back up. It isn't a window or an app in the
taskbar.

- **Open it with** the pull tab, its icon on the desktop or in the drawer, or F12 or Ctrl+\`. On a phone, with its
  name in the top bar, by holding the home button, or from the dock or the shade.
- **The pull tab** is small and dim, in the middle of the top edge: 64 x 16px, or 76 x 20px for touch. It
  disappears while the console is down. On a phone, its name in the top bar takes the place of the tab.
- **Close it with** the button on its bottom bar, or the same key. On a phone, tapping the dimmed part or
  its name in the top bar, or pressing back or home, works too.
- **Its bottom bar** has reload, open in new tab, a handle to drag for the height, and close.
- Height: 55% to begin with, from 20% to 95%, remembered. Width on a computer: 76%, centred, set in
  Settings. A phone uses the full width.
- **It's loaded once and stays loaded.** Hiding it never stops anything. It's first loaded when it's first
  opened.
- On a computer it gets the keyboard when it opens, and the window in front gets it back when it closes.
  On a phone it doesn't, because the on-screen keyboard would cover it.
- Once the console has the keyboard, F12 goes to the console's own page, and Benchtop can't see it. The
  button and the pull tab always work.

### Tabs

- One tab for each session, in the order they were made, numbered, with a **+** at the end. The first tab
  is home.
- **Tabs are kept on the server.** Every device shows the same ones, and a tab opened, renamed or closed on
  one appears so on the others within a few seconds. Never keep the list in the browser.
- **Which tab is in front** belongs to the device. Keep it in the part of the address after `#`, so links
  and the back button work.
- A tab shows when its session is working, and more strongly when it's **waiting for an answer**.
- The first message names the tab. Tapping the name of the tab that's in front renames it.
- Every tab has a close button. If the session is working, ask first, because closing stops it.
- Closing keeps the session, and **Resume** brings back the same tab. One that was never used is simply
  deleted.
- The strip scrolls sideways. Scroll it to the front tab only when that changes, not on every refresh, or
  it fights the user's finger.

### Home

Three rows that look like commands and run when tapped: a **new session** with its model picker, a
**saved role** (below), and **resume a session**. Under them, a usage readout if there is one. It doesn't
list old sessions. That's what resume is for.

### The session

Text scrolls up, with the newest at the bottom.

| Part | How it looks |
|---|---|
| What the user said | `❯` and the text, brighter than the rest |
| What the agent says | Plain text, appearing as it's written |
| Thinking, if the tool shares it | One line, "Thinking". Tap to open |
| A tool in use | `● Name(what it's working on)`, with a moving mark while it runs |
| Its result | `⎿` and one line, such as "Read 214 lines" or "Updated notes.md with 3 additions and 1 removal" |
| A command | The whole command, and the first 6 lines of what it printed |
| A change to a file | The lines removed and added, in red and green with `-` and `+`. 18 lines at most |
| End of a turn | How long it took, and how much was used, in one dim line |

- **Anything cut short says "… +40 lines",** and a tap shows the rest. It doesn't fold up again, because
  the page would jump.
- Show text as plain letters while it arrives, and format it when that piece is finished.
- Code blocks have the language and a Copy button. Links can be tapped.
- Everything from the agent, a tool or a file goes into the page as text, never as HTML.
- Pictures in a tool's results are shown as one line saying so. Kept in full, they make the saved session
  huge and slow to open.

### Asking before it acts

This is the most important part of the console.

When the agent wants to do something that needs permission, everything stops and the session shows:

```
  Bash command
  $ systemctl --user restart photos

  Do you want to proceed?
  ❯ 1. Yes
    2. Yes, and don't ask again this session
    3. No
```

- **Show exactly what will happen:** the whole command, or the exact lines that will change. Never a
  summary written by the agent.
- Every choice is a row that's easy to tap. The second one turns on auto-accept for this session, then says yes.
- Answering on one device settles it on all of them.
- If nobody answers in 10 minutes, the answer is no, and the agent is told so.
- Stopping the turn or closing the tab also answers no to anything waiting.
- **The page asks, but the server holds the action.** It goes ahead only when the server gets the answer,
  so a closed page or a lost connection can't let anything through.
- A question that was answered stays in the text with its answer.
- Check what the tool approves on its own. Many have a list of harmless actions, or rules left in a
  settings file, that never reach your question.

**When the agent asks the user a question** with choices, show it the same way, with the choices as rows. One
question with one answer is sent as soon as it's tapped. Several need a Submit button. There's also a Skip.

**Auto-accept** lets the agent act without asking. It's a switch at the bottom of the session, for that
session only.

- **It's off in every new session.** Turning it on is the user's choice. Explain once what it means: the
  agent can then change or delete anything its account can.
- It must be plain to see when it's on.
- Read it again for each action, not once a turn. That way it works in the middle of a job, in both
  directions.
- **It never answers a question meant for the user.** If you simply approve that one, the agent gets its
  own question back as the answer and carries on as if they'd chosen.

### The prompt line

- `❯`, a text box that grows with the text, **+file**, and send. While a turn is running there's also a stop
  button, marked `^C`.
- Enter sends, and Shift+Enter starts a new line.
- **The user can always type and send,** even while the agent is working. The message waits its turn, and is
  shown right away.
- **Stop** ends the turn and drops any messages that were waiting. Otherwise something typed twenty minutes
  ago goes off later by surprise. It keeps the session and anything running in the background.

**The line at the bottom:** auto-accept, model, effort if the tool has that setting, +file, and `[ / ]`.

### Commands

Typing `/`, or tapping `[ / ]`, opens a list to tap. A command with fixed choices, like `/model`, shows those
next.

| Command | Does |
|---|---|
| `/help` | Lists them |
| `/model`, `/effort` | Shows or changes it, from the next message |
| `/auto on` or `off` | Auto-accept |
| `/new`, `/close`, `/resume`, `/rename`, `/home` | Tabs |
| `/attach` | Add a file |
| `/export` | Save the session as a text file in the user's folder |
| `/stop` | Stop the turn |

- The console handles these itself, and they never reach the agent.
- Under them, list the AI tool's own commands, if it can tell you what they are. Tapping one puts it in the
  box, since many need something typed after them.
- A tool's command that opens a menu in a terminal can't work here. That's why resume and model have their
  own.
- Keep the phone's keyboard as it was when a row is tapped. If it closes, the page moves and the tap lands
  on the wrong row.

### Models

- **Ask the tool which models it has.** Don't write a list into the code, because it will be wrong within
  months. Ask again when the tool is updated, and every few hours. Keep the last good answer for when it
  can't be reached.
- The user picks one for a new session and can change it later. Print a line when it changes.
- If a session's model no longer exists, use the default and say so. Don't fail on every message.
- Some models lack some effort levels. Offer only the ones that work.
- Don't move a session between a company's model and one on the user's machine. Start a new one.

### Files

- **+file** takes several at once. Upload them right away, and show each with its name or picture and a way to
  remove it.
- Save them in the console's own folder and give the agent their location. It can read them from there.
- 20 MB each by default. Make the saved name safe and unique. `docs/03-security.md` covers showing them
  again.

### One long-lived agent for each session

**Start the agent once for each session and keep it running between messages.** It's tempting to start a new
one for every message, since most tools can pick up a session where it left off. The original did that, and
it caused:

- background jobs killed at the end of every turn;
- outside tools reconnecting with every message;
- turns that were cut off for no visible reason.

So:

- One part of the server reads the agent's messages **all the time,** not only during a turn. When a background
  job finishes, the agent may start a turn by itself. Show it like any other.
- A turn ends when the agent says so. Don't close anything then.
- Change the model in place if the tool allows it. A change that needs a restart waits for the turn to end,
  then picks up the same session.
- Close an agent after 6 hours without use, and never while a background job is running. The next message picks
  the session up again.
- Limit how many run at once, to suit the machine's memory. The original measured about 400 MB each and allows
  8. When there's no room, close the one idle the longest. If all are busy, go over the limit and stop nobody's
  work.
- If the console restarts, sessions resume from their saved id with the next message.
- One turn at a time in each session.

### Never lose a message

Connections drop. A phone freezes its pages when the screen locks, often with no error.

- **Save each event on the server first, then send it to the pages.** The saved session is the truth, and the
  page only shows it.
- Send events down one open connection (server-sent events are enough). Messages from the user are ordinary
  requests.
- **Each time the page connects, reconnects or comes back into view, compare with the saved session** and redraw
  if something is missing. Open a new connection when the page comes back into view, even if the old one claims
  to be fine.
- Letters arriving live aren't saved. The finished piece is.
- If the user switches tabs quickly, ignore answers that arrive for a tab they've left.
- A session keeps working with no page open at all.

### Is it still working?

A spinner proves nothing: it keeps turning after the connection has died. Under it, show a line with facts:

```
✻ Working… (1m 12s · ^C to interrupt)
● linked · agent running · last output 4s ago · 1 background job
```

The server sends a small message every 5 seconds with: is the agent's process really there, how long since it
last said anything, and how many background jobs it has.

| What happened | What it says |
|---|---|
| Nothing from the server for 12 seconds | "link quiet", as a warning. The spinner stops |
| Nothing for 30 seconds | "link lost", in the error colour |
| The process is gone | Says so, in the error colour |
| The agent has been silent for 3 minutes, with no tool running | A warning. The spinner keeps turning, since long thinking is normal |
| It's only just starting | "starting", for up to 15 seconds |

Check that the process is truly alive. A finished one that hasn't been cleaned up can still look as if it's
there.

### Resume

A list of past sessions with their names and dates, a box to filter it, and the id of each. Include sessions
the user started with the same tool in an ordinary terminal, if the tool can list them. Show their history too,
and mark where it ends. Dim the ones that are already open.

### Links open inside Benchtop

When the agent links to one of the user's services, it should open as a window, and the console should slide
up.

1. The console's page asks the page around it for a list of addresses, and names Benchtop's exact address when it
   asks, so that no other page can answer.
2. Benchtop replies with the addresses of the services it can show, and only to frames of its own.
3. On an ordinary click on one of those, the console sends the address up and Benchtop opens it.
4. Any other link opens a new browser tab. So do Ctrl-click and middle-click, and every link when the console is
   open on its own.

A setting turns this off.

### A request from Benchtop

One button in Benchtop hands the console something to do: **Update**, when there's a new release
(`docs/13-connections.md`). It drops the console down with the request typed into a new session. **It's never sent for
the user.** They read it and press send themselves. That matters most if they've turned auto-accept on.

- Benchtop sends `ask` with an id and the text. The console starts a session, types the text in, and answers `asked`.
- **The console may not be ready.** It may not have been opened yet, or it may be at its sign-in page. So Benchtop keeps
  the request for ten minutes and sends it again each time the console loads and says `links?`. The console takes each id
  once.
- With no answer after eight seconds, say so in a toast: sign in there, or reload the console. An older console page that
  doesn't know the message needs exactly that.
- If something is already typed in the console, keep it, and put the request under it.
- The console takes this only from the page around it, at Benchtop's exact address, and at most 2,000 characters.
- With a plain terminal, copy the request to the clipboard and say so. Don't type it into a shell.

### Changing Benchtop from inside Benchtop

This is where most changes to Benchtop will be made, so tell the agent how. Put this in the instructions it reads
at the start of every session (`BENCHTOP.md`, and the file its tool looks for):

- the terms in `LICENSE.md`, and the principles in `docs/01-principles.md`;
- how to run the checks, restart a service, and confirm it came back;
- that it's running **inside** Benchtop, on a page the user has open;
- that restarting **the console** ends its own turn. It should say so first, do it last, and start the restart in
  a way that survives its own process ending.

### Optional parts

All of these are in the original. Offer them, and leave out what the user doesn't want.

- **Saved roles.** A name, some instructions and a few files, to start a session with a purpose: "print
  helper", "study partner". Editing one changes its sessions from their next message.
- **Usage.** How much of the plan or budget is used, when it resets, and where it's heading at this pace, as a
  small graph in text characters. Only if the tool offers those numbers in a documented way. Don't read its saved
  sign-in to get them.
- **Sign-in about to run out.** If the tool can say when, warn a few days ahead, with what to do.
- **Voice.** A microphone button turns speech into text in the box, to check and send. A hands-free mode sends it,
  reads the answer aloud and listens again. Use speech models on the user's machine (Whisper to listen, Piper to
  speak) so that nothing they say leaves it. The original's run well without a graphics card. Voice needs `https`
  and is off after every reload. Tell the agent that the message was spoken, so that it asks when something
  important is unclear. Never turn on auto-accept along with it.

### If it's Claude Code

These cost the original real time. They were true in December 2026. Check each against the current documentation.

- Use the Agent SDK, with its callback for permission. The callback runs only for actions that nothing else has
  already approved.
- Ask for Claude Code's own system prompt by name. Left out, it may be blank, and the agent forgets that it has
  tools.
- Point the SDK at the Claude Code that's installed on the machine. Its built-in copy doesn't update, and neither do
  the models it knows.
- Raise the size limit for one message to about 20 MB. One large file read goes over the default and ends the turn.
- A resumed session can send an empty result before the real work begins. Don't take it for the end of the turn.
- Its questions to the user come through the same callback. Answers go back under the text of each question.
- The same task that connects the client has to disconnect it.
- A model on the user's own machine can sit behind it, if the model's server speaks the same format, as Ollama
  does.

### If it's a model on their machine

- Try it before promising anything. Without a graphics card, a short answer can take minutes. The line showing that
  it's still working matters most here.
- Give it plenty of context, 64,000 tokens or more, or it forgets the task halfway.
- Long instruction files swamp small models. Give them a short version.
- Small models make more mistakes with tools. Leave auto-accept off.

### If it's a plain terminal

- Use a well-known web terminal, such as ttyd, listening on `127.0.0.1` behind the same kind of sign-in as the
  console. Never open it to a network by itself.
- Run each tab in its own `tmux` session, so that a lost connection doesn't end the work. Switch tabs in the page. Don't
  put one `tmux` inside another, because keys get lost between them.
- On a phone, add a row of keys: Esc, Tab, arrows, Ctrl+C, page up and down, and one that brings up the keyboard. Send
  them as key presses, not as pasted text, or Esc and the arrows do nothing.
- Everything about the drop-down still applies. Asking first, models and the rest don't.
- Tell the user that a terminal never asks before it acts.

### Setting it up with the user

1. Agree on A, B, C or D, and on what it may do without asking.
2. Read the current documentation, and the terms for their kind of account.
3. Install the tool as the account the console will run as. The user signs in themselves, in a terminal.
4. Get one message through from a tiny test program, before building any page.
5. Get one permission question through, and refuse it. Check that nothing happened. **Don't build further until this
   works.**
6. Build the service, its sign-in and one session. Then tabs, then the rest.
7. Put it in the drop-down.
8. Show the user how to stop it, how to turn auto-accept on and off, and how to reach it without Benchtop.

**Out of scope:** several people sharing a console, agents that work while nobody asked them to, and a sign-in page for
an AI company.

## Proof

Use throwaway files and a session made for testing. These use a little of the user's allowance, so say so first.

1. Ask for a new file and answer No. The file doesn't exist, and the agent says it was refused. Ask again and answer
   Yes. It exists.
2. Leave a question unanswered, close every page, and wait 10 minutes. The answer is no, and nothing was done.
3. Turn on auto-accept, then have the agent ask you to choose between two things. The question still appears, and it
   uses your answer.
4. Turn auto-accept off in the middle of a job with several steps. The next step asks.
5. Start a job in the background that takes two minutes, end the turn, and send another message. The job finishes, and the
   agent's reaction shows up by itself.
6. Start a long answer and turn the network off for a minute. The line says the link is lost. Turn it on. The whole answer
   is there, once.
7. **On a phone:** start a job, lock the screen for five minutes, and unlock it. Everything that happened is there.
8. Open the same session on two devices. Both show the same text, and a permission question answered on one is settled on the
   other. Close the tab on one. It's gone on both. Resume it. It's back, with its text and name.
9. Send three messages while it's working. They're answered in order. Send two more and press stop. They never run.
10. End the agent's process from outside. Within a few seconds the line says so. Send a message. The session carries on and
    remembers what was said.
11. Restart Benchtop while the agent is working. The work goes on.
12. Restart the console. Its tabs are still there, and the next message in one remembers the conversation.
13. Have the agent print `<img src=x onerror=alert(1)>`. It shows as those characters.
14. Without signing in, call every address the console has. All refuse. Try from another site's `Origin` while signed in. Refused.
15. Check the account it runs as. It isn't the administrator, and it can't read Benchtop's private folder unless the user
    decided that it may.
16. Ask it for a link to one of the user's services, and tap it. It opens as a window. Ctrl-click it. It opens a new tab.
17. **On a phone, without the keyboard:** start a session, pick a model, answer a question, stop a turn, and close the tab.
18. Press Update with the console never opened, then at its sign-in page, then with half a sentence typed in it. Each time
    the request is there once, in a new session, and nothing has been sent. The half sentence is still there.
19. Look for the AI account's key or sign-in in the code, logs, saved sessions and backups. It isn't there.
