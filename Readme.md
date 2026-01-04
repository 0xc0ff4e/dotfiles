## install

install GNU stow.


`stow i3 . `


```bash
git clone <> ~/.dotfiles
cd ~/.dotfiles
for p in $(ls .);do
  stow $p .
done
```

reload i3.
