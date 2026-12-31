STOW := stow -t $(HOME) --no-folding

.PHONY: simulate bootstrap system stow unstow theme
.NOTPARALLEL:

simulate:
	$(STOW) -nvR home

bootstrap: system stow theme

system:
	cd system && find etc -type f -exec sudo install -Dm644 -v {} /{} \;
	sudo usermod -aG keyd $(USER)
	sudo systemctl daemon-reload
	sudo systemctl enable --now keyd.service scx_loader.service

stow:
	$(STOW) -R home

unstow:
	$(STOW) -D home

theme:
	gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
	gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
	gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
	gsettings set org.gnome.desktop.interface font-name 'Adwaita Sans 11'
	gsettings set org.gnome.desktop.interface cursor-theme 'capitaine-cursors-light'
	gsettings set org.gnome.desktop.interface cursor-size 32
