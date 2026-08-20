if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -Ux PATH $PATH $HOME/flutter/bin

# Created by `pipx` on 2025-11-20 11:29:52
set PATH $PATH /home/deep/.local/bin

# Set vim mode in Fish Shell
set -g fish_key_bindings fish_vi_key_bindings

# Short for git status - gts
alias gts "git status"
alias hx helix
alias zed='env -u WAYLAND_DISPLAY zeditor'

# Added by Antigravity CLI installer
set -gx PATH "/home/deep/.local/bin" $PATH

# Git Notifications

function __notify_on_finish --on-event fish_postexec
    set -l last_status $status
    set -l cmd (string split ' ' -- $argv[1])[1]

    # Only notify for long commands (> 5 seconds) or explicit tools
    if test $CMD_DURATION -gt 5000
        set -l duration_sec (math -s1 "$CMD_DURATION / 1000")
        if test $last_status -eq 0
            notify-send -u normal "Task Completed ($duration_secs)" "$argv[1]"
        else
            notify-send -u critical "Task Failed (Exit $last_status)" "$argv[1]"
        end
    end
end
