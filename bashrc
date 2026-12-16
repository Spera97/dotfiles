#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias ll='ls -la'
alias l='ll'
alias lh='ls -lah'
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

export BAT_THEME="ansi"
export BAT_PAGING="never"

bat() {
	if [[ "$1" == "-P" ]]; then
		shift
		command bat --paging=always "$@"
	else
		command bat "$@"
	fi
}

git_prompt_info() {
	local branch
	branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
	[ -z "$branch" ] && return

	local status_str=""
	if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
		status_str+=" \[\e[1;31m\]*"
	fi

	local counts ahead behind
	counts=$(git rev-list --left-right --count "@{u}...HEAD" 2>/dev/null)
	if [ -n "$counts" ]; then
		behind=$(awk '{print $1}' <<< "$counts")
		ahead=$(awk '{print $2}' <<< "$counts")
		[ "$ahead" -gt 0 ] && status_str+=" \[\e[1;36m\]↑${ahead}"
		[ "$behind" -gt 0 ] && status_str+=" \[\e[1;33m\]↓${behind}"
		[ "$ahead" -eq 0 ] && [ "$behind" -eq 0 ] && [ -z "$status_str" ] && status_str+=" \[\e[1;32m\]✓"
	elif [ -z "$status_str" ]; then
		status_str+=" \[\e[1;32m\]✓"
	fi

	printf '%s' "\[\e[1;34m\]─[\[\e[1;35m\]${branch}${status_str}\[\e[1;34m\]]"
}

PROMPT_COMMAND='PS1="\[\e[1;34m\]┌─[\[\e[1;32m\]\u\[\e[1;34m\]@\[\e[1;32m\]\h\[\e[1;34m\]]─[\[\e[1;33m\]\w\[\e[1;34m\]]$(git_prompt_info)\n└─$(if [ $? = 0 ]; then echo "\[\e[1;32m\]>"; else echo "\[\e[1;31m\]>"; fi)\[\e[0m\] "'





