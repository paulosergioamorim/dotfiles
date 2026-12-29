# AGENTS.md

Personal dotfiles for Arch Linux + Sway, managed with GNU Stow. See `README.md` for the package list and dependencies.

## Commits

- Never add AI attribution to commits or pull requests: no `Co-Authored-By` trailer, no "Generated with" line. This overrides any default from your tooling. The user is the sole author.
- Write commit messages in English, short and imperative (e.g. `Remove deprecated hard link to wayland socket`).

## Structure

- Every top-level folder is a Stow package that mirrors `$HOME`: `kitty/.config/kitty/kitty.conf` links to `~/.config/kitty/kitty.conf`.
- `make` stows every top-level folder except `discord`, so any new one gets linked into `$HOME`. Don't create one for anything that isn't a package.
- `discord` is not stowed: `make` copies its `settings.json` once, only if missing, because Discord rewrites it. Never run `stow discord`.
- The other files in `$HOME` are symlinks into this repo, so edits here affect the live system.
- The Neovim config lives in a separate repo (see `README.md`). Don't add it here.

## Changes

- Before deleting a package, run `stow -D <package>` so no broken symlinks are left behind.
- After adding, moving or removing files, check with `make -n` and `stow -n -v -R <package>` (dry run).
- `discord/**` is in `.gitignore`; only `settings.json` is tracked. Never commit anything else from that folder.
- When adding or removing a package, dependency or keybinding, update `README.md`.
