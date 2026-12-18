## TKG-Installer - Cleaning

---

**This option removes cached build files and checkouts.**

The installer normally reuses cached checkouts. Use `tkginstaller clean` to reclaim disk space or rebuild the cache.

---

### What it does:

- Cleans `~/.tkginstaller/.cache` and recognized makepkg scratch directories under `/tmp/makepkg`.
- Cleans a configured external Linux-TkG worktree when it can verify its Git relationship to the configured source mirror. It removes an external mirror only when the matching worktree is its sole checkout.
- Preserves local patch, revert, fragment and configuration files, including immutable patches and symlinks to user patches. It skips unsafe targets, including paths through symlinks and directories with mount points.
- Reports the result and exits. A failed clone has its own retry path and leaves the existing cache available.

---

### When to use it:

- To free up disk space by removing old build files and kernel sources.
- To resolve potential issues caused by a stale or corrupted cache.
- To force a fresh clone of a repository (e.g., after major upstream changes).

---

### Usage

- Select "Clean" from the main menu or use the corresponding command-line option.

---

**🌐 See full documentation at:**

- [TKG-Installer](https://github.com/damachine/tkginstaller)
- [Frogging-Family](https://github.com/Frogging-Family/)
