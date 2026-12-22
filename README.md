# retomar

**English** · [Português](README.pt-BR.md)

Reopen your [Omarchy](https://omarchy.org/) / Hyprland session after a reboot:
windows on their workspaces, Chrome tabs, and Claude Code sessions (in
[Herdr](https://herdr.dev/) or any terminal).

> Status: **saving works**; restoring is the next step.

## Install

```
git clone https://github.com/LoganMerazzi/retomar ~/Projects/retomar
~/Projects/retomar/install.sh
```

`install.sh` symlinks `retomar` into `~/.local/bin` and enables a systemd user
timer that takes a snapshot every 2 minutes. To undo: `./install.sh --uninstall`.
Needs only Python 3.

## Usage

```
retomar save   # take a snapshot now
retomar show   # summarize the latest snapshot (or a given file)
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

Snapshots stay on your machine, but they contain every open tab's URL.

## License

MIT
