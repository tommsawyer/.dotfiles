Each tool keeps its colours in its own hand-written files, dark and light side by side (`files/kitty/theme-*.conf`, `files/tmux/theme-*.conf`, `files/theme/palette-*.sh` for the shell, `files/lazygit/theme-*.yml`, `files/git/delta-themes.gitconfig`, `files/bat/themes/theme-*.tmTheme`, `files/zsh-patina/theme-*.toml`, `files/bookokrat/themes.yaml`) — there is no generator. Change a colour where it is used, in both variants, then run `make theme`. nvim takes only its diff shades and the picker backdrop from `lua/theme/colours.lua`; the rest of its colours come from its colorscheme (`plugin/colorscheme.lua`).

# Plugins

Patching plugins or their internals (monkey-patches, forks, edits to their sources, or restyling their windows at runtime) only with explicit permission from the human — ask first.
