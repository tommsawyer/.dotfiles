# The light palette of the shell, a colour as thm_<name>: for env.sh, which sources the file of
# the current theme (the zsh prompt, the fzf pickers, the exports of tock and eza); the dark
# one in palette-dark.sh, the same names in the same order
# shellcheck shell=sh disable=SC2034
thm_scheme=theme-light
thm_background="#f9f5d7"
thm_text="#654735"
thm_faint="#a89984" # separators in the prompt, the border of fzf
thm_muted="#928374" # the branch in the prompt, the columns of eza
thm_red="#c14a4a"
thm_orange="#c35e0a" # the pointer of fzf
thm_yellow="#b47109"
thm_green="#6c782e" # the marker of fzf; the tag of tock (`theme` writes it to tock.yaml)
thm_cyan="#4c7a5d"
thm_blue="#45707a"
thm_purple="#945e80"
thm_selection="#f2e5bc" # the selected row of fzf
thm_primary="#45707a" # the path in the prompt, the match in fzf
thm_secondary="#945e80" # the char of the prompt, the prompt of fzf
thm_accent="#b47109" # the info line of fzf, the durations of tock
thm_info="#4c7a5d" # the k8s context in the prompt, the header of fzf
thm_warning="#b47109" # a slow command, an agent waiting
thm_success="#6c782e" # a finished agent
thm_error="#c14a4a" # the exit code in the prompt
# tock draws today / the selected day in its text colour on red / blue: the text of the theme
# on its accents is 1.4 - 1.7:1, so accents of its own, deeper in dark and softer in light, and
# a text colour with ~3:1 both on them and on the background
thm_tock_primary="#6a929a"
thm_tock_secondary="#c87369"
thm_tock_text="#4f3829"
