# Changelog

## 3.2.5 — 2026-12-13

- **An update of a copy installed by another user installs itself**: after the package is checked as before
  (checksum and the author's signature), Forja asks for an administrator's password and the system installs it from
  a copy that only root can write, after checking that copy again; then Forja quits and the new one opens. Before,
  the checked package was opened in Installer, to be installed by hand. If the password is cancelled or the install
  fails, the usual error message says so.
- **VoiceOver reads the status line by itself**: each new message there, such as a password copied or the clipboard
  wiped, is spoken without going to look for it, as the Windows version does. The countdown to the wipe is not read
  out every second.

## 3.2.4 — 2026-12-05

- **Updates check the author's signature**, as the Windows versions do since 30-nov-2026: the package's own
  `Forja-<version>.pkg.sig` over its bytes, or, in a release made before it existed, `release.sig` over its
  `SHA256SUMS.txt`; a release with neither is not installed. Before, the package was checked only against its
  checksum list and the app inside it against this app's code signature, and when this user cannot replace the app
  the package went to Installer with the checksum alone.
- The manual's pictures were taken again with this version (they showed 3.0.0).

## 3.2.3 — 2026-12-05

Spanish texts, as in Forja 3.2.2 for Windows. Passwords are made exactly as in 3.2.2.

- **Changed:** Spanish: «la lista de la EFF» in the window, in About and in the README, and 100 000 written with a
  space in the README.

## 3.2.2 — 2026-11-28

- **VoiceOver**: the list of passwords, the save and copy buttons, the length slider, the number boxes and the count
  stepper have names, as Narrator reads them on Windows. Before, none had one.

## 3.2.1 — 2026-11-27

- *Check for Updates* asked again while a check or an update is under way says so, instead of doing nothing (the
  update code shared by the Mac apps, as Haul and Citadel for Windows do).

## 3.2.0 — 2026-11-27

What Forja for Windows brought in 3.2.0, where it applies on the Mac; the two versions share one number again.

- **Changed:** the guessing time under the strength bar now says "seconds" below a minute, adds "thousands of years"
  between centuries and millions, and above "millions of years" goes on to "billions" and "trillions of years" before
  "far longer than the age of the universe", in the three languages. The self-test checks every step.
- **Fixed:** switching "Clear clipboard after" on, or picking a time in its list, now starts the countdown for the
  password already copied, and switching it off stops a countdown in progress, so the copy stays. Before, a copy kept
  whatever the switch said when it was made. A copy that another program replaced is still left alone.

## 3.1.3 — 2026-11-27

- The Spanish texts of the window, the Help and the README address the reader as "tú", in neutral Spanish, as Forja
  for Windows does since 3.2.0: "Elige el tipo arriba", "Ajusta las opciones", "escribir" instead of "tipear" and
  "aquí" instead of "acá". The texts that Forja for Windows has too are now word for word the same.

## 3.1.2 — 2026-11-27

What Forja for Windows brought in 3.0.1 to 3.1.2, where it applies on the Mac; the two versions share one number again.

- **Generate no longer freezes with very tight rules** (only digits, no repeats and a length of 128 took seconds and
  then failed). With "no repeats" each character is drawn among all but the one before it, which keeps every valid
  password exactly as likely; rules that leave so few passwords that drawing one would take too long are refused at
  once, with a message that says so. When no draw follows the rules, the status line says that instead of blaming
  the random number generator. The engine is the one of the Windows version, with macOS's own random numbers.
- **The first start asks before checking for updates**: a new install asks once whether Forja may ask GitHub for a
  new version every day; until the answer, it asks nothing. Installs that already had the setting keep it.
- **A new icon**: an anvil and a hammer drawn as a flat picture, cream with a black outline on the chosen colour,
  with three sparks; it replaces the engraving of an 18th-century trade card and still follows the colour chosen in
  the settings. The drawing is in `assets/icon.svg`.
- The release carries `release.sig`, the author's signature of its `SHA256SUMS.txt`, like the Windows apps. Forja for
  Mac already accepts an update only when the downloaded app is signed as the installed one.

## 3.0.0 — 2026-11-20

**Wyrmhold is now Forja**, a name easier to remember: the forge, where metal takes shape under the hammer, as each
password here takes shape from pure chance. From this version the Mac and Windows versions share one number. The
icon is the anvil and hammers of the trade card of Elwell and Taylor, smiths of London (c. 1766, British Museum,
public domain). The repository is now `forja` (GitHub forwards the old address).

- The app is `/Applications/Forja.app`, with the identifier `io.github.gabriel-castiglia.forja`; the package is
  `Forja-<version>.pkg`, and installing it closes and removes Wyrmhold.
- The first time Forja starts, the settings of Wyrmhold come over.
- The texts of the update question name the app apart from its file name (shared with the other apps).

## 1.1.0 — 2026-11-20

What Wyrmhold 2.1.0 for Windows brought, on the Mac.

- Clipboard: copies are wiped after **2 minutes** by default (it was a fixed 30 seconds). A drop-down beside "Clear
  clipboard after" offers 10 s, 30 s, 1, 2, 5 and 10 minutes, and choosing a time switches clearing on; the switch
  still turns it off. The settings keep `ClearSeconds` (5 to 3600) beside `ClearClipboard`;
  `-clearafter:N[s|m]|off` sets it for one session without saving it.
- Clipboard: the copy is wiped only while the clipboard still holds exactly what Wyrmhold put there, by the
  pasteboard's change count or else a SHA-256 of its text (never the text itself). The same text put back by a
  clipboard tool is still wiped; anything else copied afterwards is left alone. Quitting (or the session ending)
  before the time is up wipes a pending copy at once; with clearing off, copies stay.
- Updates that install themselves: Help → Check for Updates, and a daily check (Help → Check for Updates Daily,
  `CheckUpdates`). One question (Update now, What's new, Later); then the package is downloaded, checked against the
  release's `SHA256SUMS.txt`, its app checked for the same identifier, version and signature, and swapped for the
  installed one as Wyrmhold quits; the new one opens.
- `--self-test` covers the new clipboard rules and the update's pure functions.
- Not brought over: the Windows window for small screens (the smallest Mac screen holds the window as it is).

## 1.0.0 — 2026-11-10

First version for macOS, made from Wyrmhold 2.0.1 for Windows.

- The same password engine in C, with the macOS cryptographic random number generator (`arc4random_buf`):
  characters, passphrases from the EFF list and PINs, uniform over every password that follows the rules, and the
  exact entropy.
- The same profiles, options, strength line and command-line switches as the Windows version (written with a
  dash), and the settings under the same names.
- A native window (AppKit and SwiftUI) in English, Japanese and Spanish, switched at run time; the first time it
  follows the language of the Mac. Menus with the macOS shortcuts (⌘1–⌘3, ⌘R, ⇧⌘C, ⌘S).
- Theme as macOS, light or dark, and the twelve colours of the Windows version, which also tint the icon in the
  Dock.
- Copies stay on this Mac (no Universal Clipboard), are marked as concealed for clipboard managers, and are wiped
  after 30 s or at quit if nothing else was copied in between.
- Installer package in English, Japanese and Spanish, for macOS 15 or later on Apple silicon.
- Checks: `--self-test`, and the independent option and uniformity checks of the Windows version adapted to the
  Mac.
