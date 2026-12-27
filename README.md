# HaykOS

HaykOS is a Debian-based Linux distribution. The initial build is a small, amd64 live system based on Debian 12 (Bookworm), assembled with Debian `live-build`.

## Build the ISO

Build on a Debian or Debian-based amd64 machine with working internet access. Install the build tools:

```sh
sudo apt update
sudo apt install live-build
```

Then build from the repository root:

```sh
sudo ./scripts/build.sh
```

The resulting ISO is written to the repository root as `haykos-amd64.hybrid.iso`. Boot it in a virtual machine first, or write it to a USB drive with an imaging tool.

`live-build` needs root privileges to create the Debian chroot. A first build downloads packages and can take a while. The build configuration is in `auto/config`; the initial package selection is in `config/package-lists/haykos.list.chroot`.

## Clean build files

```sh
sudo lb clean
```

## Initial scope

This is a console-only live image with Debian's standard live user setup, networking, common command-line tools, and firmware packages. It does not yet include a desktop environment or disk installer.

HaykOS-specific release identity is set in `config/includes.chroot/etc/os-release`.
