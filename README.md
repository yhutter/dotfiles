<div class="center">
    <h1>Dotfiles</h1>
    <img src="./assets/screenshot.png" alt="Screenshot"/>
</div>

## General
This is a collection of my personal dotfiles. I am running `Void Linux XFCE` with a custom version of the [Chicago95](https://github.com/grassmunk/chicago95) theme called [Chicago95-Dune](https://github.com/A-Harmless-Fly/Chicago95-Dune).

## Installing Steam 
Run the following command
```bash
sudo xbps-install -S void-repo-multilib void-repo-multilib-nonfree # Enable non-free repos
sudo xbps-install -Sy steam libgcc-32bit libstdc++-32bit libdrm-32bit libglvnd-32bit mesa-dri-32bit mesa-vulkan-radeon # Install necessary packages
```

## SDDM
Void Linux by default uses the `LightDM` Login Manager. In order to use the `SDDM` Login manager run the following command:
```bash
sudo xbps-remove lightdm  # Remove the lightdm package
rm /var/service/lightdm  # Remove the lightdm service symlink
sudo ln -s /etc/sv/sddm /var/service/ # Add sddm symlink to the list of services 
```

Furthermore the `Chicago95-Dune` theme needs the following libraries installed to function correctly:
```bash
sudo xbps-install -Su qt5-quickcontrols qt5-quickcontrols2 qt5-svg
```

With `SDDM` installed we need to generate a config file for it:
* Create a `sddm.conf.d` directory under `/etc` and navigate into it
* Afterwards create a default config file with the following command `sddm --example-config > sddm.conf`
* As a last step copy over the `sddm/Chicago95-Dune` folder to `/usr/share/sddm/themes`. Note that this is a modified version of the original `Chicago95` sddm theme where I tweaked some colors to better match the `Chicago95-Dune` theme. The original version can be found [here](https://github.com/grassmunk/Chicago95/tree/master/KDE/SDDM/Chicago95).
* Finally set the theme to `Chicago95-Dune`. For this set the `Current` entry under the `[Theme]` section:
```bash
...
[Theme]
Current=Chicago95-Dune # Set the actual theme
...
```

In order to test if everything has worked run the following command `sddm-greeter --test-mode --theme /usr/share/sddm/themes/Chicago95-Dune`.

## Disable GRUB Menu
In order to disable the `GRUB Menu` edit the following file `/etc/default/grub`:
```bash
GRUB_TIMEOUT=0 # Disables the grub timeout
```
Afterwards run `sudo update-grub`


## Plymouth
* First install plymouth with the following command `sudo xbps-install -Su plymouth plymouth-data`
* Then copy over the plymouth theme from `plymouth/Chicago95` to `/usr/share/plymouth/themes/`
* Next edit the GRUB config file under `/etc/default/grub` and add the following:
```bash
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"
``` 
* Run `sudo update-grub`
* Next set the `Chicago95` as the default theme with `sudo plymouth-set-default-theme -R Chicago95`

## Where to copy the files
> :warning: You should run the default installation script of the original `Chicago95` (meaning running `installer.py`) theme first before copy over the `Chicago95-Dune` folder to the `~/.themes`directory

Copy the following directories into your `~/.config` folder:
* `kitty`

Copy the `.bashrc`, `.vimrc` files as well as the `.vim` folder into your `$HOME` folder.
Copy the `Chicago95-Dune` folder into `~/.themes/`.

## Wallpaper
The wallpaper was a commission and created by the amazing [GoliathGastropod](https://bsky.app/profile/goliathgastropod.bsky.social). Please support the artist!
If you want to use it in `XFCE` simply copy it to `/usr/share/backgrounds/xfce`.

## Kitty
I use the `Jetbrains Mono` font which can be installed with the following command `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/install_manual.sh)"`. The color scheme is the `Farout` theme which is available [here](https://github.com/thallada/farout.nvim/tree/main/extras/kitty).


## Vim
For Vim I also the `Farout` theme is used. It is available [here](https://github.com/fcpg/vim-farout).

