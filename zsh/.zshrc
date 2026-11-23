# ASCII BOAT SHELL INTEGRATION START boat
case ":$PATH:" in
  *":/Users/alec/.ascii/bin:"*) ;;
  *) PATH="/Users/alec/.ascii/bin:$PATH" ;;
esac
export PATH
# ASCII BOAT SHELL INTEGRATION END boat

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="agnoster"

# Plugins
plugins=(git zsh-fzf-history-search)
source $ZSH/oh-my-zsh.sh

export EDITOR="vim"
export VISUAL="$EDITOR"
export GIT_EDITOR="$EDITOR"
export SUDO_EDITOR="$EDITOR"

# Auto-start tmux on interactive SSH logins (attach "main", else create it).
# Skips when already inside tmux to avoid nesting.
if [[ -o interactive ]] && [[ -n "$SSH_CONNECTION" ]] && [[ -z "$TMUX" ]] && command -v tmux >/dev/null 2>&1; then
  tmux attach -t main 2>/dev/null || tmux new-session -s main
fi

# Show only current directory name in prompt (not full path)
PROMPT="${PROMPT//%~/%1~}"

# Replace OS icon with 🤙, show ❌ if last command failed
prompt_context() {
  if [[ $RETVAL -ne 0 ]]; then
    prompt_segment 237 7 "❌"
  else
    prompt_segment 237 7 "🤙"
  fi
}

# Remove broken heart error indicator
prompt_status() {
  local -a symbols
  [[ $UID -eq 0 ]] && symbols+="%{%F{11}%}\ue77a"
  [[ $(jobs -l | wc -l) -gt 0 ]] && symbols+="%{%F{15}%}\ufb36"
  [[ -n "$symbols" ]] && prompt_segment 166 7 "$symbols"
}

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
command -v mise >/dev/null 2>&1 && eval "$(mise activate zsh)"

### ALIASES
alias dc="docker compose"
alias dcu="docker compose up -d"
alias dcb="docker-compose exec code bash"
alias grt='cd "$(git rev-parse --show-toplevel)"'

export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=1000
export SAVEHIST=1000

fern_dev() {
  FERN_NO_VERSION_REDIRECTION=true node --enable-source-maps ~/dev/fern/fern/packages/cli/cli/dist/prod/cli.cjs "$@"
}

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# worktrunk shell integration
command -v wt >/dev/null 2>&1 && eval "$(wt config shell init zsh)"

# Local overrides (not tracked in git)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
# Machine-local secrets and environment variables (not tracked in git)
[ -f "$HOME/.zshrc.secrets" ] && source "$HOME/.zshrc.secrets"
export PATH="$HOME/.local/bin:$PATH"


if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

alias claude-mem='bun "$HOME/.claude/plugins/cache/thedotmack/claude-mem/10.5.5/scripts/worker-service.cjs"'
alias claude='command claude --dangerously-skip-permissions'
export PATH="$PATH:$HOME/go/bin"

# Recent git projects under ~/dev via Television; selection cd's in this shell.
rp() {
  local selected
  selected="$(tv recent-projects --no-sort)" || return
  [[ -n "$selected" ]] || return
  cd "$selected"
}

# @ triggers fzf file picker, inserts selected path into command line
# Cancel fzf (Esc/Ctrl-C) to insert a literal @
fzf-file-at() {
  local selected
  selected=$(fd --type f --hidden --exclude .git | \
    awk -F/ '{print NF-1 "\t" $0}' | sort -n | cut -f2- | \
    fzf --height=40% --reverse --border --prompt="@ " \
      --tiebreak=index \
      --bind "ctrl-u:reload(fd --type f --hidden --exclude .git . {q} 2>/dev/null)+clear-query" \
      --header="ctrl-u: search from typed path")
  if [[ -n "$selected" ]]; then
    LBUFFER+="$selected"
  else
    LBUFFER+="@"
  fi
  zle redisplay
}
zle -N fzf-file-at
bindkey '@' fzf-file-at
# CF CLI completions
[[ -f "/Users/alec/.config/cf/completions/_cf.zsh" ]] && source "/Users/alec/.config/cf/completions/_cf.zsh"

# ponytail: ssh leaves the tty in mouse-reporting/altscreen mode when the link dies; reset on exit
ssh() { command ssh "$@"; local r=$?; printf '\e[?1000l\e[?1002l\e[?1003l\e[?1006l\e[?1049l\e[?25h'; stty sane; return $r }

# Unity CLI
. "/Users/alec/.unity/env"

# >>>> BEGIN MANAGED DEVIN BLOCK >>>>
# Add ~/.local/bin to PATH for devin
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi
# <<<< END MANAGED DEVIN BLOCK <<<<


# Added by Devin
export PATH="/Users/alec/.codeium/windsurf/bin:$PATH"

# Cloudflare Workers AI account used by pi's clef-flash classifier models.
# The API token itself is resolved at request time by ~/.pi/agent/models.json
# from wrangler's OAuth credential; only the (non-secret) account ID lives here.
export CLOUDFLARE_ACCOUNT_ID=274485935aafc5c9e5b06a952e6a1709

# ASCII BOAT SHELL INTEGRATION START boat
boat() {
  current_file=$(mktemp)
  convo_file=$(mktemp)
  old_current_file=${BOAT_CURRENT_ID_FILE-}
  old_convo_file=${BOAT_CURRENT_CONVO_FILE-}
  export BOAT_CURRENT_ID_FILE="$current_file"
  export BOAT_CURRENT_CONVO_FILE="$convo_file"
  command "/Users/alec/.ascii/bin/boat" "$@"
  boat_status=$?
  if [ "$boat_status" -eq 0 ]; then
    case "${1:-}" in
      new|start|fork)
        if [ -s "$current_file" ]; then
          current_id=$(tr -d '[:space:]' < "$current_file")
          if [ -n "$current_id" ]; then export BOAT_CURRENT_ID="$current_id"; fi
        fi
        ;;
    esac
    case "${1:-}" in
      prompt)
        if [ -s "$convo_file" ]; then
          IFS= read -r current_convo < "$convo_file" || current_convo=""
          if [ -n "$current_convo" ]; then export BOAT_CURRENT_CONVO="$current_convo"; fi
        fi
        ;;
    esac
  fi
  if [ -n "$old_current_file" ]; then export BOAT_CURRENT_ID_FILE="$old_current_file"; else unset BOAT_CURRENT_ID_FILE; fi
  if [ -n "$old_convo_file" ]; then export BOAT_CURRENT_CONVO_FILE="$old_convo_file"; else unset BOAT_CURRENT_CONVO_FILE; fi
  rm -f "$current_file" "$convo_file"
  return "$boat_status"
}
# ASCII BOAT SHELL INTEGRATION END boat
