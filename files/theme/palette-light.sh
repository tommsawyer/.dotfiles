# The light palette of the shell, a colour as thm_<name>: for env.sh, which sources the file of
# the current theme (the zsh prompt, the fzf pickers, the exports of tock and eza); the dark
# one in palette-dark.sh, the same names in the same order
# shellcheck shell=sh disable=SC2034
thm_scheme=theme-light
thm_background="#f5e6d3"
thm_text="#252525"
thm_faint="#939da6" # separators in the prompt, the border of fzf
thm_muted="#787878" # the branch in the prompt, the columns of eza
thm_red="#954d3b"
thm_orange="#b87520" # the pointer of fzf
thm_yellow="#85550d"
thm_green="#386014" # the marker of fzf; the tag of tock (`theme` writes it to tock.yaml)
thm_cyan="#2b5b77"
thm_blue="#2952a3"
thm_purple="#6a4abd"
thm_selection="#e7cfb7" # the selected row of fzf
thm_primary="#2952a3" # the path in the prompt, the match in fzf
thm_secondary="#6a4abd" # the char of the prompt, the prompt of fzf
thm_accent="#2b5b77" # the info line of fzf, the durations of tock
thm_info="#1670af" # the k8s context in the prompt, the header of fzf
thm_warning="#a66510" # a slow command, an agent waiting
thm_success="#386014" # a finished agent
thm_error="#a02020" # the exit code in the prompt
# tock draws today / the selected day in its text colour on red / blue: the text of the theme
# on its accents is 1.4 - 1.7:1, so accents of its own, deeper in dark and softer in light, and
# a text colour with ~3:1 both on them and on the background
thm_tock_primary="#7fb0be"
thm_tock_secondary="#d6998d"
thm_tock_text="#252525"
