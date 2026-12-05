# The dark palette of the shell, a colour as thm_<name>: for env.sh, which sources the file of
# the current theme (the zsh prompt, the fzf pickers, the exports of tock and eza); the light
# one in palette-light.sh, the same names in the same order
# shellcheck shell=sh disable=SC2034
thm_scheme=theme-dark
thm_background="#1d2021"
thm_text="#d4be98"
thm_faint="#7c6f64" # separators in the prompt, the border of fzf
thm_muted="#928374" # the branch in the prompt, the columns of eza
thm_red="#ea6962"
thm_orange="#e78a4e" # the pointer of fzf
thm_yellow="#d8a657"
thm_green="#a9b665" # the marker of fzf; the tag of tock (`theme` writes it to tock.yaml)
thm_cyan="#89b482"
thm_blue="#7daea3"
thm_purple="#d3869b"
thm_selection="#3c3836" # the selected row of fzf
thm_primary="#7daea3" # the path in the prompt, the match in fzf
thm_secondary="#d3869b" # the char of the prompt, the prompt of fzf
thm_accent="#d8a657" # the info line of fzf, the durations of tock
thm_info="#89b482" # the k8s context in the prompt, the header of fzf
thm_warning="#d8a657" # a slow command, an agent waiting
thm_success="#a9b665" # a finished agent
thm_error="#ea6962" # the exit code in the prompt
# tock draws today / the selected day in its text colour on red / blue: the text of the theme
# on its accents is 1.4 - 1.7:1, so accents of its own, deeper in dark and softer in light, and
# a text colour with ~3:1 both on them and on the background
thm_tock_primary="#35756d"
thm_tock_secondary="#b5453f"
thm_tock_text="#d4be98"
