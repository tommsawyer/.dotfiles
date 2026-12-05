After changing any config, run `make check` and fix what it reports before calling the change done. After changing Lua, run `make fmt` first (formats it through lua_ls, the same as saving in nvim).

Each tool keeps its colours in its own hand-written files, dark and light side by side (`files/kitty/theme-*.conf`, `files/tmux/theme-*.conf`, `files/theme/palette-*.sh` for the shell, `files/lazygit/theme-*.yml`, `files/git/delta-themes.gitconfig`, `files/bat/themes/theme-*.tmTheme`, `files/zsh-patina/theme-*.toml`, `files/bookokrat/themes.yaml`) — there is no generator. Change a colour where it is used, in both variants, then run `make theme`. nvim takes only its diff shades and the picker backdrop from `lua/theme/colours.lua`; the rest of its colours come from its colorscheme (`plugin/colorscheme.lua`).

# Git

- Always use Conventional Commits for commit messages (`feat:`, `fix:`, `chore:`, `refactor:`, `docs:`, … with an optional scope, e.g. `fix(nvim): …`).
- Commit and push straight to `master`, no branches or pull requests. Run `git pull --ff-only` before committing.
- Never commit or push on your own: when a change is done, show the diff and wait for the human to review it and explicitly say to commit.
