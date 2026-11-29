# shellcheck shell=sh disable=SC2034 # thm_* are for the scripts that source this
# The current theme, dark or light: what `theme light|dark` wrote to ~/.local/state/theme, dark
# without it. Sets its palette (thm_*, a row of theme/colours each, for the zsh prompt and the
# fzf pickers) and exports what makes bat, delta, lazygit, fzf, tock and eza follow it.
# Sourced by zshrc (again at a prompt after a switch), the tmux pickers and `theme`, which also
# copies the exports into the tmux environment for its popups.
# Lives in ~/.config/theme (the whole folder is linked by `make symlinks`).

THEME=$(cat "${XDG_STATE_HOME:-$HOME/.local/state}/theme" 2>/dev/null || :)
[ "$THEME" = light ] || THEME=dark

# thm_*: the palette of the current one, a row of the colours as thm_<name>, from palette-dark.sh
# or palette-light.sh next to this file (theme/build writes them, like the palette of every
# tool). thm_scheme is the name of the current one: the stem of the files of the theme of every
# tool (the theme of bat, the feature of delta, the scheme of bookokrat). Sourced by its
# ~/.config path: the Makefile sources this file as files/theme/env.sh
# shellcheck source=files/theme/palette-dark.sh
. "$HOME/.config/theme/palette-$THEME.sh"

# bat: its --theme-light / --theme-dark (bat/config); delta: a feature of delta.gitconfig
export THEME BAT_THEME="$THEME" DELTA_FEATURES="$thm_scheme"
# lazygit: config.yml and over it the theme of the current one, generated too
export LG_CONFIG_FILE="$HOME/Library/Application Support/lazygit/config.yml,$HOME/Library/Application Support/lazygit/theme-$THEME.yml"
# ${thm_text}:regular in braces: zsh reads $thm_text:r as the :r modifier
export FZF_DEFAULT_OPTS="--layout=reverse --info=inline-right --highlight-line \
  --color=fg:$thm_text,bg:$thm_background,hl:$thm_primary,fg+:$thm_text,bg+:$thm_selection,hl+:$thm_info \
  --color=info:$thm_accent,prompt:$thm_secondary,pointer:$thm_orange,marker:$thm_green,spinner:$thm_secondary \
  --color=header:$thm_info,border:$thm_faint,gutter:$thm_background,separator:$thm_faint,footer:$thm_muted \
  --color=scrollbar:$thm_faint,query:${thm_text}:regular"

# tock (its own names for the roles: highlight is durations, secondary is today in the calendar);
# the tag colour has no env var, `theme` writes it to tock.yaml
export TOCK_THEME_NAME=custom TOCK_COLOR_PRIMARY="$thm_tock_primary" TOCK_COLOR_SECONDARY="$thm_tock_secondary" \
  TOCK_COLOR_TEXT="$thm_tock_text" TOCK_COLOR_SUBTEXT="$thm_muted" TOCK_COLOR_FAINT="$thm_faint" \
  TOCK_COLOR_HIGHLIGHT="$thm_accent"

# thm_sgr "#7DAEA3" -> 38;2;125;174;163: the SGR codes of the palette colours given, several
# space-separated and nothing after the last (thm_ansi puts it straight into \033[...m, a space
# before the m makes it an unknown sequence); builtins only, it runs at every shell start.
# thm_ansi: the escape for text in the colour
thm_sgr() {
  sep=
  for c in "$@"; do
    c=${c#\#}
    printf '%s38;2;%d;%d;%d' "$sep" "0x${c%????}" "$(( (0x$c & 0xff00) >> 8 ))" "0x${c#????}"
    sep=' '
  done
}
thm_ansi() { printf '\033[%sm' "$(thm_sgr "$1")"; }

# eza (ls): EZA_COLORS takes SGR codes, not colours. Names in the palette: folders bold blue,
# symlinks and music cyan, executables and documents green, broken links, archives and sockets
# red, pipes and devices yellow, code, build and key files yellow, images and video purple, temp
# and compiled files faint. The columns muted, but the group/world-writable and setuid/setgid
# bits in red; punctuation (the -> of a link, dashes) faint too. What is left out keeps eza's
# defaults, the terminal's 16 colours (kitty's are this palette). eza_colors(5)
# The colours in braces: zsh reads $blue:ln as the :l modifier
read -r blue cyan yellow purple green red faint muted <<EOF
$(thm_sgr "$thm_blue" "$thm_cyan" "$thm_yellow" "$thm_purple" "$thm_green" "$thm_red" "$thm_faint" "$thm_muted")
EOF
export EZA_COLORS="di=1;${blue}:ln=${cyan}:ex=${green}:or=${red}:pi=${yellow}:so=${red}:bd=${yellow}:\
cd=${yellow}:im=${purple}:vi=${purple}:mu=${cyan}:lo=${cyan}:co=${red}:do=${green}:cr=${yellow}:\
bu=${yellow}:sc=${yellow}:tm=${faint}:cm=${faint}:\
ur=${muted}:uw=${muted}:ux=${muted}:ue=${muted}:gr=${muted}:gx=${muted}:tr=${muted}:tx=${muted}:\
gw=${red}:tw=${red}:su=${red}:sf=${red}:xa=${faint}:\
sn=${muted}:sb=${muted}:uu=${muted}:uR=${muted}:un=${muted}:gu=${muted}:gR=${muted}:gn=${muted}:\
lc=${muted}:lm=${muted}:da=${muted}:in=${muted}:bl=${muted}:oc=${muted}:xx=${faint}"
