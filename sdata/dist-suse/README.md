# Install scripts for openSUSE Tumbleweed

Note:
- The scripts here are **not** meant to be executed directly.
- This folder should reflect the equivalents of `/sdata/dist-arch/` but under openSUSE Tumbleweed.
  - **When `/sdata/dist-arch/` is newer than this folder, an update on this folder is very likely needed.**
  - Useful link: [Commit history on sdata/dist-arch/](https://github.com/end-4/dots-hyprland/commits/main/sdata/dist-arch)
- See also [Install scripts | illogical-impulse](https://ii.clsty.link/en/dev/inst-script/)

## Tested
- openSUSE Tumbleweed on the `x86_64` platform.
- openSUSE Leap, Slowroll and SLES still use the experimental `--via-nix` path.

## Notes
- `quickshell` and `matugen` come from the OBS project `home:AvengeMedia:danklinux`, which is maintained by the upstream quickshell developers. The stable `quickshell` 0.3.2 matches the commit pinned in `sdata/dist-arch/illogical-impulse-quickshell-git`.
- MicroTeX is built from source and installed to `/opt/MicroTeX`.
- `adw-gtk3`, `darkly`, `breeze-plus`, `bibata-cursor-theme` and `songrec` are not packaged in Tumbleweed. The install uses available Breeze equivalents for the Qt style and cursor.
