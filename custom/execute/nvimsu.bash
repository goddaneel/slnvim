#!/usr/bin/bash


## environment
declare -x EDITOR="nvim"
declare -x VISUAL="nvim"


## array
declare -ga _ga_exec_nvimsu=(
    '/usr/bin/sudo'
    '/usr/bin/nvim'
    --clean
    -u "/usr/share/slnvim/main/initial/nvimsu.lua"
    "${@}"
)


## execute
"${_ga_exec_nvimsu[@]}"
