#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias ll='ls -la'
alias l='ll'
alias grep='grep --color=auto'
alias vim='nvim'
alias vi='vim'

clip() {
	tee >(wl-copy);
}

clipDB() {
	local last_cmd
	last_cmd=$(fc -ln -1 | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*|[[:space:]]*clipDB[[:space:]]*$//')
	local output
	output=$(cat)
	printf '%s\n' "$output"
	{
		printf '%s $ %s\n' "$PWD" "$last_cmd"
		printf '%s\n' "$output" | sed 's/\x1b\[[0-9;]*[a-zA-Z]//g'
	} | wl-copy
}

touch() {
	for arg in "$@"; do
		if [[ "$arg" != -* ]]; then
			dir=$(dirname "$arg")
			if [[ ! -d "$dir" ]]; then
				mkdir -pv "$dir"
			fi
		fi
	done
	command touch "$@"
}

PS1='\[\e[1;34m\]┌─[\[\e[1;32m\]\u\[\e[1;34m\]@\[\e[1;32m\]\h\[\e[1;34m\]]─[\[\e[1;33m\]\w\[\e[1;34m\]]\n└─$(if [ $? = 0 ]; then echo "\[\e[1;32m\]>"; else echo "\[\e[1;31m\]>"; fi)\[\e[0m\] '


