# The dark palette of the shell, a colour as thm_<name>: for env.sh, which sources the file of
# the current theme (the zsh prompt, the fzf pickers, the exports of tock and eza); the light
# one in palette-light.sh, the same names in the same order
# shellcheck shell=sh disable=SC2034
thm_scheme=theme-dark
thm_background="#151515"
thm_text="#e8e8d3"
thm_faint="#777777" # separators in the prompt, the border of fzf
thm_muted="#888888" # the branch in the prompt, the columns of eza
thm_red="#cf6a4c"
thm_orange="#e6a75a" # the pointer of fzf
thm_yellow="#fad07a"
thm_green="#99ad6a" # the marker of fzf; the tag of tock (`theme` writes it to tock.yaml)
thm_cyan="#668799"
thm_blue="#8197bf"
thm_purple="#c6b6ee"
thm_selection="#404040" # the selected row of fzf
thm_primary="#8197bf" # the path in the prompt, the match in fzf
thm_secondary="#c6b6ee" # the char of the prompt, the prompt of fzf
thm_accent="#8fbfdc" # the info line of fzf, the durations of tock
thm_info="#87d7ff" # the k8s context in the prompt, the header of fzf
thm_warning="#ffaf00" # a slow command, an agent waiting
thm_success="#99ad6a" # a finished agent
thm_error="#ff0000" # the exit code in the prompt
# tock draws today / the selected day in its text colour on red / blue: the text of the theme
# on its accents is 1.4 - 1.7:1, so accents of its own, deeper in dark and softer in light, and
# a text colour with ~3:1 both on them and on the background
thm_tock_primary="#2b5b77"
thm_tock_secondary="#902020"
thm_tock_text="#e8e8d3"
