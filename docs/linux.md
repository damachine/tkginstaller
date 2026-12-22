## Linux-TKG - Custom Linux kernels

---

**Installs a custom-patched Linux kernel from the Frogging-Family, optimized for performance and gaming.**

---

### Key Information:

- **Dependencies:** Ensure you have the necessary build dependencies for compiling a kernel on your distribution (e.g., `base-devel` on Arch).
- **Process:** The installer fetches the selected branch and updates the cached checkout. It preserves compatible local changes and refuses updates that would overwrite local files or discard local commits.
- **Build Time:** Compiling a kernel can take a significant amount of time, depending on your hardware. Subsequent builds are faster due to cached sources.
- **Customization:** Allows for deep customization via the `linux-tkg.cfg` file. Use the configuration editor to tweak build options.
- **Post-Install:** After a successful installation, you must **reboot** your system to use the new kernel.
- **Cache Location:** `~/.tkginstaller/linux-tkg/` - kept between runs for faster updates.

---

### Quick Commands

- **Install:**  
  `tkginstaller linux` or `tkginstaller l`
- **Edit Config:**  
  `tkginstaller linux config` or `tkginstaller l c`  
  `tkginstaller config linux` or `tkginstaller c l`

---

### Configuration

- **Config Location:**  
  Default: `~/.config/frogminer/linux-tkg.cfg`
- **Missing Config:**  
  If the config file is missing, TKG-Installer will prompt you to download the latest version from Frogging-Family.
- **Manual Updates:**  
  Kernel configuration options may change. Update your config regularly for new features and fixes.
- **Backup:**  
  Always back up your config before making changes.

---

### Linux LLVM PGO Training

Open **Linux** → **Linux LLVM PGO Training**, select **AutoFDO** or **Propeller**, then choose the workload.

- **Linux-TkG (0, default)** runs `run-workload.sh`. It uses a shallow checkout of the upstream tag matching the running kernel in `/tmp/linux-training-<tag>` for a temporary LLVM build of `vmlinux`.
- **Linux-TkG + CachyOS benchmarks (1)** downloads and prepares the benchmark inputs in `~/.tkginstaller/.cache/linux-tkg-training/benchmarks` and reuses them on later runs. The unpacked Firefox archive uses about 2.4 GiB. If `x265` is installed, the installer also uses `7z` to prepare the Bosphorus test video. Set `WORKLOAD_BENCHMARK_DIR` to use your own prepared inputs. The bundled workload enables desktop and gaming by default. Set `WORKLOAD_DESKTOP=0` or `WORKLOAD_GAMING=0` to skip either stage. Workloads with missing inputs or tools are skipped. Option 1 prepares and uses the [ptr1337 desktop workload](https://github.com/ptr1337/kernel-autofdo#standalone-desktop-workload) when the Plasma Wayland session and dependencies are ready. The pinned runner and synthetic data are cached under `~/.tkginstaller/.cache/kernel-autofdo/`. If the default ydotool socket is missing, TKGInstaller can start `ydotool.service` for this run and stops it during cleanup if it started the service. Set `WORKLOAD_DESKTOP_CMD` to an executable for your prepared workload or set it to an empty value to select the bundled desktop workload. See the [Linux-TkG optimization guide](https://github.com/damachine/linux-tkg/tree/staging/optimization#bundled-training-workload).
- **CachyOS (2)** clones or updates `~/.tkginstaller/.cache/cachyos-benchmarker` and runs `kernel-autofdo.sh --check` before recording. If the check reports a missing command, install the package that provides it on Arch or Gentoo, then retry. The full workload also needs kernel build tools, benchmarker dependencies and disk space under `~/profiling`. See the [CachyOS workload guide](https://github.com/CachyOS/cachyos-benchmarker#kernel-autofdo-training) and [benchmarker package dependencies](https://packages.cachyos.org/package/cachyos/x86_64/cachyos-benchmarker).

All three choices use Linux-TkG's profile recorder. It saves profiles under `~/.config/frogminer/` by default and logs to `logs/profile-training.log.txt` in the `linux-tkg-training` checkout. See the [Linux-TkG optimization guide](https://github.com/damachine/linux-tkg/tree/staging/optimization) for the training kernel and recorder requirements.

---

### Troubleshooting

- **Invalid or incomplete arguments:**  
  If you provide an invalid or incomplete command, TKG-Installer will show usage instructions and examples.
- **Permissions:**  
  Do not run TKG-Installer as root. Use a regular user account for security.
- **Build Errors:**  
  Check that all dependencies are installed and your config is valid.

---

### Tips

- Ensure you have enough free disk space, as kernel sources are large.
- Join the Frogging-Family community for support and updates.
- Review the [Arch Wiki](https://wiki.archlinux.org/title/kernel) for general kernel build advice.

---

**🌐 Online Preview**

#### ***See full documentation at:***

#### [Frogging-Family/linux-tkg](https://github.com/Frogging-Family/linux-tkg/blob/master/README.md)
