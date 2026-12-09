# Alex's dotfiles

Assumption is that dotfiles is stores at "~/dotfiles"

## macOS

1. Install homebrew

    ```zsh
    /bin/zsh -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install.sh)"
    ```

2. Install ansible

    ```zsh
    brew install ansible
    ```

3. Run ansible

    ```zsh
    cd "$HOME/dotfiles/ansible"
    ansible-playbook main.yaml
    ```

## Raspberry Pi / Debian

Skips brew, macOS defaults, VS Code and Hammerspoon. Installs vim + lsof with apt and sources `.zshrc` from both `~/.zshrc` and `~/.bashrc` (works in either shell).

1. Clone the repo on the Pi

    ```bash
    git clone <this repo> ~/dotfiles
    ```

2. From the Mac, run the playbook against the Pi over SSH (nothing to install on the Pi; the trailing comma matters)

    ```zsh
    cd "$HOME/dotfiles/ansible"
    ansible-playbook main.yaml -i pi1.local, -u pi
    ```

    Add `-K` if sudo on the Pi asks for a password. Several Pis at once: `-i pi1.local,pi2.local,`.

    Or, to run it on the Pi itself: `sudo apt install -y ansible`, then `ansible-playbook main.yaml -K` from `~/dotfiles/ansible`.
