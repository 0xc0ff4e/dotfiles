# dotfiles
Version Control for some config files

# Overview 

- Terminal Emulator: MATE (default on Parrot OS) \
  Note: id like to use alacritty but my vm freezes with gpu accelerated terminal emulators.
- Shell: zsh + ohmyzsh
- Muxer: Zellij
- Terminal Editor: Helix
- File Editor: Yazi

## what it looks like:
no htb context set: 
<img width="1366" height="590" alt="image" src="https://github.com/user-attachments/assets/a427823f-6200-4ae8-bc62-0f58f9716b44" />
with htb context set:
<img width="1500" height="590" alt="image" src="https://github.com/user-attachments/assets/55d3dd85-2b36-4563-9ddf-654973658a47" />
just an example how you could organize stuff: 
<img width="1903" height="1022" alt="image" src="https://github.com/user-attachments/assets/63f6ccee-e7e8-486f-a4b0-fead4992b7bb" />
and an example of floating panes with file explorer and a minimalist clipboard history.
<img width="1903" height="1022" alt="image" src="https://github.com/user-attachments/assets/88504eaf-c488-4366-9a08-a327fe524061" />


## MATE Terminal Configuration
Load Profile including ColorTheme (Catpuccin Mocha) from mate-terminal-profile.ini
> dconf dump /org/mate/terminal/ > mate-settings.ini~
> dconf load /org/mate/terminal/ < mate-terminal/mate-settings-backup.ini
<img width="449" height="359" alt="image" src="https://github.com/user-attachments/assets/188c2d31-1798-41f4-8cfe-b6e9d1770a3c" />

For other terminal emulators get theme from here: https://catppuccin.com/ports/


## Shell
  - zshplugins=( git [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting
) )
  - [powerlevel10k](https://github.com/romkatv/powerlevel10k?tab=readme-ov-file#getting-started
) for nicer prompt ( [MesloLG NerdFont](https://www.nerdfonts.com/font-downloads) )   
  - [batcat](https://github.com/sharkdp/bat) 
  - few custom aliases.

> use `omz reload` instead of `source ~/.zshrc` 


## Muxer 
plugins:
  - [zjstatus](https://github.com/dj95/zjstatus)

> you might want to change plugin location from github to a local copy in config.

## Helix
for python LanguagseServer
  - uv tool install ruff 
  - uv tool install ty


### Quick Cheatsheet
```
https://docs.helix-editor.com/keymap.html

Modes: Normal (esc), Select (v), Insert (i a o ), goto (g), match (m)
Menus: 
  Space (pickers), 
  " (clipboard registers), system=+, primary=*, .=currentselection b,c,d,e=custom register
  CommandPalette: Space + ?
  Left|Right Bracket: LSP jump code
  ctrl-w: Window
  z/Z: View/ sticky View

Move: 
  hjkl, left down up right
  gh, pos1
  gl end
  ctrl + i|o|s jumplist

select (v): 
  w|e word (end of word)
  b word backword
  W,E,B
  xX line
  s regex selection
  

Actions:
  d delete
  c change
  r replace
  uU undo/redo
  y yank/copy
  p Paste
  / search fwd
  ? search backward
```
