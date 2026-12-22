NixOS configs for my machines.

Likely adaptable to other machines given minimal effort.

To quickly get started on a new machine of name `machinename`:

```sh
# Clone config
cd ~
git clone git@github.com:twilight-flower/nixos-config.git

# Link /etc/nixos to config
sudo mv /etc/nixos /etc/nixos.bak
sudo ln -s ~/nixos-config /etc/nixos

# Generate hardware config (if applicable; not needed on WSL, and perhaps elsewhere; neesd to be imported into the associated host's `default.nix` after creation; see `alice` for an example)
sudo nixos-generate-config --show-hardware-config > ~/nixos-config/hosts/machinename/hardware-configuration.nix

# Build once with explicit pathing to set hostname
nixos-rebuild test --sudo --flake ~/nixos-config#machinename

# If everything seems like it's working, switch to the new build, which shouldn't need explicit pathing any more once the hostname is set
nixos-rebuild switch --sudo
```
