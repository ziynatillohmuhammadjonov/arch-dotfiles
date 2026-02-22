🚀 Ziynatilloh's Dotfiles (Arch Linux + Hyprland)
Ushbu repozitoriyada mening shaxsiy ish muhitim, terminal sozlamalarim va DevOps/Front-end loyihalar uchun optimallashtirilgan konfiguratsiyalarim jamlangan.

🎨 Mavzu (Theme): Gruvbox Dark
🛠 Tizim komponentlari
WM: Hyprland

Terminal: Alacritty

Shell: Zsh (with Autosuggestions & Syntax Highlighting)

Editor: Neovim (LazyVim based)

Multiplexer: Tmux

Panel: Waybar

Launcher: Wofi

📦 O'rnatishdan oldin (Prerequisites)
Tizimda quyidagi asosiy paketlar o'rnatilgan bo'lishi shart:

Bash

# Asosiy paketlar
sudo pacman -S hyprland alacritty nvim tmux zsh stow waybar wofi base-devel git thorium-browser

# Zsh plaginlari
sudo pacman -S zsh-autosuggestions zsh-syntax-highlighting

# Shriftlar (Ikonkalar to'g'ri chiqishi uchun)
sudo pacman -S ttf-jetbrains-mono-nerd
🚀 O'rnatish qo'llanmasi (Installation)
1. Repozitoriyani yuklab olish
Bash

cd ~
git clone https://github.com/Ziynatilloh/dotfiles.git
cd dotfiles
2. Konfiguratsiyalarni ulash (GNU Stow)
stow yordamida fayllarni o'z joyiga bog'laymiz. Eslatma: Agar tizimda bu fayllar mavjud bo'lsa, ularni avval o'chirib tashlang (rm -rf ~/.config/hypr kabi).

Bash

stow zsh
stow tmux
stow alacritty
stow hypr
stow nvim
stow waybar
stow wofi
3. Tmux Plugin Manager (TPM) o'rnatish
Tmux sozlamalari to'liq ishlashi uchun plugin menejeri kerak:

TPM-ni yuklab olish:

Bash

git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
Tmux-ni ochish: tmux

Plaginlarni o'rnatish: Terminal ichida Prefix (Ctrl + a) va keyin I (katta i) tugmasini bosing.

⌨️ Foydali buyruqlar va Hotkeys
Hyprland
Super + T - Alacritty Terminal

Super + Space - Wofi (Dasturlar menyusi)

Super + Q - Oynani yopish

Super + M - Hyprland-dan chiqish

Caps Lock - Ctrl vazifasini bajaradi

Tmux
Prefix = Ctrl + a

Prefix + | - Vertikal bo'lish

Prefix + - - Gorizontal bo'lish

Alt + hjkl - Panellar orasida harakatlanish (Nvim kabi)

Zsh Aliaslar
nv - Neovim

lg - Lazygit

art - PHP Artisan (Laravel)

y, p - Yarn / PNPM

pj - /mnt/data/projects papkasiga sakrash

📂 Papka strukturasi
Plaintext

~/dotfiles/
├── alacritty/      # Terminal sozlamalari
├── hypr/           # Hyprland config
├── nvim/           # Neovim (LazyVim)
├── tmux/           # Tmux session manager
├── waybar/         # Status bar
├── wofi/           # App launcher
└── zsh/            # Shell aliaslar va prompt
📝 Muhim eslatma
Agar biror narsa ishlamay qolsa, avval stow -D [folder] qilib bog'lamani uzing va qaytadan stow [folder] qiling. Har doim source ~/.zshrc buyrug'i bilan terminalni yangilab turing.
