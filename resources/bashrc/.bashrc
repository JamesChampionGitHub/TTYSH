#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
# alias grep='grep --color=auto'
#PS1='[\u@\h \W]\$ '
#PS1="\033[37;1m$PS1"
PS1='\[\033[31;1m\][\u@\h \W]\$\[\033[37;0m\] '

# Set block cursor
printf '\033[?112c'

set -o vi

[ -f ~/.fzf.bash ] && source ~/.fzf.bash

# Active Aliases

# TTYSH
alias t='/home/"$USER"/ttysh/./ttysh.sh'

alias ttysh='/home/"$USER"/ttysh/./ttysh.sh'

# Lynx
alias lynx='lynx -cfg=/home/"$USER"/.config/lynx/lynx.cfg'

# Chrome
alias g='google-chrome-stable'

# Codex
alias a="codex"

# Claude Code
alias ac="claude"

# Antigravity
alias ag="agy"

# Grok Build
alias ab='grok'

# Freebuff
alias af='freebuff'

# Quit pane
alias q='exit'

# Clear terminal
alias c='clear'

# Reset cursor
alias b='/home/"$USER"/ttysh/resources/./.resetcur.sh'

# History
alias h='hispick="$(history | fzf | sed 's/^[^[:alpha:]]*//')" && $hispick'

# Vim
alias vim='nvim'

alias vi='nvim'

# Videos Directory
alias v='cd /home/"$USER"/Videos/'

# unmute and set volume in alsa
alias au='amixer -c 0 -- sset Master unmute; amixer -c 0 -- sset Master playback -10dB'

# record x11 desktop
alias recx='ffmpeg -video_size 1280x800 -framerate 30 -f x11grab -i :0 output.mp4'

alias xc='xclip -selection clipboard' # tty: if in vim > visual > : > :w!xclip > this will make a text file in home directory
alias xp='xclip -selection clipboard -o'
#alias xpp='xclip -selection primary -o'

# Wayland OBS Fix
export XDG_CURRENT_DESKTOP=sway
export XDG_SESSION_DESKTOP=sway
export XDG_CURRENT_SESSION_TYPE=wayland
export GDK_BACKEND="wayland,x11"
export MOZ_ENABLE_WAYLAND=1

# a clock in GNUScreen
#alias clock='screen -c /home/"$USER"/.screenrc.clockworking'

# Default Programs
export SUDO_EDITOR="nvim"

export EDITOR="nvim"

#xset b off

# turn of tty audio bell
[ $(tty | tr -d '[0-9]') = "/dev/tty" ] && setterm --blength=0

#/usr/local/bin/ttysh

[ $(tty | tr -d '[0-9]') = "/dev/tty" ] && setfont ter-218b

/home/"$USER"/ttysh/./ttysh.sh #autostart
