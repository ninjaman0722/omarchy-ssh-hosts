# SSH hosts

Your `~/.ssh/config` hosts in the Omarchy menu. `Super + Space` > SSH lists them, and picking one opens a terminal that's already connected.

![The SSH submenu, and a search finding a host by its user](preview.png)

- Hosts are read each time the submenu opens, so one you add to `~/.ssh/config` shows up straight away. `Include` files are followed.
- Wildcard patterns (`Host *`, `Host *.lan`) are left out, since there's nothing to connect to.
- Search finds a host by its name, its user, or a word of its address: `deploy` or `example` finds `web` above.
- `omarchy menu summon ssh` jumps straight to the list.

## Requires

Plugin menu rows from [omacom/omarchy#22733](https://github.com/omacom/omarchy/pull/22733). Without them the plugin installs, but the menu never reads it.

## Install

```bash
omarchy plugin add https://github.com/ninjaman0722/omarchy-ssh-hosts.git --enable
```

## How it works

`menu.jsonc` adds one `ssh` row with a declared provider: `bin/hosts` prints a row per host, and `bin/connect` runs `omarchy-launch-terminal ssh -- <host>`. Both scripts are short enough to read before you install. `./test.sh` checks the config parsing.

## License

MIT
