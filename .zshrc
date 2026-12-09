alias resource='source ~/.zshrc'
alias zrc='vim ~/.zshrc'
alias ls='ls -aL'
alias e='exit'

# Begin git util functions

git_main_branch () {
    git branch | cut -c 3- | grep -E '^master$|^main$'
}

gg() {
    git add . && git commit -m "$@" && git push
}

ga() {
    git add . && git commit --amend && git push -f
}

gc() {
    git add . && git commit -m "$@"
}

gri() {
  main_branch=$(git_main_branch)
  echo "main branch is $main_branch"
  merge_base=$(git merge-base $main_branch HEAD)
  echo "merge base is $merge_base"
  git rebase -i $merge_base
}

alias gs='git status'
alias gb='git branch'
alias pp='git pull'

# End git util functions

# cd to a file goes to its directory
cd() {
    if [ -f "$*" ]; then
        builtin cd "$(dirname "$*")"
    elif [ -z "$*" ]; then # zero length string
        builtin cd
    else
        builtin cd "$*"
    fi
}

pi() {
    ssh "pi@pi$@.local"
}

listening() {
    lsof -i :$1 | grep LISTEN
}

listeningkill() {
    pid=$(listening $1 | awk '{print $2}')
    echo "killing $pid"
    kill -9 $pid
    echo "dead."
}

clean-copied-json() {
    res=$(pbpaste)
    res=$(echo $res | sed 's/"\(.*\)":/\1:/g')
    res=$(echo $res | sed 's/"\(202.*Z\)",/new Date("\1"),/g')
    res=$(echo $res | sed "s/\"/'/g")
    echo $res
    pbcopy <<< $res
}

# Prompt color codes differ: zsh uses %F{..}, bash needs raw ANSI wrapped in \001..\002
if [ -n "$ZSH_VERSION" ]; then
    _red='%F{red}'; _cyan='%F{cyan}'; _reset='%f'
else
    _red=$'\001\e[31m\002'; _cyan=$'\001\e[36m\002'; _reset=$'\001\e[0m\002'
fi

parse_git_branch() {
    b=$(git branch --show-current 2> /dev/null) || return

    l='['
    if [[ $b = 'master' || $b = 'main' ]]; then
        l+=$_red
    else
        l+=$_cyan
    fi

    l+=$b$_reset'] '
    echo "$l"
}

if [ -n "$ZSH_VERSION" ]; then
    setopt prompt_subst
    PROMPT=$'$(parse_git_branch)$(whoami)@ %~ %# '
else
    PS1='$(parse_git_branch)\u@ \w \$ '
fi

#precmd_functions+=(prompt)

echo "Ayy lmao"

