if status is-interactive # Commands to run in interactive sessions can go here
    function _add_abbr_if_exists
        if test -e "$argv[2]"
            set -f dest "$(string escape --style=script -- $argv[2])"
            abbr --add "$argv[1]" --position=anywhere --set-cursor "$dest/%"
        end
    end

    _add_abbr_if_exists fish-d "$HOME/.config/fish"
    _add_abbr_if_exists fish-c "$HOME/.config/fish/conf.d"
    _add_abbr_if_exists fish-f "$HOME/.config/fish/functions"
    _add_abbr_if_exists nvim-c "$HOME/.config/nvim"
    _add_abbr_if_exists helix-c "$HOME/.config/helix"
    _add_abbr_if_exists dot-d "$HOME/.dotfiles"

    if type -q xdg-user-dir
        for dir in DOCUMENTS VIDEOS DOWNLOAD PICTURES MUSIC PUBLICSHARE PROJECTS DESKTOP TEMPLATES
            set -l abbr_name (string lower "$dir" | string sub -e 3)-d
            abbr --add --position=anywhere --set-cursor $abbr_name (xdg-user-dir $dir)/%
        end
    end
end
