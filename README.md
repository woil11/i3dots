# i3dots

Мои дотфайлы для Artix Linux: i3wm + polybar + picom + kitty + rofi + dunst + zsh (oh-my-zsh + powerlevel10k).

## Установка

```bash
git clone https://github.com/<user>/i3dots.git ~/dotfiles
cd ~/dotfiles
./install.sh --dry-run   # посмотреть, что будет сделано
./install.sh             # установить (существующие конфиги уйдут в ~/.dotfiles-backup-*)
./install.sh --deps      # опционально: доставить пакеты через pacman
```

Скрипт создаёт симлинки из `~/dotfiles` в `$HOME` (`~/.config/*`, `~/.zshrc`, `~/.zshenv`, `~/.local/bin/*`, обои в `~/wallpapers/`). Старые файлы не удаляются, а переносятся в `~/.dotfiles-backup-<дата>`.

## Состав

- `.config/i3` — конфиг i3wm
- `.config/polybar` — панель и скрипты
- `.config/picom` — композитор
- `.config/kitty` — терминал (kitty)
- `.config/rofi` — лаунчер, powermenu, темы
- `.config/dunst` — уведомления
- `.config/btop`, `.config/fastfetch`, `.config/cava`, `.config/eww`, `.config/gowall` — прочий рис
- `.config/gtk-3.0`, `.config/gtk-4.0`, `.gtkrc-2.0` — GTK-темы
- `.zshrc`, `.zshenv`, `.p10k.zsh` — zsh
- `.xinitrc`, `.Xresources`, `.fehbg` — X-сессия
- `.local/bin/` — `apply-theme`, `lavat-start`, `sc-lyrics`
- `wallpapers/` — обои

## Секреты

`RUSAPIX_API_KEY` вырезан из `.zshenv`/`.zshrc` и читается из окружения:

```sh
export RUSAPIX_API_KEY="ваш_ключ"   # добавьте в ~/.config/secrets или ~/.zshenv.local
```
