A colour goes in no file but `files/theme/colours`: change it there and run `make theme`, which rewrites the generated palettes of the tools — never edit those by hand. nvim takes only its diff shades and the picker backdrop from the table; the rest of its colours come from its colorscheme (`plugin/colorscheme.lua`).

# Plugins

Patching plugins or their internals (monkey-patches, forks, edits to their sources, or restyling their windows at runtime) only with explicit permission from the human — ask first.
