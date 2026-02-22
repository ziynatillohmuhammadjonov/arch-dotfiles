# --- PLAGINLAR ---
# Arch Linux'da bularni o'rnatganmiz: pacman -S zsh-autosuggestions zsh-syntax-highlighting
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null

bindkey '^ ' autosuggest-accept # Ctrl + Space - avtomatik to'ldirishi taklfni

# --- GRUVBOX RANG PALITRASI ---
# 214: Gruvbox Orange (Git branch)
# 142: Gruvbox Green (Username/Host)
# 223: Gruvbox Light Beige (Path)
# 108: Gruvbox Aqua (Separator)
# 208: Gruvbox Dark Orange (Arrow)

# Git branch ko'rinishi (Gruvbox Orange)
autoload -Uz vcs_info
precmd() { vcs_info; }
zstyle ':vcs_info:git:*' formats '%F{214} %b%f '

# Prompt sozlamasi
setopt prompt_subst
# [user@host] -> ~/path (branch) ❯
PROMPT='%F{142}%n%f%F{108}@%f%F{142}%m%f %F{108}in%f %F{223}%~%f ${vcs_info_msg_0_}%F{208}❯%f '

# Autosuggestions rangi (Gruvbox Grey)
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=243"

# Syntax Highlighting ranglarini Gruvbox-ga moslash
ZSH_HIGHLIGHT_STYLES[command]='fg=142,bold'       # Buyruqlar - Yashil
ZSH_HIGHLIGHT_STYLES[alias]='fg=108,bold'         # Aliaslar - Aqua
ZSH_HIGHLIGHT_STYLES[path]='fg=223'               # Yo'llar - Beige
ZSH_HIGHLIGHT_STYLES[bracket]='fg=208'            # Qavslar - Orange

# --- ALIASLAR (Qisqartmalar) ---
# Tizim va Dasturlar
alias nv='nvim'
alias lg='lazygit'
alias th='thorium-browser'
alias rb='sudo reboot'
alias update='sudo pacman -Syu'

# DevOps va Docker (kelajak uchun)
alias d='docker'
alias dc='docker-compose'

# Loyihalar (Sizning papkalaringizga moslab)
# alias kornet='cd /mnt/data/kornet.uz'
# alias taxi='cd /mnt/data/taxi-mvp'

# --- SOZLAMALAR ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt sharehistory # Hamma terminal oynalarida tarix bir xil bo'ladi

# Vi-mode (Terminalda ham nvim tugmalari ishlashi uchun)
bindkey -v
export KEYTIMEOUT=1

# --- AVTOMATIK LS ---
# Papkaga kirganda avtomatik ichidagilarni ko'rsatish
function chpwd() {
    emulate -L zsh
    ls -F --color=auto # Faqat fayl nomlarini ko'rsatish
    # ls -lh --color=auto # Batafsil (razmerlari bilan) ko'rishni xohlasangiz buni ishlating
}

# Laravel Artisan
alias art="php artisan"
alias aserv="php artisan serve"
alias amig="php artisan migrate"
alias ams="php artisan migrate:fresh --seed"
alias atk="php artisan tinker"
alias acc="php artisan cache:clear"
alias arl="php artisan route:list"

# Yarn
alias y="yarn"
alias ya="yarn add" 
alias yd="yarn dev"
alias yb="yarn build"
alias ys="yarn start"

# PNPM
alias p="pnpm"
alias pi="pnpm install"
alias pa="pnpm add"
alias pd="pnpm dev"
alias pb="pnpm build"

# NPM (agar kerak bo'lib qolsa)
alias ni="npm install"
alias ns="npm start"
alias nd="npm run dev"

alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias gpl="git pull"

alias ta='tmux attach -t'
alias tn='tmux new -s'
alias tl='tmux ls'
