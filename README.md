# Dotfiles

Arch Linux + Hyprland dotfiles themed with **Catppuccin Mocha (Lavender accent)** and managed with GNU Stow.

## Stack

| Function                       | Tool                                                       |
| ------------------------------ | ---------------------------------------------------------- |
| OS                             | Arch Linux                                                 |
| Window Manager                 | Hyprland                                                   |
| Bar / Notifications / Launcher | Quickshell                                                 |
| Terminal                       | Rio + Tmux                                                 |
| Shell                          | Zsh + Starship                                             |
| Colorscheme                    | Catppuccin Mocha (Lavender accent)                         |
| Font                           | JetBrainsMono Nerd Font (`ttf-jetbrains-mono-nerd`)        |
| Cursors & Icons                | `catppuccin-cursors-mocha`, Papirus (`cat-mocha-lavender`) |
| Idle / Lock / Night Light      | Hypridle, Hyprlock, Hyprsunset                             |
| Polkit Agent                   | `hyprpolkitagent`                                          |
| Wallpaper                      | Awww                                                       |
| Clipboard                      | `wl-clipboard` + `cliphist`                                |
| Screenshot                     | Grim + Slurp                                               |
| Editor                         | Neovim, VSCodium                                           |
| Browser                        | Firefox                                                    |
| File Manager                   | Yazi (TUI), Nautilus (GUI)                                 |
| Media & Image                  | MPV, imv                                                   |
| Network & Bluetooth            | Impala (`iwd`) + NetworkManager, Bluetui (`bluez`)         |
| Audio                          | WirePlumber (`wpctl`), Pavucontrol                         |
| Power Management               | TLP                                                        |
| Resource Monitor               | btop                                                       |

## Setup

Clone the repository and stow the desired packages:

```sh
git clone https://github.com/v1ct0r3x/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow hyprland hyprlock hypridle quickshell rio tmux zsh starship nvim yazi btop fastfetch
```

### Zsh

```sh
sudo pacman -S zsh eza bat fd fzf zoxide starship ripgrep
```

Point Zsh to `$XDG_CONFIG_HOME/zsh` in `/etc/zsh/zshenv`:

```sh
if [[ -z "$XDG_CONFIG_HOME" ]]; then
    export XDG_CONFIG_HOME="$HOME/.config"
fi

if [[ -d "$XDG_CONFIG_HOME/zsh" ]]; then
    export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi
```

Create history and completion cache directories:

```sh
mkdir -p ~/.local/state/zsh ~/.cache/zsh
```

Keybindings: `Ctrl+R` (history), `Ctrl+T` (files), `Ctrl+F` (non-hidden files), `Ctrl+←/→` (word jump), `↑/↓` (prefix history), `Ctrl+\` (autosuggestions).

### Neovim

```sh
sudo pacman -S --needed neovim git curl make cmake ninja clang gcc tree-sitter-cli unzip ripgrep fd uv lua luarocks rust python-pip npm
uv tool install django-language-server
```

#### Copilot

Authenticate once after launching Neovim (open any file first so the LSP client starts):

```
:Copilot auth signin
```

A floating popup will appear with a one-time code. Copy the code, visit the URL shown, sign in with your GitHub account, and paste the code. The popup closes automatically when done. Suggestions then appear in the **blink.cmp** completion menu (ranked at the top) whenever you are in Insert mode.

To check that Copilot is running: `:Copilot status`

Keybindings (normal mode):

| Key | Action |
| --- | ------ |
| `<leader>cs` | Show Copilot status |
| `<leader>ce` | Enable Copilot |
| `<leader>cd` | Disable Copilot |
| `<leader>cp` | Open Copilot suggestion panel |

### Icons, Cursors & Fonts

```sh
sudo pacman -S ttf-jetbrains-mono-nerd && fc-cache -fv
yay -S papirus-icon-theme papirus-folders-catppuccin-git
papirus-folders -C cat-mocha-lavender --theme Papirus-Dark
```

### TLP Power Management

```sh
sudo pacman -S tlp
sudo systemctl enable --now tlp.service
sudo systemctl mask systemd-rfkill.service systemd-rfkill.socket
```

To allow `SUPER + SHIFT + P` / `SUPER + SHIFT + B` profile switching without a password prompt, add via `sudo EDITOR=nvim visudo`:

```text
<username> ALL=(ALL:ALL) NOPASSWD: /usr/bin/tlp
```

### Quickshell

Dependencies: Quickshell 0.3.2+, `hyprlock`, `hyprsunset`, `hyprpolkitagent`, `cliphist`, `wl-clipboard`, `nmcli`, `iwd` (`iwctl`), `bluetoothctl`, `wpctl`, `brightnessctl`, `playerctl`, `pavucontrol`.

Features:

- Top-center dynamic island pill (clock, system tray, battery) and expandable control center.
- Calendar, Wi-Fi (NetworkManager + saved `iwd`/`impala` networks), Bluetooth, battery charge-limit (80%), night light (`hyprsunset` with 2500K–6500K temperature slider), volume, brightness, and session controls.
- App launcher (`SUPER + Space`), clipboard picker (`SUPER + SHIFT + V`), control center (`SUPER + A`), pill toggle (`SUPER + SHIFT + A`), and night light (`SUPER + N`).
