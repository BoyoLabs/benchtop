# 14. Running it

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Benchtop is where the user does their work, so it has to be there every day and stay easy to change for years.
Done means that it starts with the machine, that a change can be made from inside it without breaking the page
that's open, and that a dead disk costs an evening and not everything.

## Shape

### Starting

Use the machine's own way of running programs: `systemd` on most Linux systems, `launchd` on a Mac, the Task
Scheduler on Windows. The original runs on Linux. If the user's machine doesn't, tell them that this chapter is
less tried there.

- Benchtop and the console are **two separate services.** Neither starts, stops or restarts the other.
- Both start with the machine, before anyone signs in to it. With `systemd` user services, that takes
  `loginctl enable-linger`.
- If one falls over, it starts again after a few seconds. If it keeps falling over, it stops trying and says why
  in its log.
- Only one copy can run. A second one finds the port taken, says so, and ends.
- **Write out the full path of every program,** or set `PATH` at the top of the script. Things started by the
  system get a much shorter `PATH` than a terminal does. This is the most common reason that something works by
  hand and not after a restart.
- Run them as the account that was chosen in the interview. If an administrator edits or creates a file in
  Benchtop's folder, give it back to that account. Otherwise the next save fails.

**The log:** one file for each service, with the time, and what went wrong. Limit its size. Never write codes,
passwords, keys, cookies, or what the user typed.

### Changing Benchtop

The user will change it often, usually from the console inside it. Write these steps in `BENCHTOP.md` and in the
file that their AI reads.

1. **Keep the last working version.** A local `git` repository is the simplest, with `private/` and `data/` left
   out of it. Commit before starting.
2. Make the change, with comments that say why (principle 13).
3. Add it to the user's part of the what's-new list in `release.py`.
4. **Run `check.sh`.** If it fails, don't restart. The running Benchtop still has the old code, and works.
5. Restart, if it needs it. Page, style and script files are read each time, so a change to those needs no
   restart. A change to the server does.
6. **Check that it's back:** it answers on the machine, it answers at the address the user types, and it still
   refuses someone who isn't signed in.
7. Tell the user what to do to see it. For an app, close its window and open it again. For Benchtop itself,
   reload when it suits them.

If it doesn't come back within a minute, put the last working version back first, and look for the reason
afterwards.

**The page that's open keeps running the old code,** perhaps for days (principle 3). So:

- Server calls may gain fields. They don't lose any, and none changes its meaning.
- Settings and saved data may gain names. A renamed one is a lost one. If something must move, read both the old
  and the new.
- An app that an old page doesn't know is left alone by it.

### `check.sh`

One command that says "all good" or exactly what's wrong, in under a minute. Build it early and add to it with
every feature.

- **It never touches the real thing.** It starts a second copy on another port, with its own made-up state,
  files, password and session list in a temporary folder, and removes them at the end. Every path in the server
  can be set from outside for this reason.
- Anything that would act on the machine or reach the internet gets a stand-in: a fake restart list, a fake
  calendar, a fake mail server.
- It checks at least:
  - every file parses, and the version list is in order;
  - without a sign-in, every address refuses, apart from the short public list;
  - signed in and locked, everything but the lock's own list answers 423;
  - each server call works once and refuses bad input once;
  - files outside the folder can't be reached;
  - every script, style, icon and font that a page mentions exists.
- When something breaks that it didn't catch, add a check for it.

### Restarting the user's services

Off by default. The user chose in the interview, and can change it service by service.

- **A list on the server,** `restart.json`, in the private folder: for each service its name, the exact command
  as separate words, how to check that it's back, and which log to show. The page sends a name. Run the command
  directly, without a shell, so that nothing in it can be taken as a second command.
- Only one restart of a service at a time. Give it a time limit.
- **If it needs no extra rights, use that.** With `systemd` user services, Benchtop's account can restart its
  own.
- **If it does need extra rights, allow that one command and nothing else.** Two traps:
  - A script that runs as the administrator, but that Benchtop's account can edit, gives that account
    everything. The script **and the folders above it** must belong to the administrator.
  - Being allowed to use Docker amounts to being the administrator. Don't add Benchtop's account to its group.
    Allow a small script that restarts one container by name.
- Say what you're about to allow, in plain words, and let the user do that step themselves.
- Restarting Benchtop itself: start it so that it survives the end of the process that asked. The page waits and
  checks, as `docs/10-apps.md` says.

**Restarting the console from inside the console** ends the agent's own turn. Tell the agent, in the file it
reads: finish everything else first, say "I'm restarting the console now", start the restart so that it doesn't
depend on the console, and expect to be cut off. Some systems wait for every program that a service started, and
the agent is one of them. Test it: the restart has to finish within a minute, and the next message has to carry
on the same conversation.

### Versions

`release.py` has two lists:

1. **Benchtop's,** copied from `VERSION.md`: the version that this build came from. Only an update from the
   Benchtop repository changes it.
2. **The user's own,** for their changes, with a number of its own, a date, a short title and a few plain notes.
   Say what they can do now, not how it was built.

**Updating to a newer Benchtop** is a job for the user's AI, since every build is different:

1. Read `BENCHTOP.md` for the version this came from and what was changed on purpose, and the new `VERSION.md`
   for what's new.
2. Make a list of what's new and of anything that conflicts with the user's own changes. Ask about those.
3. Back up. Make the changes in the order of the steps above, one feature at a time.
4. Change the version in `release.py`, `BENCHTOP.md` and the note for AI sessions.

Nothing updates by itself. If the user wants it, Benchtop looks for a new release once a day and says so in the bell
(`docs/13-connections.md`). Step 4 is what makes that notification go away, so don't skip it.

### Backups

Agree on where, and do the first one with the user watching. "Later" is how people lose things.

| Save | Leave out |
|---|---|
| Benchtop's code, `BENCHTOP.md`, `LICENSE.md` | Thumbnails and other caches |
| `data/`: the desktop, settings, calendar, feeds, notifications | `sessions.json`. Everyone signs in again |
| The user's folder: notes, recordings, files | Programs that can be installed again |
| `private/`, **only if the backup is encrypted** | A real browser's profile |
| How things are started, and the restart list | The AI account's sign-in |

- **Once a day,** by itself, to somewhere that isn't this machine's own disk. Another copy away from home
  protects against fire and theft.
- Encrypt anything that leaves the machine, and give the user the key to keep somewhere else. A key that's only
  on the dead machine is no use.
- Copy the files while Benchtop is running. They're replaced in one step, so each is always whole.
- Keep a week of daily copies and a few monthly ones. Remove older ones, but only files that the backup made
  itself.
- **When the destination isn't there, that's a failure.** A drive that's unplugged must not look like a success.
  Send a `system` notification when a backup fails.
- **When Benchtop gets a new file to keep, add it to the backup in the same change.**
- **Restore one before calling this done:** into an empty folder, on another port. A backup that has never been
  restored is a guess.

If the user doesn't want `private/` in the backup, tell them what that means: after a restore they set a new
code and a new lock password, and connect things again.

### When something goes wrong

Put this table in `BENCHTOP.md`, with the exact commands for this machine. The user should also have it
somewhere that isn't inside Benchtop.

| Problem | What to do |
|---|---|
| Benchtop doesn't open | Its status, its last log lines, a restart. The console still opens at its own address |
| A change broke it | Put the last working version back, and restart |
| Forgot the lock password | The recovery command (`docs/07-lock.md`) |
| Forgot the sign-in code, or shut out by wrong tries | The command that sets a new one and clears the count |
| The desktop is a mess, or its file is damaged | Move `state.json` away and restart. It opens fresh, and files aren't touched |
| The address doesn't work, but it does on the machine | The proxy, tunnel or private network, not Benchtop |
| The machine died | Restore the backup onto another one, step by step |
| Someone may have got in | Stop Benchtop and the console, change both secrets, delete `sessions.json`, cancel the outside keys, and look at the logs |

### Removing it

The user owns this. Write down how to take it all away: stop and remove the two services, the restart
permissions, any firewall rules and accounts made for it, and the web address. Their own folder and services
stay as they were.

**Out of scope:** updating or restarting the whole machine, watching it from outside, running on more than one
machine, and updates that install themselves.

## Proof

1. Restart the machine, with the user's agreement. Without anyone signing in to it, Benchtop and the console
   answer within two minutes.
2. End each process from outside. Each comes back by itself, and the other doesn't notice.
3. Start a second copy by hand. It refuses and explains, and the first is fine.
4. Break a script on purpose and run `check.sh`. It fails and names the file. Benchtop is still running.
5. Run `check.sh` and compare the real state, notes, sessions and logs before and after. Nothing changed. It
   took less than a minute.
6. Make a small change from the console while a second page has unsaved text in the editor. The change is live,
   the text is still there, and the conversation goes on.
7. Put a mistake in the server that stops it from starting. Go back to the last working version with the written
   steps alone. It takes less than five minutes.
8. Restart the console from inside it. It's back within a minute, and the next message remembers what was said
   before.
9. Look at every permission that was added. Each allows one exact command, and Benchtop's account can't change
   what that command runs.
10. Run the backup from its schedule, not by hand. Restore it into an empty folder on another port. The notes,
    icons, settings and calendar are there.
11. Take away the backup's destination and run it. It says that it failed, in the bell.
12. Open the backup as a stranger who has found it. Without the key, nothing in it can be read.
13. Do every step in the table of problems once, apart from the last two, by typing exactly what `BENCHTOP.md`
    says.
14. Search all logs for the code, the password, keys and cookies. None are there.
