# bheja frAI for Mac (friends edition)

The same learning page, in its own window, without the Capstone phase (19 phases, 193 lessons).
Everything works offline. Your progress is saved inside the app.

## Install
1. Pick the zip for your Mac: **arm64** for Apple silicon (M1 or newer), **x64** for Intel. (Apple menu → About This Mac shows which.)
2. Unzip it and drag **bheja frAI** into Applications. Needs macOS 13 or newer.
3. The app is not signed by Apple, so the first open needs one extra step:
   - Right click the app → **Open** → **Open**, or
   - if macOS only offers "Move to Trash": System Settings → Privacy & Security → scroll down → **Open Anyway**, or
   - in Terminal (most reliable on Apple silicon): `xattr -cr "/Applications/bheja frAI.app" && codesign --force --deep --sign - "/Applications/bheja frAI.app"`
   You only do this once.

No install wanted? Open https://tanmayhc7.github.io/bheja-frAI/ in Safari → File → Add to Dock (that version includes the Capstone phase).

## Build it yourself
`bash mac/build.sh` (needs node, npm, python3, zip). It injects `window.EDITION='friends'` into a copy of `index.html`; the page in the repo is unchanged.
