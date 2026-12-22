NixOS configs for my machines. (Just Alice, for now.)

Likely adaptable to other machines given minimal effort. (Although the hardware part will need to be regenerated, and other tweaks may be needed as well.)

To quickly get started on a new machine:

```sh
# Clone config
cd ~
git clone git@github.com:twilight-flower/nixos-config.git

# Link /etc/nixos to config
sudo mv /etc/nixos /etc/nixos.bak
sudo ln -s ~/nixos-config /etc/nixos

# Generate hardware config
sudo nixos-generate-config

# Confirm successful build
sudo nixos-rebuild test
```
