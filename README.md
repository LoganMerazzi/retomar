# retomar

**English** · [Português](README.pt-BR.md)

Reopen your [Omarchy](https://omarchy.org/) / Hyprland session after a reboot:
windows on their workspaces, Chrome tabs, and Claude Code sessions (in
[Herdr](https://herdr.dev/) or any terminal).


## Install

```
git clone https://github.com/LoganMerazzi/retomar ~/Projects/retomar
~/Projects/retomar/install.sh
```

`install.sh` symlinks `retomar` into `~/.local/bin` and enables two systemd user
units: a timer that takes a snapshot every 2 minutes, and a service that
restores the last session when you log in. To undo: `./install.sh --uninstall`.
Needs only Python 3.

## Usage

```
retomar save                # take a snapshot now
retomar show                # summarize the latest snapshot (or a given file)
retomar restore --dry-run   # print what a restore would open
retomar restore --force     # restore now (windows already open are reused)
```

Snapshots go to `~/.local/state/retomar/`: `latest.json` is rewritten every
run, and a copy lands in `snapshots/` only when something that matters changed
(the last 50 are kept). Each one records the boot id, so the restore can pick
the last state from *before* the current boot.

## What is saved

| Source | What |
|---|---|
| Hyprland | every window: class, workspace (special ones too), monitor, floating, position/size, command, cwd, `.desktop` file |
| Chrome | every window with its tabs (URL, title, pinned, active), read from the profile's `Sessions/Session_*` file; Omarchy web apps by their URL |
| Herdr | each terminal's address, folder and the Claude Code session running in it |
| Claude Code | session id, name and flags of every `claude` running in a Herdr terminal or a terminal window, from `~/.claude/sessions/<pid>.json` |

Windows Omarchy tags `game` are recorded but not reopened; their launcher
(Steam, Heroic, Lutris) is, even if it was only in the tray. Snapshots stay on
your machine, but they contain every open tab's URL. No snapshot is taken while
Omarchy's power menu is closing windows, so a reboot never records a half-empty
session.

## Restoring

At login, `retomar restore --login` takes the newest snapshot from *before*
this boot and, for each window:

- reuses a window of the same class that is already open (Spotify started by
  autostart, say), otherwise launches it through Hyprland onto its workspace;
- puts it on its workspace, floating ones back at their position and size;
- Chrome windows reopen with all their tabs (`--new-window url…`), web apps
  with `omarchy-launch-webapp`;
- Claude Code sessions resume with `claude --resume <id>`. Herdr already
  brings each terminal back as a shell at the same address after a reboot, so
  retomar types the command there; the Omarchy agent reopens with
  `omarchy-agent --session <id>`; other terminal windows run it in their folder.

It runs once per boot and shows a notification when it starts and finishes.
Logs: `journalctl --user -u retomar-restore`.

Known limits: the tiling order inside a workspace can differ, pinned tabs come
back unpinned, and Chrome opens the first tab rather than the one that was
active.

## Configuration

Optional: copy [`config.example.toml`](config.example.toml) to
`~/.config/retomar/config.toml`. You can turn off restore at login, skip
classes, keep games, stop resuming Claude, or add tray launchers.

## License

MIT
