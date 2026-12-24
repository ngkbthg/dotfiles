if status is-interactive
    # Commands to run in interactive sessions can go here
end
set fish_greeting
#fastfetch
if status is-login
    set -Ux QT_IM_MODULES "wayland;fcitx"
    set -Ux QT_IM_MODULE fcitx
    set -Ux XMODIFIERS "@im=fcitx"
    set -gx SDL_IM_MODULE fcitx
    set -gx GLFW_IM_MODULE ibus
end
bind \e\[1\;5C forward-word
bind \e\[1\;5D backward-word
bind ctrl-backspace backward-kill-word

abbr -a --position command sudo doas

function doas
    for i in (seq 5)
        command doas $argv
        set -l status_code $status
        if test $status_code -eq 0 -o $status_code -eq 130
            return $status_code
        end
    end
end
alias y=yay
alias f=fastfetch
alias b=btop
alias c=clear
alias p=pacseek
function d
    set -l cmd (functions $argv[1] 2>/dev/null | string match -rg '^\s*(.+?)\s+\$argv\s*$'; or echo $argv[1])
    doas (string split -n ' ' -- $cmd) $argv[2..]
end
