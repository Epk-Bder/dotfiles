#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return


# PUT MY LAPTOP DOWN AND STOP EDITING MY .BASHRC
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias clearr='tput reset' # Reinitialized terminal to clear scrollback unlike regular clear

PS1=' [\u@\h \W] \$ '

cdd() {
   mkdir -p "$1" && cd "$1";
}
