# 03. Security

*Part of Benchtop 1.24 Ash, by Boyo Labs. The terms in `PROMPT.md` apply.*

## Intent

Benchtop puts someone's files, services and possibly a terminal behind one page.
Whoever gets in can act as them on their own machine. Done means that only the user
gets in, that one mistake somewhere else doesn't open the door, and that the user
understands what they've set up.

These are requirements. If the user wants one of them left out, explain what it
protects against, and record their decision in `BENCHTOP.md`.

## Shape

### Who can reach it

The server listens on `127.0.0.1` only, and something else brings the user to it.
Recommend them in this order:

1. **On the machine itself, or the home network only.** To reach it from other devices
   at home, put a small web server with `https` in front of it. Don't open the
   Benchtop server itself to the network.
2. **A private network (VPN).** Reachable from anywhere, but only by the user's own
   devices. This is the best answer for most people who want it away from home.
3. **A public address, through a tunnel or a reverse proxy.** The most convenient and
   the most exposed: the whole internet can load the sign-in page.

Never forward a port from the router straight to Benchtop or the console.

**`https` at home.** Browsers want a certificate, and nobody issues one for a private address.
Choose one with the user:

| Way | Good | Bad |
|---|---|---|
| A domain name they own, with a certificate obtained through a DNS record | Every device trusts it. Nothing has to be reachable from outside | Needs a domain, and an access key for its DNS |
| A private network that hands out certificates for its own names | Little to set up | Each device has to be on that network |
| A certificate authority of their own. Some web servers can make one | No domain, no other company | Its certificate has to be installed on every device, and its key kept safe |

Never have the user click past a certificate warning every day. It teaches them to ignore the
one that matters. Plain `http` on the home network works, but anyone on that network can read the
password as it goes by, and the microphone, the clipboard and the full screen keys don't work. If
the user chooses it anyway, record that in `BENCHTOP.md`. Boyo Labs runs Benchtop at a public
address and hasn't tried it on a home or private network, so test this part with extra care.

**With a public address, also require:**

- `https` only;
- a second gate in front of Benchtop where the user's provider offers one, such as an
  access rule tied to their own account. At the least, limit it to the countries they
  use it from;
- two different secrets, for sign-in and for the lock (`docs/07-lock.md`);
- the console set to ask before it acts.

Say this to the user plainly: "Anyone who gets past these screens can do on this
machine whatever this account can do."

### What it runs as

- A regular user account, never the administrator. Best is an account that owns only
  what Benchtop needs.
- If a feature needs more, such as restarting a service, allow that one exact command
  and nothing broader. Never give the web server general administrator rights.
- The page never sends a command to run. It sends the name of something on a list, and
  the server looks up what that means.

### The gate

**Closed by default.** One check runs before every request and refuses it unless the
user is signed in. The exceptions are a short list written out in one place: the
sign-in page and its own files, icons, fonts, and the web app manifest (browsers fetch
that without cookies). A page added next year is private without anyone remembering to
protect it.

- Refuse any path containing `..`, an encoded `..`, or a backslash **before** comparing
  it to the public list. Otherwise `/static/fonts/../page.js` passes as a font.
- Not signed in: data requests get a 401, pages go to the sign-in page. Never take a
  "return to" address from the request, so there's nothing for anyone to tamper with.
- Signed in but locked: `docs/07-lock.md`.

### Signing in

- Slow every wrong try by about a second.
- After 5 wrong tries from one address, shut that address out for a minute, doubling
  each time up to an hour. A delay alone doesn't stop someone trying many at once.
- Also count wrong tries from everywhere together, and pause all tries for a while if
  there are too many. An attacker can use many addresses.
- **Get the address right.** Behind a proxy or tunnel every request appears to come
  from the machine itself, so read the visitor's address from the header the proxy
  sets. Trust that header only because the server can't be reached any other way.
  Anyone who could reach it directly could write whatever they liked there.
- Compare secrets in constant time. Never log what was typed.
- **The code alone never opens a new device.** It can unlock one that has already had the password, under the
  rules in `docs/07-lock.md`. Those rules are part of the protection, so don't leave any of them out.

**The cookie:** signed, `HttpOnly`, `SameSite=Lax`, 30 days, with a name of its own,
and `Secure` when on `https`. A `Secure` cookie isn't kept over plain `http`, which
looks like a sign-in that works and then forgets.

### Secrets

- Create the session key at random on first run.
- Store the sign-in code and the lock password only as salted, slow hashes (scrypt or
  better).
- Keep them in the private folder, in files only that account can read, made that way
  from the start.
- **Never in the code.** Not as a default, not in a comment, not in a test. Code gets
  copied, backed up, shared and pasted to an AI.
- **No default password.** The user sets theirs in a terminal during setup, where it
  isn't shown on screen and doesn't pass through the chat.

### Requests that change something

- Refuse any that name a different origin than Benchtop's own. `SameSite` cookies don't
  cover this: the user's other services count as the same site, so a hole in one of
  them could send requests here with the user's cookie attached. Compare the port as
  well as the name.
- Only `POST`, `PUT` and `DELETE` change things. A link never does.
- Limit how big a request may be: small by default, and larger only for the file
  uploads that need it.

### Headers on every answer

- A content security policy: scripts from Benchtop's own origin only, with none written
  into the page; no plugins; no changed base address; forms only to itself. Frames may
  show the user's services.
- **Nobody may frame Benchtop itself.** The built-in apps are the exception, and only
  Benchtop may frame them.
- `X-Content-Type-Options: nosniff`, and `Referrer-Policy: same-origin`.

### The user's files

- Everything stays inside the one folder they chose. Work out the real path first, with
  links followed, and only then check that it's inside. Refuse hidden files.
- **Files are served from Benchtop's own address, so a file must never be able to run as
  part of Benchtop.** Send only known picture, sound and video types straight to the
  browser, from a fixed list. Never HTML, SVG or scripts. Add a policy to those answers
  that blocks everything else, with `sandbox`. Text goes as data and is shown as text.
- Put names, notes, feed titles and anything else from outside into the page as text,
  never as HTML.
- For uploads, check that the contents match the type. Never replace an existing file.
- Save text only if the file hasn't changed since it was opened. If it has, ask.

### Fetching things from the internet

News, weather and similar are fetched by the server. Only from addresses the feature
needs, with a time limit, a size limit and a cache. Never fetch an address just because
the page sent it: that lets a visitor use the server to look around the user's home
network.

### The console

It can do anything its account can, so treat it as the most sensitive part:

- its own sign-in, even inside Benchtop. The lock screen covers the console's window but
  doesn't sign it out, so its own address needs a door too;
- the same rules for wrong tries, origins and cookies;
- only Benchtop may frame it;
- asks before each action unless the user has turned that off.

### Not giving the address away

If the user also has public sites, make sure nothing on them names Benchtop's address.
The usual leak is a helper script that public pages load from Benchtop: anyone who views
the page's source sees where it lives. Add a helper only when the page is being loaded
in a frame on the user's own domain (the browser says so in the `Sec-Fetch-Dest` and
`Sec-Fetch-Site` headers).

A hidden address isn't protection, only less attention. Everything above still applies.

### The way back in

Before finishing, confirm that the user has another way into the machine that doesn't
depend on Benchtop: a keyboard and screen, or their existing remote access. Don't change
or remove that access while building.

**Out of scope:** securing the user's other services. If you notice one that's wide
open, tell them, and leave it alone unless they ask.

## Proof

Try these as an outsider would, with no cookie, unless it says otherwise.

1. Ask for every address the server has, taken from its own list of routes. Only the
   public list answers. Everything else is a 401 or the sign-in page.
2. Try `/static/fonts/../page.js` and its encoded forms, with a client that doesn't tidy
   the address first. Refused.
3. From another device on the network, connect straight to the server's port. It doesn't
   answer.
4. Enter 6 wrong codes. The sixth is refused without being checked, and says how long to
   wait. Then the right code is refused too, until the wait is over.
5. Signed in, send a change with another site's `Origin`. Refused. Then the same address
   with a different port. Refused.
6. Load Benchtop in a frame on another page. The browser blocks it.
7. Ask for a file outside the folder, three ways: `../`, an absolute path, and a link
   inside the folder that points out of it. All refused.
8. Put an HTML file and an SVG with a script in the folder. Neither can be opened as a
   page from Benchtop's address.
9. Name a note `<img src=x onerror=alert(1)>`. It shows as those characters everywhere it
   appears: list, search, notifications.
10. Search the code, the page, the logs and the backups for the sign-in code, the
    password and the session key. None of them are there in readable form.
11. Check the account it runs as, and the permissions on the private folder.
12. If any public site exists, view its source and look for Benchtop's address.
