#!/usr/bin/bash


## variable
declare -g _gs_exec_name="${1:?}" || exit "1"
declare -g _gs_path_bin="$(dirname "${BASH_SOURCE[0]}")"
declare -g _gs_path_prefix="$(realpath "${_gs_path_bin}/../..")"
declare -g _gs_path_slnvim="${_gs_path_prefix}/usr/share/slnvim"


## argument
shift "1"


## array
declare -ga _ga_exec_test=(
    "$(realpath -e "${_gs_path_slnvim}/depend/neovim/bin/nvim")"
    "-l"
    "$(realpath -e "${_gs_path_bin}/${_gs_exec_name}")"
    "${@}"
)


## execute
"${_ga_exec_test[@]}"
