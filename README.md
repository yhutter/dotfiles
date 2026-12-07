<div class="center">
    <h1>Dotfiles</h1>
    <img src="./assets/screenshot.png" alt="Screenshot"/>
</div>

## General
This is a collection of my personal dotfiles. I am running `Linux Mint XFCE` with a custom version of the [Chicago95](https://github.com/grassmunk/chicago95) theme called [Chicago95-Dune](https://github.com/A-Harmless-Fly/Chicago95-Dune).

## SDDM
Linux Mint by default uses the `LightDM` Login Manager. In order to use the `SDDM` Login manager run the following command:
```bash
sudo apt install sddm
```

Furthermore the `Chicago95-Dune` theme needs the following libraries installed to function correctly:
```bash
sudo apt install qml-module-qtquick-controls
sudo apt install qml-module-qtquick-controls2
```

With `SDDM` installed we need to generate a config file for it:
* Create a `sddm.conf.d` directory under `/etc` and navigate into it
* Afterwards create a default config file with the following command `sddm --example-config > sddm.conf`
* As a last step copy over the `sddm/Chicago95-Dune` folder to `/usr/share/sddm/themes`. Note that this is a modified version of the original `Chicago95` sddm theme where I tweaked some colors to better match the `Chicago95-Dune` theme. The original version can be found [here](https://github.com/grassmunk/Chicago95/tree/master/KDE/SDDM/Chicago95).
* Finally set the theme to `Chicago95-Dune`. For this set the `Current` entry under the `[Theme]` section:
```bash
...
[Theme]
Current=Chicago95-Dune
...
```

In order to test if everything has worked run the following command `sddm-greeter --test-mode --theme /usr/share/sddm/themes/Chicago95-Dune/`.


## Plymouth
Linux Mint comes already with `plymouth` preinstalled. However we still need to copy over the `Chicago95` theme, install and finally register it as the default:
* First copy over the plymouth theme from `plymouth/Chicago95` to `/usr/share/plymouth/themes/`
* Register it as a theme with the following command `sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/Chicago95/Chicago95.plymouth 100`
* Next set it as the default theme with `sudo update-alternatives --config default.plymouth`
* Finally update the `initramfs` with `sudo update-initramfs -u`

## Where to copy the files
> :warning: You should run the default installation script of the original `Chicago95` (meaning running `installer.py`) theme first before copy over the `Chicago95-Dune` folder to the `~/.themes`directory

Copy the following directories into your `~/.config` folder:
* `kitty`

Copy the `.bashrc` and `.vimrc` file in your `$HOME` folder.
Copy the `Chicago95-Dune` folder into `~/.themes/`.

## Wallpaper
The wallpaper was a commission and created by the amazing [GoliathGastropod](https://bsky.app/profile/goliathgastropod.bsky.social). Please support the artist!

## Kitty
I use the `Jetbrains Mono` font which can be installed with the following command `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/install_manual.sh)"`. The color scheme is custom.


## VIM
I use a custom colorscheme which is applied when loading the `.vimrc` file.

