### set
set positional-arguments
set shell := ["bash", "-uc"]



### export
export XMAKE_CONFIGDIR := justfile_directory() / "_work"



### target
default:
        just --list --unsorted


clean-all:
        git clean -fxd


clean-xmake:
        git clean -fxd -e "{{"_work" / "remote"}}"


[no-cd]
xmake-config:
        xmake config


[no-cd]
xmake-main arg1:
        xmake task_main -p "{{arg1}}"


[no-cd]
xmake-test arg1:
        just xmake-config
        just xmake-main "{{arg1}}"


[no-cd]
xmake-work arg1:
        just clean-xmake
        just xmake-config
        just xmake-main "{{arg1}}"
