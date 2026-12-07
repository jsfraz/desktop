# AGENTS.md

Personal fork of [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland): the `illogical-impulse` Hyprland + Quickshell config. Optimize for maintaining this fork on this machine; upstream PR conventions are secondary.

## The repo is the source of truth, not ~/.config

`./setup install-files` symlinks files from `dots/` into `~/.config` and `~/.local/share`. On this machine `~/.config/quickshell/ii` alone has 935 links back here, so editing `dots/` changes the live config immediately.

- Edit the repo path, never a deployed copy. Deployed files are usually symlinks.
- Some files are deliberate copies, not links (`LINK_COPY_KEEP` / `LINK_COPY_OVERWRITE` in `sdata/subcmd-install/3.files.sh`):
  `dots/.config/hypr/hyprland/colors.lua`, `dots/.config/hypr/hyprlock/colors.conf`, `dots/.config/fuzzel/fuzzel_theme.ini`, `dots/.config/fish/fish_variables`, `dots/.config/kdeglobals`.
  Apps and theming rewrite these, so edit the repo source and re-run `install-files` when the deployed copy must change.
- A newly created file under `dots/` is not linked until `./setup install-files` runs.
- Do not use a git worktree. `3.files.sh` warns that links would point into the worktree and break when it is removed.

## Do not revert these fork deviations

- Symlink-based installation (`sdata/subcmd-install/3.files.sh`, `3.files-legacy.sh`) instead of copy/sync.
- openSUSE Tumbleweed support (`sdata/dist-suse/`, `OS_GROUP_ID=suse`, `patch_suse_configs`).
- Personal layer in `dots/.config/hypr/custom/`; `hyprland.lua` loads it last.
- Czech keyboard layout `kb_layout = "cz"` in `dots/.config/hypr/hyprland/general.lua` (currently uncommitted). Put future personal values in `custom/` instead.

Treat changes that undo any of these as regressions unless explicitly asked.

## Where changes go

- `dots/` — shipped config. Change only for fork features/fixes.
- `dots/.config/hypr/custom/*.lua` — personal Hyprland overrides (`env`, `execs`, `general`, `keybinds`, `rules`, `variables`). Add personal tweaks here, not to core files.
- `dots-extra/` — optional variants (`fontsets/`, `via-nix/`, distro extras), wired in only when the installer selects them.
- `sdata/lib/` — shared shell helpers; `sdata/subcmd-*/` — entrypoints; `sdata/dist-*/` — per-distro dependency installers.
- Shell entrypoint is `dots/.config/quickshell/ii/shell.qml`; Hyprland entrypoint is `dots/.config/hypr/hyprland.lua`.
- QML style and dev rules: `.github/CONTRIBUTING.md` (spacing, early return, `Loader`/`FadeLoader`, practical defaults).

## Commands

Run from the repo root; `./setup` aborts as root/sudo.

```bash
./setup                      # global help and subcommand list
./setup install-files        # link dots/ into ~/.config (interactive, no sudo)
./setup install-files -f     # same, no prompts; only if you accept that
./setup install              # deps + services + files, may upgrade system (human only)
./setup uninstall            # human only
./setup exp-update           # human only
./setup exp-merge            # human only
./diagnose                   # writes ./diagnose.result (gitignored); optional 0x0.st upload
```

Agents may run `./setup install-files` only. Every other subcommand changes system state and is the human's call.

Live checks:

```bash
pkill qs; qs -c ii   # Quickshell in foreground for logs; edits reload live
hyprctl reload       # reload Hyprland after config changes
```

Python deps live in a uv venv (`$ILLOGICAL_IMPULSE_VIRTUAL_ENV`, default `~/.local/state/quickshell/.venv`). Edit `sdata/uv/requirements.in`, then:

```bash
cd sdata/uv && uv pip compile requirements.in -o requirements.txt
```

Translations: `dots/.config/quickshell/ii/translations/tools/manage-translations.sh {status,extract,update,clean,sync}`; usage is in the README beside it.

## Verification

There is no test suite, lint gate, or real CI check (workflows only moderate issues and post dist notifications).

- Shell edits: `bash -n <file>`. `shellcheck` is not installed; do not assume it is.
- Keep the wrapper convention: top-level steps use `v` (prompts unless `ask=false`), commands inside functions use `x` (retries/aborts on failure). Do not call risky commands bare.
- QML and Hyprland cannot be verified headlessly. Check by reading, then tell the human what to reload and what to look for.
- `.qmlls.ini` is gitignored; `touch ~/.config/quickshell/ii/.qmlls.ini` enables LSP. `qmlls6` is not installed here.

## Distro routing is not obvious

`sdata/lib/dist-determine.sh` sets `OS_GROUP_ID` from `/etc/os-release` and may force `INSTALL_VIA_NIX=true` for unsupported distros. Arch is the only group officially supported upstream; openSUSE is supported in this fork; Fedora/Gentoo are community-supported. When changing dependency logic, update the matching `sdata/dist-<group>/` path and keep the forced-nix path working.

## Upstream sync

No `upstream` remote is configured:

```bash
git remote add upstream https://github.com/end-4/dots-hyprland.git
git fetch upstream
git merge upstream/main   # or rebase, keeping the symlink + openSUSE fork commit on top
```

Resolve conflicts in favor of the fork deviations above.
