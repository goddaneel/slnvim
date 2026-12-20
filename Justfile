### set
set positional-arguments
set shell := ["bash", "-uc"]



### export
export XMAKE_CONFIGDIR := justfile_directory() / "_work"



### target
default:
    just --list


clean-all:
    git clean -fxd


xmake-config:
    xmake config --clean
    xmake config


xmake-main arg1:
    xmake task_main --package="{{arg1}}"


xmake-debug-main arg1:
    xmake task_main -v -D --package="{{arg1}}"


xmake-work arg1:
    just xmake-config
    just xmake-main "{{arg1}}"
