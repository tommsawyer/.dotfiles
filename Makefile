# paths are taken from wherever the repo is cloned
DOTFILES := $(CURDIR)
LAZYGIT_DIR := $(HOME)/Library/Application Support/lazygit
DELTA_CONFIG := $(DOTFILES)/files/git/delta.gitconfig

# on a fresh mac brew is not on PATH yet, and each recipe line is a new shell
BREW_PREFIX := $(shell [ "$$(uname -m)" = arm64 ] && echo /opt/homebrew || echo /usr/local)
export PATH := $(BREW_PREFIX)/bin:$(PATH)

# what `make symlinks` links and `make clean` removes: one "file in the repo|link" per line
define LINKS
files/zshrc|$(HOME)/.zshrc
files/hushlogin|$(HOME)/.hushlogin
files/tmux|$(HOME)/.config/tmux
files/nvim|$(HOME)/.config/nvim
files/kitty|$(HOME)/.config/kitty
files/bat|$(HOME)/.config/bat
files/theme|$(HOME)/.config/theme
files/theme/theme|$(HOME)/.local/bin/theme
files/zsh-patina/gruvbox-material-dark.toml|$(HOME)/.config/zsh-patina/gruvbox-material-dark.toml
files/zsh-patina/gruvbox-material-light.toml|$(HOME)/.config/zsh-patina/gruvbox-material-light.toml
files/lazygit/config.yml|$(LAZYGIT_DIR)/config.yml
files/lazygit/theme-dark.yml|$(LAZYGIT_DIR)/theme-dark.yml
files/lazygit/theme-light.yml|$(LAZYGIT_DIR)/theme-light.yml
files/lazygit/lgedit|$(HOME)/.local/bin/lgedit
files/claude/settings.json|$(HOME)/.claude/settings.json
endef
export LINKS

# what nvim prints of the palette of its theme, for `check` to compare it with files/theme/colours:
# a "dark|light name #rrggbb" a line. It reaches nvim through the environment, a recipe line
# cannot hold a text of several lines
define PLUGIN_PALETTE
local config = vim.fn['gruvbox_material#get_configuration']()
for _, background in ipairs({ 'dark', 'light' }) do
	vim.o.background = background
	local palette = vim.fn['gruvbox_material#get_palette'](config.background, config.foreground, config.colors_override)
	for name, colour in pairs(palette) do
		print(background .. ' ' .. name .. ' ' .. colour[1])
	end
end
endef
export PLUGIN_PALETTE

install: homebrew brew npm symlinks terminfo spell bookokrat tock

homebrew:
	@command -v brew >/dev/null 2>&1 || \
		NONINTERACTIVE=1 /bin/bash -c "$$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew:
	brew bundle --file="$(DOTFILES)/files/Brewfile"

# into ~/.local, not the global npm prefix: that one may be root-owned (EACCES)
npm:
	npm install -g --prefix "$(HOME)/.local" @olrtg/emmet-language-server

symlinks:
	mkdir -p "$(HOME)/.config" "$(HOME)/.local/bin" "$(HOME)/.claude" "$(HOME)/.config/zsh-patina" "$(LAZYGIT_DIR)"
	@# a real file in the way is moved to *.backup
	@printf '%s\n' "$$LINKS" | while IFS='|' read -r src dst; do \
		if [ -e "$$dst" ] && [ ! -L "$$dst" ]; then mv "$$dst" "$$dst.backup" && echo "backed up $$dst"; fi; \
		ln -sfn "$(DOTFILES)/$$src" "$$dst" && echo "$$dst -> $$src"; \
	done
	@# zsh-patina: its config points at the current palette's theme file, `theme` seds the line
	@[ -f "$(HOME)/.config/zsh-patina/config.toml" ] || \
		printf '[highlighting]\ntheme = "file:~/.config/zsh-patina/gruvbox-material-dark.toml"\n' \
		>"$(HOME)/.config/zsh-patina/config.toml"
	bat cache --build
	git config --global --get-all include.path | grep -qxF "$(DELTA_CONFIG)" || \
		git config --global --add include.path "$(DELTA_CONFIG)"

# the system tic: ~/.terminfo is read by the system ncurses too, and brew's tic writes a format it may not read
terminfo:
	/usr/bin/tic -x -o "$(HOME)/.terminfo" "$(DOTFILES)/files/tmux/tmux-256color.terminfo"

# bookokrat writes its config.yaml itself, so not a link: the gruvbox-material themes go in place of
# its custom_themes section (to the end of the file) and theme: is set to the current one
BOOKOKRAT_CONFIG := $(HOME)/.config/bookokrat/config.yaml
bookokrat:
	mkdir -p "$(dir $(BOOKOKRAT_CONFIG))"
	@[ -f "$(BOOKOKRAT_CONFIG)" ] || printf 'version: 3\ntheme: ""\n' >"$(BOOKOKRAT_CONFIG)"
	@# the section runs to the next top-level key; blank lines at the end are dropped and the
	@# header comment of themes.yaml is not copied, so that a second run changes nothing
	@. files/theme/env.sh && { \
		awk '/^custom_themes:/ { skip = 1; next } skip && /^[^ \t#]/ { skip = 0 } skip { next } \
			/^$$/ { blank++; next } { for (; blank; blank--) print ""; print }' "$(BOOKOKRAT_CONFIG)" | \
			sed "s/^theme: .*/theme: \"$$thm_bookokrat\"/"; \
		echo; sed '/^#/d' files/bookokrat/themes.yaml; \
	} >"$(BOOKOKRAT_CONFIG).tmp" && mv "$(BOOKOKRAT_CONFIG).tmp" "$(BOOKOKRAT_CONFIG)"

# tock writes its tock.yaml itself, so not a link: only these keys are set in it, the activity log
# next to the teamlead notes and the tag colour of the current theme (`theme` switches it, the other
# colours come from env.sh); last_update_check goes, updates come from brew
TOCK_CONFIG := $(HOME)/.config/tock/tock.yaml
TOCK_FILE := $(HOME)/Documents/teamlead/stats/stats.txt
tock:
	mkdir -p "$(dir $(TOCK_CONFIG))" "$(dir $(TOCK_FILE))"
	@. files/theme/env.sh && ruby -ryaml -e 'f, path, tag = ARGV; \
		c = (File.exist?(f) && YAML.unsafe_load_file(f)) || {}; c.delete("last_update_check"); \
		c.merge!("check_updates" => false, "time_format" => "24", "weekly_target" => "40h"); \
		(c["file"] ||= {})["path"] = path; (c["theme"] ||= {})["tag"] = tag; \
		File.write(f, c.to_yaml.delete_prefix("---\n"))' "$(TOCK_CONFIG)" "$(TOCK_FILE)" "$$thm_green"

spell:
	mkdir -p "$(HOME)/.local/share/nvim/site/spell"
	cd "$(HOME)/.local/share/nvim/site/spell" && for f in ru.utf-8.spl ru.utf-8.sug; do \
		[ -f $$f ] || curl -fsSLO https://ftp.nluug.nl/pub/vim/runtime/spell/$$f; \
	done

nvim-sync:
	nvim --headless "+Lazy! sync" +qa

# the palette of every tool from the table in files/theme/colours (theme/build writes the files,
# they are in the repo). bat reads its themes from a cache, so that is rebuilt too
theme:
	files/theme/build
	bat cache --build

# fast sanity checks for the configs, run after changing them
check:
	@echo "zsh"; zsh -n files/zshrc
	@# a throwaway server: -n only parses and misses unknown options
	@echo "tmux"; tmux -L dotfiles-check -f /dev/null new-session -d \; source-file files/tmux/tmux.conf; \
		rc=$$?; tmux -L dotfiles-check kill-server 2>/dev/null; exit $$rc
	@echo "sh"; shellcheck -x files/tmux/*.sh files/theme/theme files/theme/env.sh files/theme/build \
		files/theme/palette-dark.sh files/theme/palette-light.sh files/lazygit/lgedit
	@echo "yaml"; ruby -ryaml -e 'ARGV.each { |f| YAML.load_file(f, aliases: true) }' \
		files/lazygit/config.yml files/lazygit/theme-dark.yml files/lazygit/theme-light.yml \
		files/bookokrat/themes.yaml
	@echo "json"; jq empty files/claude/settings.json
	@# load_config only warns about unknown keys, so any output is a failure
	@echo "kitty"; out=$$(kitty +runpy 'import sys; from kitty.config import load_config; \
		load_config(sys.argv[-1])' files/kitty/kitty.conf 2>&1); [ -z "$$out" ] || { echo "$$out"; exit 1; }
	@echo "lua"; lua-language-server --check="$(DOTFILES)/files/nvim" --configpath="$(DOTFILES)/.luarc.json" \
		--checklevel=Warning >/dev/null || { echo "run it without >/dev/null to see the problems"; exit 1; }
	@# goes through ~/.config/nvim, so needs `make symlinks`; startup errors are printed, silenced ones are not
	@echo "nvim"; out=$$(nvim --headless +qa 2>&1); [ -z "$$out" ] || { echo "$$out"; exit 1; }
	@# the generated palettes are what the table gives; and its palette rows are what the theme of
	@# nvim has (nvim again, so it needs `make symlinks` too). A difference: run `make theme`
	@echo "theme"; files/theme/build --check && \
		{ nvim --headless '+lua assert(load(vim.env.PLUGIN_PALETTE))()' +qa 2>&1 | files/theme/build --plugin; }
	@echo "all good"

# lua_ls has no formatting cli: open each file in nvim and save it, conform formats through lua_ls
fmt:
	@nvim --headless +'lua for _, f in ipairs(vim.fn.globpath("files/nvim", "**/*.lua", false, true)) do \
		vim.cmd.edit(f); \
		assert(vim.wait(10000, function() return #vim.lsp.get_clients({ bufnr = 0, name = "lua_ls" }) > 0 end), "lua_ls did not attach"); \
		vim.cmd("silent write") end' +qa

clean:
	@printf '%s\n' "$$LINKS" | while IFS='|' read -r _ dst; do [ ! -L "$$dst" ] || rm "$$dst"; done
	-git config --global --fixed-value --unset-all include.path "$(DELTA_CONFIG)"

.PHONY: install homebrew brew npm symlinks terminfo spell bookokrat tock nvim-sync theme check fmt clean
