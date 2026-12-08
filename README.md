# Jellyfin Playlist Membership

A single-file, self-hosted web tool that shows — and lets you edit — which
playlists each track in your Jellyfin music library belongs to.

![Screenshot](screenshot.jpg)

## The problem

Jellyfin (and most other music platforms — Navidrome, Spotify, Apple Music
included) has no built-in way to answer a simple question: **"which
playlists is this song already in?"** You can add a track to a playlist
from its context menu, but there's no reverse lookup. If you manage a
library with even a handful of playlists, this becomes tedious fast —
you end up opening every playlist and scanning for the track manually.

This tool builds that reverse index for you: it pulls your whole library
and every playlist once, then shows a browsable table where each track's
playlist memberships are visible at a glance, with inline checkboxes to
add or remove membership immediately.

## Features

- **Browse, don't search** — loads your entire audio library into a
  sortable, filterable table (sort by title, artist, or album; filter box
  narrows as you type)
- **Folder filtering** — if your Jellyfin Music library watches more than
  one filesystem folder (e.g. a separate radio-show or podcast archive
  folder alongside your real music), the **Folders…** button lets you
  uncheck the ones that aren't music so their tracks don't show up here
- **Playlist membership at a glance** — each row shows the playlists that
  track already belongs to, as compact pills
- **Inline editing** — click a row to expand checkboxes for every
  playlist; toggling one adds/removes the track immediately via the
  Jellyfin API
- **Play / stop preview** — stream a track directly from Jellyfin without
  leaving the page
- **Delete with confirmation** — remove a track from your library (with an
  explicit warning that this deletes the underlying file — no undo)
- **Remembers your connection details** — server address, port, and API
  key are optionally saved in your browser's local storage so you don't
  have to re-enter them every time
- **Zero backend** — a single static HTML file with vanilla JavaScript; no
  build step, no server-side code, no database. Jellyfin itself is the
  only source of truth.

## Requirements

- A running Jellyfin server (tested against Jellyfin 12.4)
- A Jellyfin API key: **Dashboard → API Keys → +** in the Jellyfin admin UI
- Any modern browser
- Python 3 (or any other tiny static file server) to work around browser
  CORS restrictions on `file://` pages — see **Running** below

## Installation

```bash
git clone https://github.com/<your-username>/jellyfin-playlist-membership.git
cd jellyfin-playlist-membership
```

No dependencies to install — it's a single `index.html` file.

## Running

Opening `index.html` directly by double-clicking it may fail with a
`Failed to fetch` error, because some browsers restrict cross-origin
requests from pages loaded via `file://`. The fix is to serve the folder
over a local HTTP server instead. On Linux or macOS, the included script
does that and opens the page in your default browser:

```bash
./run.sh
```

Or start the server yourself:

```bash
cd jellyfin-playlist-membership
python3 -m http.server 8899 --bind 127.0.0.1
```

Then open:

```
http://localhost:8899/
```

`--bind 127.0.0.1` keeps the server reachable only from your own machine,
not your wider network — worth keeping in mind since your Jellyfin API key
will be entered on this page.

## Shutting down

Stop the local server with `Ctrl+C` in the terminal where you ran
`./run.sh` or `python3 -m http.server`. Nothing else is running — there's no background
process, daemon, or database to stop. Closing the browser tab is enough if
you just want to stop using the tool without killing the server.

## Usage

1. On first load, fill in:
   - **Protocol** — `http` or `https`
   - **Server address** — your Jellyfin host or IP (e.g. `192.168.1.50`)
   - **Port** — defaults to Jellyfin's standard `8096`
   - **API Key** — the key you generated in Jellyfin's dashboard
2. Optionally leave **"Remember these on this device"** checked to save
   these details in your browser's local storage for next time (scoped to
   the exact address/port you're running the tool on).
3. Click **Connect**. The tool fetches your full audio library and all
   playlists once, then builds the membership table (typically a few
   seconds for a few hundred tracks).
4. Use the filter box to narrow by title or artist as you scroll.
5. Click a row to expand playlist checkboxes and toggle membership.
6. Use the ▶ icon to preview a track, or 🗑 to delete it (with a
   confirmation prompt).

## Notes on security and privacy

- Your API key is stored only in your own browser's local storage,
  scoped to the exact origin (protocol + host + port) you access the tool
  from — it is never sent anywhere except your own Jellyfin server.
- This tool is intended for use on a trusted local network. If you expose
  it beyond your LAN, treat it the same as you would any other admin tool
  with access to your media library.
- Deleting a track via the 🗑 icon removes the file from Jellyfin's
  library **and from disk** on the server. There is no trash/undo — Jellyfin's
  API performs a hard delete.

## License

MIT — see [LICENSE](LICENSE).
