# Sourced by every zsh invocation (login, interactive, and scripts),
# unlike .zshrc which only interactive shells read.

# Nix-managed binaries before the system ones, so home-manager's tools
# (nodejs_24 over Debian's node 20) win in scripts too, not only in
# interactive shells where /etc/zsh/zshrc sources nix-daemon.sh
case ":$PATH:" in
  *":$HOME/.nix-profile/bin:"*) ;;
  *) export PATH="$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH" ;;
esac

# rustup's PATH hook — prepends ~/.cargo/bin if not already present
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
