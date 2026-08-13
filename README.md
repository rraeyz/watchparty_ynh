# WatchParty for YunoHost

YunoHost package for [rraeyz/watchparty](https://github.com/rraeyz/watchparty) —
watch anything together, in sync, with chat and voice.

> Based on [howardchung/watchparty](https://github.com/howardchung/watchparty) (MIT).
> All credit for the original application goes to its authors.

## Features

- **Sync playback on any site** via screen sharing — works with Netflix, Disney+,
  or any streaming site, since the video is shared as a screen stream
- **Native sync playback** for YouTube links, direct video files (mp4), HLS
  streams (m3u8), and magnet links — no screen sharing needed
- **Text chat** in every room
- **Voice and video chat** over WebRTC
- **Separate rooms** created on demand

## Installation

### From the YunoHost admin panel (recommended)

Go to **Applications → Install custom app** and enter:

```
https://github.com/rraeyz/watchparty_ynh
```

You will be asked for a domain (e.g. `watch.example.com`) and, optionally, a
YouTube API key. Both can be changed later — see Configuration below.

### From the command line

```bash
sudo yunohost app install https://github.com/rraeyz/watchparty_ynh
```

The first install takes 5–10 minutes: it installs Docker if missing, clones the
source, and builds the image.

## Configuration

After installing, all settings live in the admin panel — no terminal needed.

Go to **Applications → WatchParty → Configuration**:

| Setting | Description |
|---|---|
| YouTube Data API v3 key | Optional. Enables the YouTube search box. Get one from [Google Cloud Console](https://console.developers.google.com). Without it, pasting YouTube links still works — only search is disabled. |
| Maximum users per room | Set to `0` for unlimited. |

Saving rewrites the app's `.env` file and restarts the container automatically.

## Notes

- **Login is disabled by design.** `VITE_FIREBASE_CONFIG` is left empty, so every
  feature (rooms, chat, screen share, voice/video) works without creating an account.
- **The virtual browser (Neko / vbrowser) feature is not enabled** in this package.
  It requires extra Docker VM and SSH setup and is heavy for small servers. Screen
  sharing already covers every site, including DRM-protected ones.
- **Requirements:** roughly 2 GB RAM during build, 1 GB at runtime, ~2 GB disk.
- **WebSocket support** is configured in nginx — the app uses socket.io for sync.

## Upgrade

```bash
sudo yunohost app upgrade watchparty
```

Pulls the latest commit from `rraeyz/watchparty` and rebuilds the image.
Your configuration (`.env`) is preserved.

## Backup and restore

Standard YunoHost backup works:

```bash
sudo yunohost backup create --apps watchparty
```

Only the config is backed up — the source is re-cloned on restore, so backups
stay small.

## Removal

```bash
sudo yunohost app remove watchparty
```

## License

Package: MIT. Upstream application: MIT, © its original authors.
