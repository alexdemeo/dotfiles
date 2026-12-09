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

1. Clone and install ansible

    ```bash
    git clone <this repo> ~/dotfiles
    sudo apt install -y ansible
    ```

2. Run ansible (`-K` prompts for the sudo password; just hit Enter if sudo is passwordless)

    ```bash
    cd ~/dotfiles/ansible
    ansible-playbook main.yaml -K
    ```
