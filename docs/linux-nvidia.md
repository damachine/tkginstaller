## Linux + Nvidia - Combined Kernel & Driver Installation

---

**Builds Linux-TkG with NVIDIA open kernel modules and installs it together with NVIDIA userspace in one Pacman transaction.**

---

### Key Information:

- **Sources:** Linux-TkG from `damachine/linux-tkg` (`staging`) and NVIDIA-All from `Frogging-Family/nvidia-all` (`master`).
- **Requirements:** An Arch-based distribution, a Turing or newer GPU, and a kernel supported by the Linux-TkG staging branch.
- **Preset Config:** The wrapper passes temporary configurations via `_EXT_CONFIG_PATH`.
- **Prerequisites:** Ensure your `linux-tkg.cfg` is configured before running (use `tkginstaller config linux`).
- **Post-Install:** A **reboot** is required after both packages are installed for the new kernel and Nvidia driver to load.

---

### Quick Commands

- In the main menu, select **Linux** → **Linux + Nvidia**.
- **Install:**  
  `tkginstaller linux-nvidia` or `tkginstaller ln`

---

### Build Order

1. Build the kernel, headers and NVIDIA open modules with Linux-TkG.
2. Build the matching NVIDIA userspace with NVIDIA-All.
3. Check the package metadata and install both sets together with `pacman -U`.

> If the Linux-TKG build fails, the Nvidia-all installation is **skipped automatically**.

---

### Configuration

- **Linux-TKG Config:**  
  `~/.config/frogminer/linux-tkg.cfg`  
  Edit with: `tkginstaller config linux`
- **Module selection:** Set `_module_nvidia_pkg` to `latest`, `vulkan` or `legacy` in `linux-tkg.cfg`, or choose a version when prompted.
- **NVIDIA-All Preset Config:** Generated from the embedded preset with the driver version selected for the kernel module.
- **Key nvidia-all options to check in the preset:**
  - `_driver_version` - driver version to build (e.g. `"latest"`)
  - `_dkms` - DKMS or static module
  - `_open_source_modules` - open-source kernel modules
  - `_blacklist_nouveau` - blacklist nouveau driver
  - `_limit_vram_usage="true"` - enable the additional VRAM reuse profile (580+)
  - `_cuda_no_stable_perf_limit="true"` - enable the additional CUDA performance profile (590+)
  - `_cuda_disable_perf_boost="false"` - keep CUDA performance boost enabled; disabling it can reduce power use but increase latency (580+)
  - `_dsc_dp_fix="true"` - enable DSC fixes and the Bigscreen Beyond DisplayPort workaround (595+)

---

### Troubleshooting

- **Build fails on kernel step:**  
  Check `linux-tkg.cfg` settings and available disk space. The Nvidia step will not run.
- **NVIDIA module package missing:** Check whether the selected kernel is supported by staging and NUMA is enabled.
- **Permissions:**  
  Do not run TKG-Installer as root. Use a regular user account.

---

### Tips

- Run `tkginstaller config linux` first to review your kernel config before starting.
- Enough free disk space is essential - both a kernel and Nvidia driver need significant space.
- Join the Frogging-Family community for support.

---

**🌐 Online Preview**

#### ***See full documentation at:***

#### [Linux-TkG staging](https://github.com/damachine/linux-tkg/blob/staging/README.md) | [Frogging-Family/nvidia-all](https://github.com/Frogging-Family/nvidia-all/blob/master/README.md)
