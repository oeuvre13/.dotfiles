### Path

### Editing
set -o vi

export VISUAL=nvim
export EDITOR=nvim
export TERM="tmux-256color"

### History
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

### Plugin Manager: Antidote
source ~/.antidote/antidote.zsh
antidote load

### Catppuccin fzf
export FZF_DEFAULT_OPTS=" \
--color=bg+:#363A4F,bg:#24273A,spinner:#F4DBD6,hl:#ED8796 \
--color=fg:#CAD3F5,header:#ED8796,info:#C6A0F6,pointer:#F4DBD6 \
--color=marker:#B7BDF8,fg+:#CAD3F5,prompt:#C6A0F6,hl+:#ED8796 \
--color=selected-bg:#494D64 \
--color=border:#363A4F,label:#CAD3F5"

### nnn
# export NNN_OPTS="adeHi"
export NNN_TERMINAL="alacritty"
export NNN_PLUG="c:fzcd;o:fzopen"
export NNN_USE_EDITOR=1
export VISUAL=nvim
export EDITOR=nvim

### Tmuxifier
export PATH="$HOME/.tmux/plugins/tmuxifier/bin:$PATH"
eval "$(tmuxifier init -)"

### Path
export PATH="$HOME/External/openshift-client-linux:$PATH"

### Prompt
autoload -U promptinit && promptinit && prompt pure
autoload -U compinit && compinit

### Aliases
alias vim=nvim
alias t=tmux

alias tns="tmuxifier new-session"
alias tls="tmuxifier load-session"
alias tes="tmuxifier edit-session"
alias tmrls="tmuxifier ls"

alias la='ls -lathr'

alias gs="git status"
alias gp="git pull"
alias ga="git add"
alias gc="git commit -m"
alias gP="git push"

alias n="nnn -adeHi"

fastfetch

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/oeuvre/External/google-cloud-sdk/path.zsh.inc' ]; then . '/home/oeuvre/External/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/home/oeuvre/External/google-cloud-sdk/completion.zsh.inc' ]; then . '/home/oeuvre/External/google-cloud-sdk/completion.zsh.inc'; fi

### Key Shortcuts
# ---- Quick notes: Ctrl+N at the prompt (or run `qn` / `qn some name`) ----
qn() {
  local dir="$HOME/Documents/quick-notes"
  local name="$*"
  if [[ -z "$name" ]]; then
    read -r "name?Note name: " || return 1
  fi
  name="${name//\//-}"                       # "/" can't be in a filename
  [[ -z "${name// }" ]] && { echo "Cancelled (no name)."; return 1; }
  mkdir -p "$dir"
  local file="$dir/$(date +%Y%m%d)_${name// /-}.md"
  [[ -e "$file" ]] || printf '# %s\n\n' "$name" > "$file"   # don't overwrite an existing note
  nvim + "$file"                             # open with the cursor on the last line
}

_qn_widget() {
  BUFFER="qn"
  zle accept-line
}
zle -N _qn_widget
bindkey '^N' _qn_widget

# ---- Ctrl+F: pick a folder with fzf, cd into it, start tmux ----
_fcd_tmux() {
  local dir
  dir=$(fd -H -t d . "$HOME" \
          --exclude .git --exclude node_modules --exclude .cache \
        | fzf --prompt="cd > " --height=40% --reverse) \
    || { zle reset-prompt; return }          # Esc / Ctrl+C: do nothing

  if [[ -n "$TMUX" ]]; then
    BUFFER="cd ${(q)dir}"                    # already in tmux: just cd
  else
    BUFFER="cd ${(q)dir} && tmux"
  fi
  zle accept-line
}
zle -N _fcd_tmux
bindkey '^F' _fcd_tmux
