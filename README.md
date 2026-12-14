# dotfiles

## dependency

* polkadot (https://github.com/taskie/polkadot, downloaded automatically in sync.sh)
* GNU bash
* git (obvious)

## usage

1. `git clone <private repo> private` if you have
2. edit entry.yml or `echo '{}' > entry.yml`
3. `./sync.sh`

`sync.sh` writes the tags it can detect (the OS, the Linux distribution from `/etc/os-release`, WSL with its distribution name, and on WSL the Windows user profile directory as `wsl_userprofile`) to `entry.auto.yml`. `entry.yml` is merged after it, so it can add to or override those tags.

## usage (for me...)

1. `scp <private server>:dotfiles/private/setup.sh . && ./setup.sh`
