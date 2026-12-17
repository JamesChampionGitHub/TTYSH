#!/bin/bash

# TTYSH
# The Perfect Linux Desktop

#
# VARIABLES
#

# red warning colour
warncolour='\033[31;1m'
warncolourend='\033[0m'

#
# FUNCTIONS
#

# function for help using eof in the selection
eofhelp () {

less << EOF

j and k to go down and up. q to return to menu.


This is a help guide for the "select ttysh program".

Key: () denote shortcut keys, e.g. (n) means pressing the n key in the selector will load the (n)otes selection.

Note: (f) will run search on this list of programs for you to select.

Note: to see i3 and sway key bindings look for "i3 and sway keybindings help" in this listing.


	Web Browsing/

		(w)eb browser/

		select a (b)ookmark for web browsing/

		(web) search/

		format firefox (book)marks/

		(reset) to default ttysh bookmarks/

		reset to default (lynx) bookmarks/

	Window Managers/

		*NOTE: i3 window manager key bindings can be viewed in the i3 config file
		*NOTE: sway key bindings should match i3 window manager

		start (i)3 window manager/

		start (s)way window manager/

		(cl)ose i3 or sway and return to tty/

	Email/

		*NOTE: emails can be opened in firefox browser with the macro v and then V

		(e)mail/

		(mu)tt email configuation/

	RSS Feeds/

		*NOTE: rss reader: links can be opened with macro , then v for video, b for firefox browser, and y for youtube download

		(r)ss reader/

	Video/

		video search on (yo)utube/

		search & play (v)ideo/

	Images/

		search & view (im)ages/

	Music Player/

		*NOTE: the music player can run in the background with Ctrl-a+d
		*NOTE: running your own GNU screen and then running the music player might create unexpected behaviour

		(m)usic player/

		(ne)xt song/

		(pr)evious song/

		(p)lay or pause a song/

		(fo)rward song/

		(st)atus on music/

		(pi)ck a song/

		(inc)rease volume/

		(low)er volume/

		(mus)ic search on youtube/

	Text Editing/

		text (ed)itor/

	Calc/Spreadsheet/

		(sp)readsheet/

		(ca)lculator/

	Accessories/

		(cal)ender/

		(n)otes/

		(we)ather/

	Search/

		(f)ind a program from this list/

		(ru)n any program/

		(fi)le manager/

		search files to open in text (edi)tor/

		search (pdf)s/

	Backup/

		*NOTE: RUN THE disk formatting ON REMOVABLE MEDIA BEFORE MAKING YOUR BACKUPS
		*NOTE: TO RUN TTYSH IN SUDO SU YOU NEED TO RUN THE FOLLOWING COMMAND: cd /home/user/ttysh && ./ttysh.sh

		stop! first run ttysh as sudo su!: (di)sk formatting and setting up removable media/

 		stop! first run ttysh as sudo su!: (ba)ckup /home/user/ to removable drive/

		stop! first run ttysh as sudo su!: (ti)meshift backup to removable drive/

		stop! first run ttysh as sudo su!: (de)lete timeshift backups from removable drive/

	Audio Settings/

		(a)udio controls/

		default (au)dio levels/

	Recording/

		(sc)reenshot(1,2,3,4,5,6) tty/

		(re)cord your desktop/

	TTY/

		*NOTE: cannot move vt in GNU screen. Use alt+number or alt+arrow key instead

		(scro)llback information for tty/

		change (v)t (1,2,3,4,5,6) tty/

		choose ch(vt) tty/

	Manage Packages/Programs/

		(u)pdate the system/

		(ma)nage packages and programs/

	System/Utilities/

		*NOTE: clock: Ctrl+c to exit
		*NOTE: mouse settings: first use will install the required mouse settings packages
		*NOTE: mouse settings: post install might reset terminal settings and might require a restart

		(fon)t and text change in tty/

		set temporary (font) in tty/

		(net)work manager/

		network manager (dev)ices/

		(pin)g jameschampion.xyz/

		(mouse) settings/

		(fan) control on thinkpads/

		(u)pdate the system/

		update the (firm)ware/

		(sy)tem monitor/

		hard(ware) info/

		computer (te)mperatures/

		(fr)ee disk space/

		(c)lock/

		(sto)pwatch/

		(alt)Gr as left mouse click on x11 on thinkpads/

		(lo)ck the screen/

		(res)tart/

		(sh)utdown/

	Rerun/Help/Quit/

		rerun (tty)sh/

		(h)elp/

		i3 and sway (key)bindings help/

		(q)uit/

EOF
}

# function for fzf selection
eoffuz() {

less << EOF
web browser
select a bookmark for web browsing
web search
format firefox bookmarks
reset to default ttysh bookmarks
reset to default lynx bookmarks
start i3 window manager
start sway window manager
close i3 or sway and return to tty
video search on youtube
search & play video
search & view images
music search on youtube
music player
next song
previous song
play or pause a song
forward song
status on music
pick a song
increase volume
lower volume
email
mutt email configuation
rss reader
text editor
spreadsheet
find a program from this list
run any program
file manager
search files to open in text editor
search pdfs
stop! first run ttysh as sudo su!: disk formatting and setting up removable media
stop! first run ttysh as sudo su!: backup /home/user/ to removable drive
stop! first run ttysh as sudo su!: timeshift backup to removable drive
stop! first run ttysh as sudo su!: delete timeshift backups from removable drive
screenshot tty 1
screenshot tty 2
screenshot tty 3
screenshot tty 4
screenshot tty 5
screenshot tty 6
record your desktop
calculator
calender
notes
weather
scrollback information for tty
change to tty 1
change to tty 2
change to tty 3
change to tty 4
change to tty 5
change to tty 6
choose tty
update the system
update the firmware
manage packages and programs
font and text change in tty
set temporary font in tty
audio controls
default audio levels
network manager
network manager devices
ping jameschampion.xyz
mouse settings
fan control on thinkpads
system monitor
hardware info
computer temperatures
free disk space
clock
stopwatch
AltGr as left mouse click on x11 on old thinkpads
lock the screen
restart
shutdown
rerun ttysh
help
i3 and sway keybindings help
quit
EOF
}

# sudo user check
sudocheck () {

if [[ ! "$SUDO_USER" ]]; then
	printf "\n"$warncolour"%s"$warncolourend"\n\n" "Run as sudo su first! Exiting..."
	exit 1
else
	printf "\n%s\n\n%s\n\n" "Checking you are running as sudo user..." "Continuing..."
fi
}

# /dev/mapper/drive check for timeshift
mappercheck () {

if [[ ! -h /dev/mapper/timeshiftbackup ]]; then
	printf "\n\n%s\n\n" "cryptsetup has failed to open /dev/mapper/timeshiftbackup from /dev/"$tdevname" . Make sure you are entering the correct password, or check your devices and mountpoints. Running lsblk and exiting..."
	lsblk
	exit 1
else
	printf "\n\n%s\n\n" "dev/mapper/timeshiftbackup found. Continuing..."
fi
}

# function for TTYSH configuration
wizardttysh () {

# a wizard to configure TTYSH

# first, update the system and install needed packages

sudo pacman --needed --noconfirm -Syu \
	base-devel \
	linux-headers \
	dkms \
	fwupd \
	curl \
	xdo \
	bc \
	cmus \
	alsa-utils \
	wiremix \
	yt-dlp \
	firefox \
	lynx \
	elinks \
	mpv \
	screen \
	neovim \
	less \
	man \
	newsboat \
	mutt \
	xorg-server \
	xorg-xinit \
	i3-wm \
	autotiling \
	xterm \
	xclip \
	xorg-xmodmap \
	xorg-xset \
	xdg-utils \
	brightnessctl \
	sway \
	foot \
	wf-recorder \
	wlr-randr \
	wl-clipboard \
	grim \
	scrot \
	xorg-xwayland \
	mupdf \
	zathura \
	zathura-pdf-mupdf \
	cryptsetup \
	timeshift \
	gnome-boxes \
	htop \
	hwinfo \
	fbgrab \
	tldr \
	go \
	git \
	networkmanager \
	noto-fonts \
	noto-fonts-emoji \
	noto-fonts-cjk \
	noto-fonts-extra \
	ttf-dejavu \
	ttf-liberation \
	i3lock \
	swaylock \
	yazi \
	ffmpeg \
	7zip \
	jq \
	poppler \
	fd \
	ripgrep \
	fzf \
	zoxide \
	resvg \
	imagemagick \
	ueberzugpp \
	chafa \
	calcurse \
	terminus-font \
	kdenlive \
	python-openai-whisper \
	openai-codex \
	openai-codex-voice \
	cronie \
	obs-studio \
	gimp \
	reflector

# enable and start network manager service

sudo systemctl enable --now NetworkManager.service
sudo systemctl enable --now reflector.timer
sudo systemctl enable --now cronie.service

# install yay package manager

cd /home/"$USER"
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si --noconfirm

yay -Sua --noconfirm
	installed=(
	"google-chrome"
	"claude-code"
	"antigravity-cli"
	"grok-build"
	"freebuff-bin"
	"devour"
	"swayhide"
	"xkbset"
	"fbpdf-git"
	"sc-im"
	)
	for i in "${installed[@]}"; do
		if [[ ! "$(pacman -Qm | grep -i "$i")" ]]; then
			echo ""$i" not installed"
			echo "now installing... "$i""
			yay -S --noconfirm "$i"
		else
			echo ""$i" already installed"
		fi
	done

# make the following configurations:

cat /home/"$USER"/ttysh/resources/.Xdefaults >> /home/"$USER"/.Xdefaults

printf "%s" "exec i3" > /home/"$USER"/.xinitrc

cat /home/"$USER"/ttysh/resources/bashrc/.bashrc > /home/"$USER"/.bashrc

[[ ! -d /home/"$USER"/.config/mpv ]] && mkdir -p /home/"$USER"/.config/mpv
cat /home/"$USER"/ttysh/resources/mpvconfig/mpv.conf > /home/"$USER"/.config/mpv/mpv.conf
cat /home/"$USER"/ttysh/resources/mpvconfig/input.conf > /home/"$USER"/.config/mpv/input.conf

[[ ! -d /home/"$USER"/.newsboat ]] && mkdir -p /home/"$USER"/.newsboat
cat /home/"$USER"/ttysh/resources/newsboatconfig/urls > /home/"$USER"/.newsboat/urls
cat /home/"$USER"/ttysh/resources/newsboatconfig/config > /home/"$USER"/.newsboat/config

[[ ! -d /home/"$USER"/.config/mutt ]] && mkdir -p /home/"$USER"/.config/mutt
cat /home/"$USER"/ttysh/resources/muttconfig/muttrc > /home/"$USER"/.config/mutt/muttrc
cat /home/"$USER"/ttysh/resources/muttconfig/aliases > /home/"$USER"/.config/mutt/aliases

[[ ! -d /home/"$USER"/.config/nvim ]] && mkdir -p /home/"$USER"/.config/nvim
cat /home/"$USER"/ttysh/resources/vimconfig/.vimrc > /home/"$USER"/.config/nvim/init.vim

[[ ! -d /home/"$USER"/.config/lynx ]] && mkdir -p /home/"$USER"/.config/lynx
cat /home/"$USER"/ttysh/resources/lynxconfig/lynx.cfg > /home/"$USER"/.config/lynx/lynx.cfg
cat /home/"$USER"/ttysh/resources/lynxconfig/.lynxrc > /home/"$USER"/.lynxrc

[[ ! -d /home/"$USER"/.config/elinks ]] && mkdir -p /home/"$USER"/.config/elinks
cat /home/"$USER"/ttysh/resources/elinksconfig/elinks.conf > /home/"$USER"/.config/elinks/elinks.conf

[[ ! -d /home/"$USER"/.config/i3 ]] && mkdir -p /home/"$USER"/.config/i3
cat /home/"$USER"/ttysh/resources/i3config/config > /home/"$USER"/.config/i3/config

[[ ! -d /home/"$USER"/.config/sway ]] && mkdir -p /home/"$USER"/.config/sway
cat /home/"$USER"/ttysh/resources/swayconfig/config > /home/"$USER"/.config/sway/config

[[ ! -d /home/"$USER"/.config/foot ]] && mkdir -p /home/"$USER"/.config/foot
cat /home/"$USER"/ttysh/resources/footconfig/foot.ini > /home/"$USER"/.config/foot/foot.ini

[[ ! -d /home/"$USER"/.config/htop ]] && mkdir -p /home/"$USER"/.config/htop
cat /home/"$USER"/ttysh/resources/htopconfig/htoprc > /home/"$USER"/.config/htop/htoprc

[[ ! -d /home/"$USER"/.config/ttysh ]] && mkdir -p /home/"$USER"/.config/ttysh
cat /home/"$USER"/ttysh/resources/ttyshconfig/config > /home/"$USER"/.config/ttysh/config

cat /home/"$USER"/ttysh/resources/gnuscreenconfig/.screenrc > /home/"$USER"/.screenrc

cat /home/"$USER"/ttysh/resources/bookmarks/.bookmarks_ttysh.html > /home/"$USER"/.bookmarks_ttysh.html

cat /home/"$USER"/ttysh/resources/lynxconfig/.lynx_bookmarks.html > /home/"$USER"/.lynx_bookmarks.html

printf "%s\n\n" "NOTES" > /home/"$USER"/.notes.txt

cat /home/"$USER"/ttysh/resources/x11config/xorg.conf | sudo tee /etc/X11/xorg.conf >/dev/null

printf "\n%s\n" "Last run" >> /home/"$USER"/.ttyshwizardrun

date >> /home/"$USER"/.ttyshwizardrun

printf "\n%s\n" "TTYSH Wizard has finished. Reboot your computer to finish the setup."

exit 0
}

# run toggles update
togglesupdate () {

while read i; do

	case "$i" in

		ttyshautostart=true|ttyshautostart=false)
		if [[ "$(grep -i "ttyshautostart=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/.*autostart.*/\/home\/"$USER"\/ttysh\/\.\/ttysh\.sh #autostart/' /home/"$USER"/.bashrc
		else
			sed -i 's/.*autostart.*/#\/home\/"$USER"\/ttysh\/\.\/ttysh\.sh #autostart/' /home/"$USER"/.bashrc
		fi
		;;
		i3autotiling=true|i3autotiling=false)
		if [[ "$(grep -i "i3autotiling=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/.*autotiling.*/exec --no-startup-id autotiling/' /home/"$USER"/.config/i3/config
		else
			sed -i 's/.*autotiling.*/#exec --no-startup-id autotiling/' /home/"$USER"/.config/i3/config
		fi
		;;
		swayautotiling=true|swayautotiling=false)
		if [[ "$(grep -i "swayautotiling=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/.*autotiling.*/exec_always autotiling/' /home/"$USER"/.config/sway/config
		else
			sed -i 's/.*autotiling.*/#exec_always autotiling/' /home/"$USER"/.config/sway/config
		fi
		;;
		ttyshfont=true|ttyshfont=false)
		if [[ "$(grep -i "ttyshfont=true" /home/"$USER"/.config/ttysh/config)" ]]; then
 			sed -i 's/.*setfont ter-218b.*/[ $(tty | tr -d '\''[0-9]'\'') = "\/dev\/tty" ] \&\& setfont ter-218b/' /home/"$USER"/.bashrc
		else
 			sed -i 's/.*setfont ter-218b.*/#[ $(tty | tr -d '\''[0-9]'\'') = "\/dev\/tty" ] \&\& setfont ter-218b/' /home/"$USER"/.bashrc
		fi
		;;
	esac
done < /home/"$USER"/.config/ttysh/config
}

# toggles to change the desktop or ttysh
ttyshtoggles () {

while [ 1 ]; do

		printf "\n%s\n\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n\n" "Toggle the following on and off:" "(c)urrent toggle status" "(t)tysh autostart" "(i)3 window manager autotiling" "(s)way window manager autotiling" "ttysh tty (f)ont" "(r)eset toggles to defaults" "(q)uit and return to selection"

	read -ep "Enter your selection: " pickoption

	case "$pickoption" in

		c)
		less /home/"$USER"/.config/ttysh/config
		;;
		t)
		if [[ "$(grep -i "ttyshautostart=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/ttyshautostart=true/ttyshautostart=false/' /home/"$USER"/.config/ttysh/config
		else
			sed -i 's/ttyshautostart=false/ttyshautostart=true/' /home/"$USER"/.config/ttysh/config
		fi

		if [[ "$(grep -i "ttyshautostart=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/.*autostart.*/\/home\/"$USER"\/ttysh\/\.\/ttysh\.sh #autostart/' /home/"$USER"/.bashrc
		else
			sed -i 's/.*autostart.*/#\/home\/"$USER"\/ttysh\/\.\/ttysh\.sh #autostart/' /home/"$USER"/.bashrc
		fi
		;;
		i)
		if [[ "$(grep -i "i3autotiling=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/i3autotiling=true/i3autotiling=false/' /home/"$USER"/.config/ttysh/config
		else
			sed -i 's/i3autotiling=false/i3autotiling=true/' /home/"$USER"/.config/ttysh/config
		fi

		if [[ "$(grep -i "i3autotiling=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/.*autotiling.*/exec --no-startup-id autotiling/' /home/"$USER"/.config/i3/config
		else
			sed -i 's/.*autotiling.*/#exec --no-startup-id autotiling/' /home/"$USER"/.config/i3/config
		fi
		;;
		s)
		if [[ "$(grep -i "swayautotiling=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/swayautotiling=true/swayautotiling=false/' /home/"$USER"/.config/ttysh/config
		else
			sed -i 's/swayautotiling=false/swayautotiling=true/' /home/"$USER"/.config/ttysh/config
		fi

		if [[ "$(grep -i "swayautotiling=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/.*autotiling.*/exec_always autotiling/' /home/"$USER"/.config/sway/config
		else
			sed -i 's/.*autotiling.*/#exec_always autotiling/' /home/"$USER"/.config/sway/config
		fi
		;;
		f)
		if [[ "$(grep -i "ttyshfont=true" /home/"$USER"/.config/ttysh/config)" ]]; then
			sed -i 's/ttyshfont=true/ttyshfont=false/' /home/"$USER"/.config/ttysh/config
		else
			sed -i 's/ttyshfont=false/ttyshfont=true/' /home/"$USER"/.config/ttysh/config
		fi

		if [[ "$(grep -i "ttyshfont=true" /home/"$USER"/.config/ttysh/config)" ]]; then
 			sed -i 's/.*setfont ter-218b.*/[ $(tty | tr -d '\''[0-9]'\'') = "\/dev\/tty" ] \&\& setfont ter-218b/' /home/"$USER"/.bashrc
		else
 			sed -i 's/.*setfont ter-218b.*/#[ $(tty | tr -d '\''[0-9]'\'') = "\/dev\/tty" ] \&\& setfont ter-218b/' /home/"$USER"/.bashrc
		fi
		;;
		r)
		if [[ ! -d /home/"$USER"/.config/ttysh ]]; then
			mkdir -p /home/"$USER"/.config/ttysh
			cat /home/"$USER"/ttysh/resources/ttyshconfig/config > /home/"$USER"/.config/ttysh/config
		else
			cat /home/"$USER"/ttysh/resources/ttyshconfig/config > /home/"$USER"/.config/ttysh/config
		fi
		;;
		q)
		break
		;;
	esac
done
}

# package management
pacmanage () {

while [ 1 ]; do

	packname () {

	read -ep "name of package/program: " package
	}

printf "\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n" "(i)nstall a package/program" "(r)emove a package/program" "(l)ook up a package/program" "(in)stall an AUR package/program" "(re)move an AUR/package/program" "(lo)ok up an AUR package/program" "(li)ist packages/programs" "(lis)t AUR packages/programs" "(e)mpty package manager cache" "install (m)icrocode for intel or amd" "(q)uit"

	read -ep "choose your option : " option

	case "$option" in

	i)
	# install package
	packname
	pacman -Ss "$package" | grep "[0-9]" | fzf --reverse -m | cut -d " " -f1 | cut -d "/" -f2 | xargs --interactive -I {} sudo pacman --noconfirm -Syu {}
	;;
	r)
	# remove package
	packname
	pacman -Ss "$package" | grep -i "installed" | grep "[0-9]" | fzf --reverse -m | cut -d " " -f1 | cut -d "/" -f2 | xargs --interactive -I {} sudo pacman --noconfirm -Rns {}
	;;
	l)
	packname
	# look up packages
	pacman -Ss "$package" | less
	;;
	in)
	packname
	# install aur package
	yay -Ss "$package" | grep -i "aur" | grep "[0-9]" | fzf --reverse -m | cut -d " " -f1 | cut -d "/" -f2 | xargs --interactive -I {} yay -Sua --noconfirm {}
	;;
	re)
	packname
	# remove aur package
	yay -Ss "$package" | grep -i "aur" | grep -i "installed" | grep "[0-9]" | fzf --reverse -m | cut -d " " -f1 | cut -d "/" -f2 | xargs --interactive -I {} yay -Rns --noconfirm {}
	;;
	lo)
	packname
	# look up aur packages
	yay -Ss "$package" | grep -i "aur" | less
	;;
	li)
	pacman -Qn | less
	;;
	lis)
	pacman -Qm | less
	;;
	e)
	sudo pacman -Sc
	;;
	m)
	read -ep "(i)ntel or (a)md i/a? q to quit " mcode
	case "$mcode" in
		a)
		sudo pacman -Syu amd-ucode
		;;
		i)
		sudo pacman -Syu intel-ucode
		;;
		q)
		;;
	esac
	;;
	q)
	break
	;;
	esac
done
}

# pick music track to play in cmus remotely
fzfcmus () {

cmuspicker="$(find /home/"$USER"/Music/starred/ -type f | fzf -i --prompt "Pick the music track you want to play in cmus: ")"

cmus-remote -f "$cmuspicker"

cmus-remote -Q && printf "\n" ""
}

# format bookmarks for fzfbookmark
bookmarkformat () {

formathtml="$(find /home/"$USER"/ -name '*.html' | fzf -i --prompt "Note: if you already have a /home/"$USER"/.bookmarks_ttysh.html file, it will be overwritten. Pick the html file you want to format: ")"

sed 's/\ /\n/g' "$formathtml" | grep "https\?" | cut -d '"' -f2 | grep "https\?" | grep -v "^fake-favicon-uri" | grep -v ".ico$" > /home/"$USER"/.bookmarks_ttysh.html

printf "\n%s\n" "Your /home/"$USER"/.bookmarks_ttysh.html is now formatted for the (b) command"
}

# search the internet
websearch () {

#read -ep "Enter your web search: " webpick

if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
	lynx -cfg=/home/"$USER"/.config/lynx/lynx.cfg https://duckduckgo.com/lite/
elif [[ $TERM = "xterm-256color" ]]; then
	read -ep "devour/swallow the window y/n: " dswin
	case "$dswin" in
		y)
		read -ep "Enter your web search: " webpick
		devour firefox search.brave.com/search?q="$webpick"
		;;
		n)
		read -ep "Enter your web search: " webpick
		firefox search.brave.com/search?q="$webpick"
		;;
	esac
elif [[ $TERM = "foot" ]]; then
	read -ep "devour/swallow the window y/n: " dswin
	case "$dswin" in
		y)
		read -ep "Enter your web search: " webpick
		swayhide firefox search.brave.com/search?q="$webpick"
		;;
		n)
		read -ep "Enter your web search: " webpick
		firefox search.brave.com/search?q="$webpick"
		;;
	esac
fi
}

# function for fan speed control
fanspeed () {

	printf "\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n\n" "The following options:" "s for current fan speed" "Type auto for auto speed. Recommeneded" "1-7 for speeds" "e.g. Press 2 for low speed" "Press 4 for medium speed" "Press 7 for high speed" "full for full-speed (Beware!)" "q to quit"

while [ 1 ]; do

	read -ep "Enter your selection: " fanselec

	case "$fanselec" in

		s)
		cat /proc/acpi/ibm/fan
		;;
		auto)
		echo level auto | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		1)
		echo level 1 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		2)
		echo level 2 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		3)
		echo level 3 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		4)
		echo level 4 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		5)
		echo level 5 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		6)
		echo level 6 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		7)
		echo level 7 | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		full)
		echo level full-speed | sudo tee /proc/acpi/ibm/fan
		cat /proc/acpi/ibm/fan
		;;
		q)
		printf "\n%s\n" "Running post resets on wifi modules as fan function bug can break wifi modules..."
		nmcli radio wifi off
		nmcli radio wifi on
		rfkill block wifi
		rfkill list
		rfkill unblock wifi
		rfkill list
		break
		;;
	esac
done
}

# function for fzf video search
fzfvid () {

while [ 1 ]; do

	printf "\n%s\n" "Press s to start Press q to quit."

	read -ep "Enter you selection: " answer

	case "$answer" in
		s)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			mpv -vo=drm "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the video you want to watch: ")"
		elif [[ $TERM = "xterm-256color" ]]; then
			devour mpv "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the video you want to watch: ")"
		elif [[ $TERM = "foot" ]]; then
			swayhide mpv "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the video you want to watch: ")"
		fi
		;;
		q)
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

fzfimage () {

while [ 1 ]; do

	printf "\n%s\n" "Press s to start Press q to quit."

	read -ep "Enter you selection: " answer

	case "$answer" in
		s)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			mpv -vo=drm "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the image you want to view: ")"
		elif [[ $TERM = "xterm-256color" ]]; then
			devour mpv "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the image you want to view: ")"
		elif [[ $TERM = "foot" ]]; then
			swayhide mpv "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the image you want to view: ")"
		fi
		;;
		q)
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for fzf file search for vim
fzfvim () {

while [ 1 ]; do

	printf "\n%s\n" "Press s to start. Press q to quit."

	read -ep "Enter your selection: " answer

	case "$answer" in
		s)
		nvim "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the file you want to open in vim: ")"
		;;
		q)
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for fzf pdf search
fzfpdf () {

while [ 1 ]; do

	printf "\n%s\n" "Press s to start. Press q to quit."

	read -ep "Enter your selection: " answer

	case "$answer" in
		s)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			sudo fbpdf "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the pdf you want to view. ESC to exit: ")"
		elif [[ $TERM = "xterm-256color" ]]; then
			devour zathura "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the pdf you want to view. ESC to exit: ")"
		elif [[ $TERM = "foot" ]]; then
			swayhide zathura "$(find /home/"$USER"/ -type f | fzf -i --prompt "Pick the pdf you want to view. ESC to exit: ")"
		fi
		;;
		q)
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for yt-dlp
yt () {

if [[ ! -d /home/"$USER"/Videos ]]; then
	mkdir /home/"$USER"/Videos/
	cd /home/"$USER"/Videos/
else
	cd /home/"$USER"/Videos/
fi

while [ 1 ]; do

		printf "\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n" "y to enter video creator and video discription (720p)." "a for video in best quality available." "x to download video from xclip/wl-clipboard (720p)." "b for video from xclip/wl-clipboard in best available quality." "yt to run again." "q to quit"

	read -ep "Enter your selection: " answer

	printf "\n%s\n" ""

	case "$answer" in
		y)
		read -ep  "Enter the creator and discription: " video
		printf "\n%s\n"	""
		yt-dlp -f 'bv*[height=720]+ba' "ytsearch1:""$video"""
		;;
		a)
		read -ep  "Enter the creator and discription: " video
		printf "\n%s\n"	""
		yt-dlp -f 'bv+ba' "ytsearch1:""$video"""
		;;
		x)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			printf "\n%s\n\n" "run i3 or sway to use this feature"
		elif [[ $TERM = "xterm-256color" ]]; then
			url="$(xclip -o)"
			yt-dlp -f 'bv*[height=720]+ba' "$url"
		elif [[ $TERM = "foot" ]]; then
			url="$(wl-paste)"
			yt-dlp -f 'bv*[height=720]+ba' "$url"
		fi
		;;
		b)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			printf "\n%s\n\n" "run i3 or sway to use this feature"
		elif [[ $TERM = "xterm-256color" ]]; then
			url="$(xclip -o)"
			yt-dlp -f 'bv+ba' "$url"
		elif [[ $TERM = "foot" ]]; then
			url="$(wl-paste)"
			yt-dlp -f 'bv+ba' "$url"
		fi
		;;
		yo)
		yt
		break
		;;
		q)
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

printf "\n%s\n" "Any video downloaded will be saved in your /home/"$USER"/Videos/ folder"
}

# function for music in yt-dlp
ytmusic () {

if [[ ! -d /home/"$USER"/Music ]]; then
	mkdir /home/"$USER"/Music/
   	cd /home/"$USER"/Music/
else
	cd /home/"$USER"/Music/
fi

while [ 1 ]; do

	printf "\n%s\n%s\n%s\n%s\n\n"	"sm to enter creator and title" "m to download music url from xclip/wl-clipboard" "ytm to run again" "q to quit"

	read -ep "Enter your selection: " answer

	printf "\n%s\n" ""

	case "$answer" in
		sm)
		read -ep "Enter music creator and title: " music
		yt-dlp -f 'ba' -x --audio-format mp3 "ytsearch1:""$music"""
		;;
		m)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			printf "\n%s\n\n" "run i3 or sway to use this feature"
		elif [[ $TERM = "xterm-256color" ]]; then
			url="$(xclip -o)"
			yt-dlp -f 'ba' -x --audio-format mp3 "$url"
		elif [[ $TERM = "foot" ]]; then
			url="$(wl-paste)"
			yt-dlp -f 'ba' -x --audio-format mp3 "$url"
		fi
		;;
		ytm)
		ytmusic
		break
		;;
		q)
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

printf "\n%s\n" "Any music downloaded will be saved in your /home/"$USER"/Music/ folder"
}

# function for starting up cmus
startupcmus () {

[[ ! "$(screen -list | grep "cmusdaemon" | cut -d "." -f2 | cut -f1)" ]] && screen -dmS cmusdaemon cmus && printf "\n%s\n\n" "starting up cmus daemon..." && sleep 1
}

# function for searching weather in wttr.in
weather () {

while [ 1 ]; do

	printf "\n%s\n" "Do you want to update the weather data file? y/n"

	read -ep "Enter your selection: " wanswer

	case "$wanswer" in
		y)
		read -ep "Enter your city or town to see the weather forecast: " wwanswer
		curl wttr.in/"$wwanswer"?T --output /home/"$USER"/.weatherdata
		cat /home/"$USER"/.weatherdata
		break
		;;
		n)
		cat /home/"$USER"/.weatherdata
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for formating and setting up disks for rsync and timeshift
diskformat () {

sudocheck

while [ 1 ]; do

	printf "\n"$warncolour"%s"$warncolourend"\n" "Stop! Have you run sudo su? Are you running on A/C power? y/n"

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		break
		;;
		n)
		exit 0
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

printf "\n%s\n" "This is your current device storage. Do not insert your disk you wish to format yet..."

lsblk

printf "\n%s\n%s\n" "Please insert the device that you want to format..." "This programme will resume in 10 second..."

sleep 10

lsblk

while [ 1 ]; do

	printf "\n%s\n" "Please look for your inserted device above. Is it correct? y/n"

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		break
		;;
		n)
		exit 0
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

printf "\n%s\n%s\n" "Please enter the name of your disk. e.g. sdb. Do not enter any number, as these will be partitions, and we will be formatting the whole disk." "Be careful not to format the wrong drive!"

read -ep "Enter the name of your disk: " answer

fdisk /dev/"$answer"

printf "\n%s\n" "We need to now create your encrypted partition..."

lsblk

printf "\n%s\n" "What is the new partition name of your drive? e.g. sdb1 ?"

read -ep "Enter the new partition name of the your drive: " setuuid

cryptsetup luksFormat /dev/"$setuuid"

printf "\n%s\n" "We need to now open the new encrypted drive."

cryptsetup open /dev/"$setuuid" drive

printf "\n%s\n" "We need to now add a file system. This will be ext4 filesystem."

mkfs.ext4 /dev/mapper/drive

lsblk

printf "\n%s\n" "The encrypted drive will now be closed..."

sync

cryptestup close drive

lsblk

ls -l /dev/disk/by-uuid/

ls -l /dev/disk/by-uuid/ | grep "$setuuid" | awk '{print $9}' | tr -d /.

while [ 1 ]; do

	printf "\n%s\n%s\n" "You need to now add the UUID number of the disk you have setup for either file backups or system backups." "See above, is this correct? y/n"

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		break
		;;
		n)
		printf "\n%s\n" "Exiting script. Run again, or consult the developer for further instruction or support"
		exit 1
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

while [ 1 ]; do

	printf "\n%s\n" "Choose what this disk will be used for. Press t for timeshift system backups or press f for file system backups"

	read -ep "Enter your selection: " answer

	case "$answer" in
		t)
		ls -l /dev/disk/by-uuid/ | grep "$setuuid" | awk '{print $9}' | tr -d /. > /home/"$SUDO_USER"/.uuidtimeshift
		break
		;;
		f)
		ls -l /dev/disk/by-uuid/ | grep "$setuuid" | awk '{print $9}' | tr -d /. > /home/"$SUDO_USER"/.uuidfiles
		break
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

printf "\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n" "This drive is now ready to be used either file backup, or system backup, depending on your previous selection." "IMPORTANT NOTE: IF YOU ARE USING A NEWLY SETUP DISK FOR SYSTEM BACKUPS FOR THE FIRST TIME - " "YOU MUST RUN timeshift-gtk IN A TERMINAL IN XORG/WAYLAND AND RUN THE SETUP WIZARD, SELECTING THIS DISK TO AVOID ERRORS." "THEN PRESS THE create BUTTON. ONCE COMPLETE PRESS: super + shift + q TO EXIT TIMESHIFT SAFELY." "NOTE: UNLESS YOU ARE ABOUT TO RUN timeshift-gtk YOU NEED TO EXIT TTYSH AND RUN THE FOLLOWING COMMAND: sync && cryptsetup close drive." "NOTE: AFTER RUNNING timeshift-gtk YOU WILL NEED TO EXIT THE PROGRAM AND RUN THE FOLLOWING COMMAND: sync && cryptestup close drive" "NOTE: AFTER YOUR FIRST SETUP OF A BACKUP DRIVE, YOU WILL ONLY HAVE TO USE THE PREVIOUS COMMAND ONCE. FROM THEN ON ONLY USE TTYSH TO CREATE YOUR BACKUPS. DRIVES WILL BE OPENED AND CLOSED BY TTYSH." "Complete. Closing."
}

# function for timeshift backups
# function for starting the timeshift process
starttimeshift () {

# timeshift
# find uuid
tdrive="$(cat /home/"$SUDO_USER"/.uuidtimeshift)"
tuuid="$(echo "$tdrive")"
tdevname="$(ls /dev/disk/by-uuid/ -l | grep "$tuuid" | awk '{print $11}' | tr -d /.)"
tencryptedname="timeshiftbackup"
tunmounting="$(lsblk | grep "$tencryptedname" | awk '{print $7}')"
lstdevname="$(ls /dev/disk/by-uuid -l | grep "$tuuid")"

printf "\n%s\n" ""

lsblk

printf "\n"$warncolour"%s"$warncolourend"\n" "Stop! Have you run sudo su? Is /dev/"$tdevname" location correct? Are you running on A/C power? y/n"

read -ep "Enter your selection: " answer

case "$answer" in
	y)
	printf "\n%s\n" "Continuing..."
	cryptsetup open /dev/"$tdevname" "$tencryptedname"
	mappercheck
	timeshift --create --snapshot-device /dev/mapper/"$tencryptedname"
	;;
	n)
	exit 1
	;;
	*)
	printf "\n%s\n" "Not a valid selection."
	;;
esac
}

# function for closing the drive after timeshift
closetimeshift () {

printf "\n%s\n" ""

lsblk

while [ 1 ]; do

	printf "\n%s\n" "Does the /dev/mapper/"$tencryptedname" need unmounting? check MOUNTPOINT. press y for umount or n to exit"

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		printf "\n%s\n" "Complete. Closing..."
		umount "$tunmounting"
		sync
		cryptsetup close "$tencryptedname"
		lsblk
		printf "\n%s\n" "Your storage should be correct. Finished."
		exit 0
		;;
		n)
		printf "\n%s\n" "Complete. Closing..."
		sync
		cryptsetup close "$tencryptedname"
		lsblk
		printf "\n%s\n" "Your storage should be correct. Finished."
		exit 0
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for checking drive is correct
tdrivecheck () {

sudocheck

printf "\n%s\n" ""

lsblk

while [ 1 ]; do

	printf "\n"$warncolour"%s"$warncolourend"\n" "Stop! Have you run sudo su? Is /dev/"$tdevname" location correct? Are you running A/C power? y/n"

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		printf "\n%s\n" "Continuing..."
		cryptsetup open /dev/"$tdevname" "$tencryptedname"
		mappercheck
		break
		;;
		n)
		exit 1
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for deleting timehsift backups
timedelete () {

while [ 1 ]; do

	printf "\n%s\n" "Do you want to delete a backup? press d to continue or q to exit"

	read -ep "Enter your selection: " answer

	case "$answer" in
		d)
		read -ep "Enter the line number matching the backup you want to delete: " delete
		tdelete="$(timeshift --list | grep -i -m 1 "^"$delete"" | awk '{print $3}')"
		timeshift --delete --snapshot "$tdelete"
		;;
		q)
		closetimeshift
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

# function for starting main timeshift backup deletions
maintdelete () {

sudocheck

# timeshift
# find uuid
tdrive="$(cat /home/"$SUDO_USER"/.uuidtimeshift)"
tuuid="$(echo "$tdrive")"
tdevname="$(ls /dev/disk/by-uuid/ -l | grep "$tuuid" | awk '{print $11}' | tr -d /.)"
tencryptedname="timeshiftbackup"
tunmounting="$(lsblk | grep "$tencryptedname" | awk '{print $7}')"
lstdevname="$(ls /dev/disk/by-uuid -l | grep "$tuuid")"

printf "\n%s\n" "Looking for "$tdrive"..."

if [[ "$lstdevname" ]]; then

	printf "\n%s\n" ""$tdrive" has been found. Starting..."
	tdrivecheck
	timeshift --list | less
	timedelete
else

	printf "\n%s\n\n" "Cannot find "$tuuid". Check you are run as sudo su. Check that you have connected your drive. Exiting..."
	lsblk
	printf "\n%s" ""
	exit 1
fi
}

# function main for timeshift
maintimeshift () {

sudocheck

# timeshift
# find uuid
tdrive="$(cat /home/"$SUDO_USER"/.uuidtimeshift)"
tuuid="$(echo "$tdrive")"
tdevname="$(ls /dev/disk/by-uuid/ -l | grep "$tuuid" | awk '{print $11}' | tr -d /.)"
tencryptedname="timeshiftbackup"
tunmounting="$(lsblk | grep "$tencryptedname" | awk '{print $7}')"
lstdevname="$(ls /dev/disk/by-uuid -l | grep "$tuuid")"

printf "\n%s\n" "Looking for "$tdrive"..."

if [[ "$lstdevname" ]]; then
	printf "\n%s\n" ""$tdrive" has been found. Starting..."
	starttimeshift
	closetimeshift
else
	printf "\n%s\n\n" "Cannot find "$tuuid". Check you are run as sudo su. Check that you have connected your drive. Exiting..."
	lsblk
	printf "\n%s" ""
	exit 1
fi
}

# function for filebackup
filebackup () {

sudocheck

# find uuid variables
bdrive="$(cat /home/"$SUDO_USER"/.uuidfiles)"
buuid="$(echo "$bdrive")"
bdevname="$(ls /dev/disk/by-uuid/ -l | grep "$buuid" | cut -d "/" -f3)"
lsbdevname="$(ls /dev/disk/by-uuid -l | grep "$buuid")"

printf "\n%s\n" "Looking for "$bdrive"..."

if [[ "$lsbdevname" ]]; then
	printf "\n%s\n\n" ""$bdrive" has been found. Starting..."
	lsblk

while [ 1 ]; do

	printf "\n"$warncolour"%s"$warncolourend"\n" "Stop! Have you run sudo su first? Have you saved your latest bookmarks? Is /dev/"$bdevname" correct? Are you running on A/C power? y/n"

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		printf "\n%s\n" "Continuing..."
		cryptsetup open /dev/"$bdevname" drive
		# enter password
		if [[ ! -h /dev/mapper/drive ]]; then
			printf "\n\n%s\n\n" "cryptsetup has failed to open /dev/mapper/drive from /dev/"$bdevname" . Make sure you are entering the correct password, or check your devices and mountpoints. Running lsblk and exiting..."
			lsblk
			exit 1
		else
			printf "\n\n%s\n\n" "dev/mapper/drive found. Continuing..."
		fi

		mount /dev/mapper/drive /mnt
		rsync -av /home/"$SUDO_USER"/ /mnt --delete
		sync
		umount /mnt
		cryptsetup close drive
		printf "\n%s\n" "Complete. Closing..."
		lsblk
		printf "\n%s\n" "Your storage should be correct. Finished."
		exit 0
		;;
		n)
		exit 1
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done

else

	printf "\n%s\n\n" "Cannot find "$buuid". Check you are run as sudo su. Check that you have connected your drive. Exiting..."

	lsblk

	printf "\n%s" ""

	#sed -n 31p $SUDO_USER/backup.sh

	exit 1

fi
}

# file check for screenshotting

screenshotcheck () {

if [[ ! -d /home/"$USER"/Screenshots ]]; then
	mkdir /home/"$USER"/Screenshots
	cd /home/"$USER"/Screenshots
else
	cd /home/"$USER"/Screenshots/
fi

timestamp="$(date +%S%M%H%d%m%Y)"
}

# selecting any program on the system

systemprograms () {

printf "\n%s\n" "Loading programs..."
pacman -Qn > /tmp/allprograms.txt && pacman -Qm >> /tmp/allprograms.txt
pick="$(cat /tmp/allprograms.txt | cut -d " " -f1 | fzf --layout=reverse --margin 3%)"

if [[ "$pick" ]]; then
	"$pick"
else
	printf "\n%s\n" "no selection.."
fi

selection
}

# fzf function for selection
selectcheck () {

if [[ "$fuzselect" = true ]]; then
	answer="$(eoffuz | fzf --layout=reverse --margin 3%)"
else
	read -ep "Main Menu: enter your selection. h and enter if you need help: " answer
fi
}

# function for selecting everything in ttysh
selection () {

while [ 1 ]; do

printf "\n%s" ""

	selectcheck

	unset fuzselect

	case "$answer" in
		"music player"|m)
		startupcmus
		screen -r cmusdaemon
		printf '\033[?112c'
		;;
		"next song"|ne)
		startupcmus
		cmus-remote -n
		cmus-remote -Q
		printf "\n%s\n\n" "The next track is playing."
		;;
		"previous song"|pr)
		startupcmus
		cmus-remote -r
		cmus-remote -Q
		printf "\n%s\n\n" "The previous track is playing."
		;;
		"play or pause a song"|p)
		startupcmus
		cmus-remote -u
		cmus-remote -Q
		printf "\n%s\n\n" "Paused/Playing."
		;;
		"forward song"|fo)
		startupcmus
		cmus-remote -k +5
		printf "\n%s\n\n" "Forwarding..."
		;;
		"status on music"|st)
		startupcmus
		cmus-remote -Q | less
		;;
		"default audio levels"|au)
		printf "\n%s" ""; amixer -c 0 -- sset Master unmute; amixer -c 0 -- sset Master playback -10dB
		;;
		"increase volume"|inc)
		printf "\n%s" ""; amixer sset Master playback 5%+
		;;
		"lower volume"|low)
		printf "\n%s" ""; amixer sset Master playback 5%-
		;;
		"audio controls"|a)
		wiremix
		;;
		"video search on youtube"|yo)
		yt
		;;
		"music search on youtube"|mus)
		ytmusic
		;;
		"pick a song"|pi)
		fzfcmus
		;;
		"find a program from this list"|f)
		fuzselect='true'
		selection
		break
		;;
		"run any program"|ru)
		systemprograms
		;;
		"web search"|web)
		websearch
		;;
		"format bookmarks"|book)
		bookmarkformat
		;;
		"reset to default ttysh bookmarks"|reset)
		cat /home/"$USER"/ttysh/resources/bookmarks/.bookmarks_ttysh.html > /home/"$USER"/.bookmarks_ttysh.html
		printf "\n%s\n" "your ttysh bookmarks have reset"
		;;
		"reset to default lynx bookmarks"|lynx)
		cat /home/"$USER"/ttysh/resources/lynxconfig/.lynx_bookmarks.html > /home/"$USER"/.lynx_bookmarks.html
		printf "\n%s\n" "your lynx bookmarks have reset"
		;;
		"select a bookmark for web browsing"|b)
		[[ ! -f /home/"$USER"/.bookmarks_ttysh.html ]] && cat /home/"$USER"/ttysh/resources/bookmarks/.bookmarks_ttysh.html > /home/"$USER"/.bookmarks_ttysh.html
		bookmarkpick="$(cat /home/"$USER"/.bookmarks_ttysh.html | fzf --prompt "Pick a bookmark: ")"
		if [[ $TERM  = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			lynx -cfg=/home/"$USER"/.config/lynx/lynx.cfg "$bookmarkpick"
		elif [[ $TERM = "xterm-256color" ]]; then
			read -ep "devour/swallow the window y/n: " dswin
			case "$dswin" in
				y)
				devour firefox "$bookmarkpick"
				;;
				n)
				firefox "$bookmarkpick"
				;;
			esac
		elif [[ $TERM = "foot" ]]; then
			read -ep "devour/swallow the window y/n: " dswin
			case "$dswin" in
				y)
				swayhide firefox "$bookmarkpick"
				;;
				n)
				firefox "$bookmarkpick"
				;;
			esac
		fi
		;;
		"web browser"|w)
		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			lynx -cfg=/home/"$USER"/.config/lynx/lynx.cfg
		elif [[ $TERM = "xterm-256color" ]]; then
			read -ep "devour/swallow the window y/n: " dswin
			case "$dswin" in
				y)
				devour firefox
				;;
				n)
				firefox
				;;
			esac
		elif [[ $TERM = "foot" ]]; then
			read -ep "devour/swallow the window y/n: " dswin
			case "$dswin" in
				y)
				swayhide firefox
				;;
				n)
				firefox
				;;
			esac
		fi
		;;
		"ping jameschampion.xyz"|pin)
		ping -c 3 jameschampion.xyz
		;;
		"mouse settings"|mouse)
		if [[ ! -x /usr/bin/maccel ]]; then
			cd /home/"$USER"
			git clone https://github.com/Gnarus-G/maccel
			cd maccel
			makepkg -si
			cd /home/"$USER"
		fi
		sudo modprobe maccel
		sudo maccel tui
		;;
		"calender"|cal)
		calcurse
		;;
		"notes"|n)
		nvim /home/"$USER"/.notes.txt
		;;
		"mutt email configuation"|mu)
		nvim /home/"$USER"/.config/mutt/muttrc
		;;
		"clock"|c)
		screen -c /home/"$USER"/ttysh/resources/.screenrc.clockworking
		;;
		"stopwatch"|sto)
		before="$(date +%s)"

		printf "\n\n"

		while [ 1 ]; do

        	minutes="$(($(date +%s)-$before))"
        	printf "\033[A"
        	echo "Seconds: $(($(date +%s)-$before)) - Minutes: $(($minutes/60)) - Hours: $(($minutes/3600))"
        	sleep 1
		done
		;;
		"rss reader"|r)
		cd /home/"$USER"/Videos
		newsboat
		cd /home/"$USER"/
		;;
		"email"|e)
		mutt
		;;
		"start i3 window manager"|i)
		startx
		;;
		"start sway window manager"|s)
		sway
		;;
		"file manager"|fi)
		yazi
		;;
		"search & play video"|v)
		fzfvid
		;;
		"search & view images"|im)
		fzfimage
		;;
		"search files to open in text editor"|edi)
		fzfvim
		;;
		"weather"|we)
		weather
		;;
		"search pdfs"|pdf)
		fzfpdf
		;;
		"stop! first run ttysh as sudo su!: disk formatting and setting up removable media"|di)
		diskformat
		;;
		"stop! first run ttysh as sudo su!: backup /home/user/ to removable drive"|ba)
		filebackup
		;;
		"stop! first run ttysh as sudo su!: timeshift backup to removable drive"|ti)
		maintimeshift
		;;
		"stop! first run ttysh as sudo su!: delete timeshift backups from removable drive"|de)
		maintdelete
		;;
		"close i3 or sway and return to tty"|cl)
		if [[ $TERM = "foot" ]]; then
			pkill "sway"
		else
			pkill "Xorg"
		fi
		;;
		"AltGr as left mouse click on x11 on old thinkpads"|alt)
		xkbset m; xmodmap -e "keycode 108 = Pointer_Button1"
		;;
		"lock the screen"|lo)
		if [[ $TERM = "linux" ]]; then
		vlock -a
		elif [[ $TERM = "xterm-256color" ]]; then
		i3lock
		elif [[ $TERM = "foot" ]]; then
		swaylock
		fi
		;;
		"screenshot tty 1"|sc1)
		screenshotcheck
		sudo fbgrab -c 1 screenshot"$timestamp".png
		;;
		"screenshot tty 2"|sc2)
		screenshotcheck
		sudo fbgrab -c 2 screenshot2"$timestamp".png
		;;
		"screenshot tty 3"|sc3)
		screenshotcheck
		sudo fbgrab -c 3 screenshot"$timestamp".png
		;;
		"screenshot tty 4"|sc4)
		screenshotcheck
		sudo fbgrab -c 4 screenshot"$timestamp".png
		;;
		"screenshot tty 5"|sc5)
		screenshotcheck
		sudo fbgrab -c 5 screenshot"$timestamp".png
		;;
		"screenshot tty 6"|sc6)
		screenshotcheck
		sudo fbgrab -c 6 screenshot"$timestamp".png
		;;
		"record your desktop"|re)
		if [[ ! -d /home/"$USER"/Recordings ]]; then
			mkdir /home/"$USER"/Recordings
			cd /home/"$USER"/Recordings
		else
			cd /home/"$USER"/Recordings/
		fi

		if [[ $TERM = "linux" ]] || [[ $TERM = "screen.linux" ]]; then
			sudo ffmpeg -f fbdev -framerate 30 -i /dev/fb0 ttyrecord"$(date +%S%M%H%d%m%Y)".mp4
		elif [[ $TERM = "xterm-256color" ]]; then
			x11randr=$(xrandr | grep "primary" | cut -d " " -f4 | cut -d "+" -f1)
			ffmpeg -video_size "$x11randr" -framerate 30 -f x11grab -i :0 x11record"$(date +%S%M%H%d%m%Y)".mp4
		elif [[ $TERM = "foot" ]]; then
			wlrandr=$(wlr-randr | grep "current" | cut -d " " -f5)
			wf-recorder -Dr 30 -F "scale=$wlrandr" -f swayrecord"$(date +%S%M%H%d%m%Y)".mp4
		fi
		;;
		"text editor"|ed)
		nvim
		;;
		"calculator"|ca)
		bc -l
		;;
		"spreadsheet"|sp)
		sc-im
		;;
		"system monitor"|sy)
		htop
		;;
		"hardware info"|ware)
		while [ 1 ]; do

			printf "\n%s\n" "Choose the (l)ong or (s)hort hardware information, or (q)uit."

			read -ep "Enter your selection: " hpick

			case "$hpick" in
				l)
				hwinfo | less
				break
				;;
				s)
				hwinfo --short | less
				break
				;;
				q)
				break
				;;
				*)
				printf "\n\n%s\n\n" "Not a valid selection."
				;;
			esac
		done
		;;
		"computer temperatures"|te)
		watch sensors
		;;
		"free disk space"|fr)
		printf "\n%s\n" ""
		df -h
		;;
		"scrollback information for tty"|scro)
		printf "\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n%s\n\n" "How To Achieve Scrollback In A TTY" "Login to a TTY and run the following: " "bash | tee /tmp/scrollback" "Now login to a seperate TTY and run: " "less +F /tmp/scrollback" "Now switch back to your first TTY. When you want to scrollback then return to your second TTY and press CTRL+C to interrupt less from following your file. You can then scroll back through your output. When you have finished scrolling back through your history press SHIFT+F in less and it'll go back to following the /tmp/scrollback file"
		;;
		"change to tty 1"|v1)
		if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
			sudo chvt 1
		else
			chvt 1
		fi
		;;
		"change to tty 2"|v2)
		if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
			sudo chvt 2
		else
			chvt 2
		fi
		;;
		"change to tty 3"|v3)
		if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
			sudo chvt 3
		else
			chvt 3
		fi
		;;
		"change to tty 4"|v4)
		if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
			sudo chvt 4
		else
			chvt 4
		fi
		;;
		"change to tty 5"|v5)
		if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
			sudo chvt 5
		else
			chvt 5
		fi
		;;
		"change to tty 6"|v6)
		if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
			sudo chvt 6
		else
			chvt 6
		fi
		;;
		"choose tty"|vt)
		while [ 1 ]; do

			printf "\n\n%s\n\n%s" "Choose your TTY: " "You are currently in: "; tty

			printf "\n"

			read -ep "Enter your selection [ 1 - 6 ]: " answer

			case "$answer" in
				"1" | "2" | "3" | "4" | "5" | "6" )
				if [[ $(tty | tr -d '[0-9]') = "/dev/pts/" ]]; then
					sudo chvt "$answer"
				else
					chvt "$answer"
				fi
				break
				;;
				*)
				printf "\n\n%s\n\n" "Not a valid selection."
				;;
			esac
		done
		;;
		"rerun ttysh"|tty)
		refresh="$0"
		"$refresh"
		exit 0
		;;
		"network manager"|net)
		nmtui
		;;
		"network manager devices"|dev)
		printf "\n%s\n%s\n%s\n%s\n%s\n%s\n\n" "Press s to show your NetworkManager devices." "Press d to shutdown a device." "Press u to start up a device."  "Press r to restart a running device." "Press re to restart wireless device and network manager" "Press q to quit."

		while [ 1 ]; do

			read -ep "Enter your selection: " nmpick

			case "$nmpick" in
				s)
				nmcli connection show
				;;
				d)
				nmcli device disconnect "$(nmcli connection show | awk '{print $4}' | sed '/DEVICE/d; /--/d' | fzf --prompt "Pick a device to disconnect: ")"
				;;
				u)
				nmcli device connect "$(nmcli device show | grep "GENERAL.DEVICE" | awk '{print $2}' | fzf --prompt "Pick a device to start up: ")"
				;;
				r)
				resdev="$(nmcli connection show | awk '{print $4}' | sed '/DEVICE/d; /--/d' | fzf --prompt "Pick a running device to restart: ")"
				nmcli device disconnect "$resdev"
				nmcli device connect "$resdev"
				;;
				re)
				nmcli radio wifi off
				nmcli radio wifi on
				rfkill block wifi
				rfkill list
				rfkill unblock wifi
				rfkill list
				;;
				q)
				break
				;;
			esac
		done
		;;
		"fan control on thinkpads"|fan)
		printf "\n%s\n" "Starting up thinkpad_acpi kernel module..."

		sudo modprobe -r thinkpad_acpi && sudo modprobe thinkpad_acpi

		printf "\n%s\n" "Completed"

		printf "\n"$warncolour"%s"$warncolourend"\n" "Changing your fan speed can damage your computer. Would you like to continue? y/n"

		read -ep "Enter your selection: " fpick

			case "$fpick" in
				y)
				fanspeed
				;;
				n)
				printf "\n%s\n" "Exiting..."
				;;
				*)
				;;
			esac
		;;
		"update the system"|u)
		printf "\n"$warncolour"%s"$warncolourend"\n" "Is your device running on A/C, incase of powerloss during updates? y/n or q to quit"

		while [ 1 ]; do

			read -ep "Enter your selection: " upick

			case "$upick" in
				y)
				printf "\n%s\n" "Updating Arch Linux..."
				sudo pacman --needed -Syu \
					base-devel \
					linux-headers \
					dkms \
					fwupd \
					curl \
					xdo \
					bc \
					cmus \
					alsa-utils \
					wiremix \
					yt-dlp \
					firefox \
					lynx \
					elinks \
					mpv \
					screen \
					neovim \
					less \
					man \
					newsboat \
					mutt \
					xorg-server \
					xorg-xinit \
					i3-wm \
					autotiling \
					xterm \
					xclip \
					xorg-xmodmap \
					xorg-xset \
					xdg-utils \
					brightnessctl \
					sway \
					foot \
					wf-recorder \
					wlr-randr \
					wl-clipboard \
					grim \
					scrot \
					xorg-xwayland \
					mupdf \
					zathura \
					zathura-pdf-mupdf \
					cryptsetup \
					timeshift \
					gnome-boxes \
					htop \
					hwinfo \
					fbgrab \
					tldr \
					go \
					git \
					networkmanager \
					noto-fonts \
					noto-fonts-emoji \
					noto-fonts-cjk \
					noto-fonts-extra \
					ttf-dejavu \
					ttf-liberation \
					i3lock \
					swaylock \
					yazi \
					ffmpeg \
					7zip \
					jq \
					poppler \
					fd \
					ripgrep \
					fzf \
					zoxide \
					resvg \
					imagemagick \
					ueberzugpp \
					chafa \
					calcurse \
					terminus-font \
					kdenlive \
					python-openai-whisper \
					openai-codex \
					openai-codex-voice \
					cronie \
					obs-studio \
					gimp \
					reflector

					sudo systemctl enable --now NetworkManager.service
					sudo systemctl enable --now reflector.timer
					sudo systemctl enable --now cronie.service

				printf "\n\n%s\n" "Updating the Arch Linux AUR..."
				yay -Sua
				installed=(
				"google-chrome"
				"claude-code"
				"antigravity-cli"
				"grok-build"
				"freebuff-bin"
				"devour"
				"swayhide"
				"xkbset"
				"fbpdf-git"
				"sc-im"
				)
				for i in "${installed[@]}"; do
					if [[ ! "$(pacman -Qm | grep -i "$i")" ]]; then
						echo ""$i" not installed"
						echo "now installing... "$i""
						yay -S --noconfirm "$i"
					else
						echo ""$i" already installed"
					fi
				done
				printf "\n\n%s\n" "Updating TTYSH..."
				cd /home/"$USER"/ttysh/
				git pull
				printf "\n\n%s\n" "Setting i3, sway, foot, bashrc, Xdefaults configs etc..."

				[[ ! -d /home/"$USER"/.config/i3 ]] && mkdir -p /home/"$USER"/.config/i3
				cat /home/"$USER"/ttysh/resources/i3config/config > /home/"$USER"/.config/i3/config
				[[ ! -d /home/"$USER"/.config/sway ]] && mkdir -p /home/"$USER"/.config/sway
				cat /home/"$USER"/ttysh/resources/swayconfig/config > /home/"$USER"/.config/sway/config
				[[ ! -d /home/"$USER"/.config/foot ]] && mkdir -p /home/"$USER"/.config/foot
				cat /home/"$USER"/ttysh/resources/footconfig/foot.ini > /home/"$USER"/.config/foot/foot.ini
				[[ ! -d /home/"$USER"/.newsboat ]] && mkdir -p /home/"$USER"/.newsboat
				cat /home/"$USER"/ttysh/resources/newsboatconfig/urls > /home/"$USER"/.newsboat/urls
				cat /home/"$USER"/ttysh/resources/newsboatconfig/config > /home/"$USER"/.newsboat/config
				[[ ! -d /home/"$USER"/.config/nvim ]] && mkdir -p /home/"$USER"/.config/nvim
				cat /home/"$USER"/ttysh/resources/vimconfig/.vimrc > /home/"$USER"/.config/nvim/init.vim
				[[ ! -d /home/"$USER"/.config/lynx ]] && mkdir -p /home/"$USER"/.config/lynx
				cat /home/"$USER"/ttysh/resources/lynxconfig/lynx.cfg > /home/"$USER"/.config/lynx/lynx.cfg
				cat /home/"$USER"/ttysh/resources/lynxconfig/.lynxrc > /home/"$USER"/.lynxrc
				[[ ! -d /home/"$USER"/.config/elinks ]] && mkdir -p /home/"$USER"/.config/elinks
				cat /home/"$USER"/ttysh/resources/elinksconfig/elinks.conf > /home/"$USER"/.config/elinks/elinks.conf
				[[ ! -d /home/"$USER"/.config/htop ]] && mkdir -p /home/"$USER"/.config/htop
				cat /home/"$USER"/ttysh/resources/htopconfig/htoprc > /home/"$USER"/.config/htop/htoprc
				[[ ! -d /home/"$USER"/.config/mpv ]] && mkdir -p /home/"$USER"/.config/mpv
				cat /home/"$USER"/ttysh/resources/mpvconfig/mpv.conf > /home/"$USER"/.config/mpv/mpv.conf
				cat /home/"$USER"/ttysh/resources/gnuscreenconfig/.screenrc > /home/"$USER"/.screenrc
				cat /home/"$USER"/ttysh/resources/mpvconfig/input.conf > /home/"$USER"/.config/mpv/input.conf
				cat /home/"$USER"/ttysh/resources/bashrc/.bashrc > /home/"$USER"/.bashrc
				cat /home/"$USER"/ttysh/resources/.Xdefaults > /home/"$USER"/.Xdefaults

				printf "\n\n%s\n" "Setting X11 xorg.conf..."
				cat /home/"$USER"/ttysh/resources/x11config/xorg.conf | sudo tee /etc/X11/xorg.conf >/dev/null
				printf "\n\n%s\n" "Setting your person toggles..."
				togglesupdate
				printf "\n\n%s\n%s\n" "You should now exit TTYSH and reboot your system to complete any new updates." "*NOTE: if any new changes to TTYSH, some changes may not take effect until you run your next update."
				break
				;;
				n)
printf "\n"$warncolour"%s\n\n%s"$warncolourend"\n" "Run on A/C power and then run the update selection again" "Is your device running on A/C, incase of powerloss during updates? y/n or q to quit"
				;;
				q)
				break
				;;
				*)
				;;
			esac
		done
		;;
		"update the firmware"|firm)
		printf "\n"$warncolour"%s\n%s\n%s"$warncolourend"\n" "Is your device running on A/C, incase of powerloss during updates?" "Are you sure you want to update your firmware?" "y/n or q to quit"

		while [ 1 ]; do

			read -ep "Enter your selection: " fwpick

			case "$fwpick" in
				y)
				fwupdmgr get-devices
				fwupdmgr refresh
				fwupdmgr get-updates
				fwupdmgr update
				break
				;;
				n)
				printf "\n"$warncolour"%s\n\n%s"$warncolourend"\n" "Run on A/C power and then run the update selection again, and being certain you want to update"
				break
				;;
				q)
				break
				;;
				*)
				printf "\n\n%s\n\n" "Not a valid selection."
				;;
			esac
		done
		;;
		"manage packages and programs"|ma)
		pacmanage
		;;
		"font and text change in tty"|fon)
		sudo screen -c /home/"$USER"/ttysh/resources/.screenrc.font_conf
		[[ "$(grep -i "ttyshfont=true" /home/"$USER"/.config/ttysh/config)" ]] && sed -i 's/ttyshfont=true/ttyshfont=false/' /home/"$USER"/.config/ttysh/config && sed -i 's/.*setfont ter-218b.*/#[ $(tty | tr -d '\''[0-9]'\'') = "\/dev\/tty" ] \&\& setfont ter-218b/' /home/"$USER"/.bashrc
		printf "\n%b\n" "You should reboot your system to see any changes that you have made."
		;;
		"set temporary font in tty"|font)
		setfont "$(ls /usr/share/kbd/consolefonts | fzf -i --prompt "Pick a font, or select nothing to return to original terminal font: ")"
		;;
		"restart"|res)
		sudo reboot
		exit 0
		;;
		"shutdown"|sh)
		sudo poweroff
		exit 0
		;;
		"help"|h)
		eofhelp
		;;
		"i3 and sway keybindings help"|key)
		read -ep "(i)3 or (s)way keybinding: " ispick

		case "$ispick" in
			i)
			cat /home/"$USER"/ttysh/resources/i3config/config | grep -i "bindsym" | less
			;;
			s)
			cat /home/"$USER"/ttysh/resources/swayconfig/config | grep -i "bindsym" | less
			;;
			*)
			printf "\n\n%s\n\n" "Not a valid selection."
		esac
		;;
		"quit"|q)
		printf "\n%s" ""
		printf '\033[?112c'
		exit 0
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
done
}

#
# PROGRAMME START
#

if [[ ! -f /home/"$USER"/.ttyshwizardrun ]] && [[ ! $USER = "root" ]]; then

	printf "\n%s\n" "First time using TTYSH, or you do not yet have TTYSH setup and configured? Press y to begin setup, or press n to exit."

	read -ep "Enter your selection: " answer

	case "$answer" in
		y)
		wizardttysh
		;;
		n)
		printf "\n%s\n" "exiting"
		exit 0
		;;
		*)
		printf "\n%s\n" "Not a valid selection."
		;;
	esac
fi

[[ "$(screen -list | grep -i "dead" | grep -i "cmusdaemon")" ]] && screen -list | grep -i "dead" | grep -i "cmusdaemon" | awk '{print $1}' | cut -d "." -f1 | xargs -I {} screen -wipe {}

[[ ! "$(screen -list | grep "cmusdaemon" | cut -d "." -f2 | cut -f1)" ]] && screen -dmS cmusdaemon cmus

intro="$(printf "%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s\n%s" "select a ttysh program" "find a ttysh program" "run any program" "i3 window manager" "sway window manager" "toggle options" "config wizard" "help" "quit" | fzf --prompt "TTYSH " --layout=reverse --margin 20%)"

while [ 1 ]; do

	case "$intro" in
		"select a ttysh program")
		unset fuzselect
		selection
		break
		;;
		"find a ttysh program")
		fuzselect='true'
		selection
		break
		;;
		"run any program")
		systemprograms
		selection
		break
		;;
		"i3 window manager")
		startx
		selection
		break
		;;
		"sway window manager")
		sway
		selection
		break
		;;
		"help")
		eofhelp
		selection
		break
		;;
		"toggle options")
		ttyshtoggles
		printf "\n%s\n" "To see your changes restart the program/s or your computer"
		selection
		break
		;;
		"config wizard")
		wizardttysh
		;;
		"quit")
		printf "\n%s" ""
		printf '\033[?112c'
		exit 0
		;;
	esac
done
