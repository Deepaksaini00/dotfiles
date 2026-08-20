# Dotfiles

My personal Linux configuration files managed with **GNU Stow**.

## Included Configurations

* **Shell:** Fish shell (`fish`)
* **Terminal:** Foot (`foot`)
* **Window Manager:** Sway (`sway`)
* **Bar & Notifications:** Waybar (`waybar`), SwayNC (`swaync`)
* **Launcher:** Wofi (`wofi`)
* **Text Editors:** Helix (`helix`), Zed (`zed`)

---

## Deployment on a New Machine

### 1. Install Prerequisites
Ensure `git` and `stow` are installed on your Arch Linux system:

**Arch Linux:**
```bash
sudo pacman -S git stow
```

**Ubuntu:**
```bash
sudo apt update && sudo apt install -y git stow
```

2. Clone the Repository

Clone this repository directly into your home directory as **~/dotfiles**:

```bash
git clone [https://github.com/Deepaksaini00/dotfiles.git](https://github.com/Deepaksaini00/dotfiles.git) ~/dotfiles
```

3. Deploy Symlinks

Navigate to the dotfiles directory and use stow to link all configurations to **~/.config/**:

```bash
cd ~/dotfiles
stow fish foot helix sway swaync waybar wofi zed
```
