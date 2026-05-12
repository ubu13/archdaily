# UpdateArch

A simple bash script to automate system updates on **Arch Linux** and **CachyOS** distributions.

## Features

- 🧹 Cleans corrupted package cache
- 🔑 Updates keyrings (CachyOS & Arch Linux)
- 🔄 Synchronizes database and performs full system upgrade
- ⚡ Runs with forced mirror refresh for latest packages

## Requirements

- Arch Linux or CachyOS
- `sudo` privileges

## Usage

### Clone or Download

```bash
git clone <repository-url>
cd updatearch
```

### Make the Script Executable

```bash
chmod +x updatesystem.sh
```

### Run the Script

```bash
sudo ./updatesystem.sh
```

## What It Does

The script performs three main steps:

1. **Clean Package Cache** - Removes incomplete/corrupted package files from `/var/cache/pacman/pkg/`
2. **Update Keyrings** - Installs/updates both `cachyos-keyring` and `archlinux-keyring`
3. **System Upgrade** - Forces database refresh (`-Syyu`) and upgrades all packages

## Why This Script?

Useful when encountering:
- Signature verification errors during updates
- Corrupted package cache issues
- Keyring expiration problems
- Mirror synchronization issues

## License

MIT License

---

**Note:** Always review scripts before running them with `sudo` privileges.
