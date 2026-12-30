# 08. The user's own services

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Everything the user already runs, in one place, without changing how any of it works. Done means each service
opens as a window that feels like part of the desktop, a new one turns up by itself, and every one of them still
works at its own address if Benchtop is stopped.

**Someone with no services skips most of this chapter.** The built-in apps are enough for a complete Benchtop.
Build the part that finds services anyway, so that the first one they add shows up.

## Shape

### Finding them

Look for a place on the machine where the services are already written down, and read that (principle 9). A list
kept by hand goes out of date the first time the user adds something.

| If they use | Read |
|---|---|
| A reverse proxy or a tunnel | Its configuration: each public name and the port behind it |
| Containers | The running containers and the ports they publish |
| Neither | A small file, `services.json`, that you fill in with the user |

- **Use one source.** Two that overlap give two of everything. Choose the one with the addresses the user really
  types.
- Only the first has been tried by Boyo Labs. The others follow the same idea, but test them with extra care.
- **One app for each port.** If several names lead to the same port, they're one service. Use the name that
  shares Benchtop's domain, because that one stays signed in inside a frame. Keep the other names, so that links
  using them are recognised.
- Read the source each time the app list is asked for. It's a small file, and a new service then shows up within
  30 seconds.
- If a file can't be read, skip it and carry on with the rest. If the whole answer comes back empty, the page
  keeps the list it had.
- Reading a container system's list often needs rights that amount to being the administrator of the machine.
  Don't give those to Benchtop. Have a small job of the user's write the list to a file that Benchtop can read.

**Leave out** Benchtop itself, anything without a web page, and whatever the user said must never appear. Keep
that last list in `services.json` as well.

### What each app needs

| Field | Where it comes from |
|---|---|
| Id | The service's address. It never changes, even if the name does |
| Short label | The first part of the address: `files` for `files.example.com` |
| Name, description, category, icon | `services.json`, if the user wants better ones. All optional |
| Address | From the source |
| Can it be framed | Tested. See below |
| Is it up | Tested. See below |

A service with nothing written about it still works. It has its label, its first two letters as an icon, and a
place under "Other".

### Is it up?

Try to connect to its port, with a limit of half a second, and test all of them at once. That's enough. Don't
load its page every 30 seconds: some services do real work for each visit, and their logs fill up.

The check after a restart is stricter. `docs/10-apps.md` describes it.

### Can it be shown in a window?

Some services refuse to be put in a frame, to protect the user from a trick where a hostile page hides them
under its own buttons. Ask the service. Don't guess, and don't keep a list.

Request its front page from the machine itself, using its real name, and follow its own redirects up to four
times. A sign-in page often has stricter rules than the page after it. Then read the headers the way a browser
does:

1. If any `Content-Security-Policy` has `frame-ancestors`, that decides. Benchtop's address has to be allowed by
   every one of them. `X-Frame-Options` is then ignored.
2. Otherwise `X-Frame-Options` decides. `DENY` and `SAMEORIGIN` both mean no. Another subdomain or another port
   isn't the same origin.
3. With neither, it can be framed.

- Keep the answer for 5 minutes.
- **"Couldn't reach it" isn't "it refused".** Keep the last answer, or assume yes if there isn't one.

**When it refuses,** it opens in a new tab. That's a normal result and not a fault. If the user wants it in a
window, and the service has a setting for it, allow **Benchtop's exact address** in `frame-ancestors` and
nothing wider. Tell them what the protection was for. Never strip it from a password manager or anything that
handles money.

### Staying signed in

Each service keeps its own sign-in. The user signs in once on each device, inside its window.

It works only if the browser counts Benchtop and the service as the same site:

| Benchtop | Service | Stays signed in |
|---|---|---|
| `desk.example.com` | `files.example.com` | Yes |
| `192.0.2.10:5100` | `192.0.2.10:8080` | Yes. Same address, different port |
| `localhost:5100` | `192.0.2.10:8080` | No. Use one of the two everywhere |
| `desk.example.com` | `files.other.net` | No. Usually blocked |
| `https://…` | `http://…` | It won't load at all |

If a service sends people to another company's page to sign in, that page almost always refuses to be framed.
The user signs in once in a new tab, and then reloads the window.

### Changes show when it's reopened

Principle 2 covers the page, since Benchtop asks for a new copy each time. A service's own scripts and styles
can still come from the browser's cache, or from a proxy's. If the user makes changes to a service and doesn't
see them, put a version on the end of those addresses, in the service.

### A smaller page for the phone

If a service has a simpler page that suits a phone, let the app have a second address for the phone layout. A
switch in Settings, under Phone, turns it off. Don't build such a page unless the user asks.

### A small helper, only when it's worth it

Benchtop can't see inside a service's page. A few things need the page to cooperate:

| Feature | Without the helper |
|---|---|
| The idle lock knows that the user is busy in there | Benchtop may lock while they work. They can choose a longer time |
| Links to other services open as windows | They open in a new tab |
| The page stops heavy work while it's hidden | It carries on |
| With the phone's Gestures choice, a tap at the very edge of the screen reaches the page | The strip for the back swipe takes it, 14px at each side |

It's one script tag, added only to services that belong to the user and that they can change. **Most people need
it on one or two at most,** and the console is the first. Never edit someone else's software for this. An update
would undo it.

**The messages.** Every message is an object with one `benchtop` field that says what it is. The built-in apps
and the console use the same ones.

| Message | From | Accepted from |
|---|---|---|
| `{benchtop: 'activity'}` | App | Any window's frame. It means only "the user is active" |
| `{benchtop: 'links?'}` | App | Any window's frame, and the console |
| `{benchtop: 'links', hosts: […]}` | Benchtop | The page around the app |
| `{benchtop: 'link', url: '…'}` | App | Any window's frame, and the console. Only for an address that's on the list |
| `{benchtop: 'visible', on: true}` | Benchtop | The page around the app |
| `{benchtop: 'tap', x: 5, y: 310}` | Benchtop | The page around the app. The page clicks whatever is at that point |
| `{benchtop: 'open', path: '…'}` | Benchtop | Built-in apps only |
| `{benchtop: 'ask', id: '…', text: '…'}` | Benchtop | The console only. It types the text into a new session and **never sends it** (`docs/09-ai-console.md`) |
| `{benchtop: 'asked', id: '…'}` | The console | The console's own frame only |
| `{benchtop: 'lock'}`, and Settings' few actions | App | Built-in apps only |

**Rules for both sides:**

- **Benchtop checks two things:** that the message came from a frame it opened, and that its origin is that
  app's own address.
- **The page checks two things:** that it came from the page around it, and that its origin is Benchtop's exact
  address.
- **Always name the address a message is for.** Never send to `*`.
- A page shouldn't try to work out whether it's inside Benchtop. Browsers differ in what they tell it. It asks,
  with `links?`, addressed to Benchtop. If nobody answers, it isn't, and it behaves as it always has.
- An address from a `link` message is opened only if it leads to a service in the app list, over the same kind
  of connection. Anything else is ignored.

**Links as windows:** on a plain click on a link to a host on the list, the page cancels the click and sends the
address up. Benchtop opens it in that service's window. If the window is already open, it goes to the new
address, which is what the user asked for. Everything that isn't on the list, and any click with Ctrl, Shift,
Alt or the middle button, stays the browser's business. If the setting is switched off, Benchtop sends an empty
list.

**On a public site, add the tag only when the page is being loaded in a frame on the user's own domain**
(`docs/03-security.md`). Otherwise the page's source tells everyone where Benchtop is.

If a proxy or browser may cache the helper for hours, make the script in the tag a tiny one that never changes,
and have it load the real one with a version on its address.

### Services on another machine

One on another machine at home can be added to `services.json` with its address and port, and is tested and
framed the same way. Benchtop can't restart it. Boyo Labs hasn't tried this, so tell the user that it's new ground, and test it.

### Adding and removing one

Write this in `BENCHTOP.md` for the user, with the real file names:

1. Set the service up as usual. It appears in the drawer, under "Other".
2. Give it a name, a category and an icon in `services.json`, if they like.
3. If Benchtop should be able to restart it, add it to that list too (`docs/14-operations.md`).

When a service is gone from the source, it's gone from the drawer. A page with its window open leaves the window
alone until the user closes it.

**Out of scope:** passing services through Benchtop, one sign-in for everything, installing services, and
showing other companies' websites in windows. Nearly all of those refuse.

## Proof

Use small test pages for the ones that need particular behaviour.

1. Compare the drawer with what really runs on the machine. Nothing is missing, nothing is there twice, and
   Benchtop isn't in its own list.
2. Add a test service at the source. It shows up within a minute, without a restart. Remove it. It's gone.
3. With no services at all, the drawer has only the built-in apps, with no error and no empty category.
4. Damage one of the files being read. The other services still show, and the log says which file.
5. Test five pages with these headers: none, `X-Frame-Options: SAMEORIGIN`, `DENY`, `frame-ancestors` with
   Benchtop's address, and `frame-ancestors 'none'`. Then one that has both kinds and disagrees with itself.
   Benchtop's answer matches what the browser does, every time.
6. Test one whose front page allows framing and whose sign-in page doesn't. It opens in a tab.
7. Stop a service that can be framed. It's still marked as one that can be framed, and as down.
8. Sign in to each service inside its window, reload Benchtop, and open it again. Still signed in. List for the
   user any that aren't.
9. Time the app list with every service up, and with half of them down. Both take under two seconds.
10. In a service with the helper, work for longer than the lock time without touching the desktop. It doesn't
    lock.
11. Open a page of your own that frames that service, from another address, and log every message. It learns
    nothing, not even Benchtop's address.
12. From a service's window, send a `lock` message, a `link` to a site that isn't on the list, and a `link` to
    `javascript:alert(1)`. All three are ignored.
13. View the source of every public site the user has, as a stranger. Benchtop's address isn't in it.
14. Stop Benchtop and use every service directly. Nothing has changed for them.
