#!/usr/bin/env bash
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck source=src/utils.sh
. "$ROOT_DIR/../utils.sh"

# This script also runs in a subshell, where the PALLETE array is not inherited,
# so load the palette here to resolve color names.
# shellcheck source=src/palletes/night.sh
. "$ROOT_DIR/../palletes/$(get_tmux_option "@theme_variation" "night").sh"

plugin_sessions_icon=$(get_tmux_option "@theme_plugin_sessions_icon" " ")
plugin_sessions_accent_color=$(get_tmux_option "@theme_plugin_sessions_accent_color" "bg_highlight")
plugin_sessions_accent_color_icon=$(get_tmux_option "@theme_plugin_sessions_accent_color_icon" "bg_highlight")

# Palette color names for the current session and the other sessions
plugin_sessions_current_color=$(get_tmux_option "@theme_plugin_sessions_current_color" "blue")
plugin_sessions_inactive_color=$(get_tmux_option "@theme_plugin_sessions_inactive_color" "comment")
plugin_sessions_separator=$(get_tmux_option "@theme_plugin_sessions_separator" " ")

# tmux 3.2a's #{S:...} loop always sorts sessions by name, so the list is built
# here in session index order and stored in an option. theme.sh registers hooks
# that rerun this script with "update" whenever sessions are created, closed or
# renamed. The current session is still picked per client when tmux draws the bar.
function update_sessions_list() {
    local current_color="${PALLETE[$plugin_sessions_current_color]}"
    local inactive_color="${PALLETE[$plugin_sessions_inactive_color]}"
    local list="" id name

    while IFS=' ' read -r id name; do
        # Session ids look like $0, $1, ...; sort below uses the bare number
        # Escape characters that are special in tmux formats
        name="${name//#/##}"
        name="${name//,/#,}"
        list+="${plugin_sessions_separator}#{?#{==:\$${id},#{session_id}},#[fg=${current_color}#,bold]${name}#[nobold],#[fg=${inactive_color}]${name}}"
    done < <(tmux list-sessions -F '#{session_id} #{session_name}' | sed 's/^\$//' | sort -n)

    tmux set-option -g @theme_plugin_sessions_list "$list"
}

function load_plugin() {
    echo "#{E:@theme_plugin_sessions_list}"
}

# Switch a client to the next/previous session in index order (the order shown
# in the status bar), wrapping around at either end.
# Usage: sessions.sh next|prev <client_name> <current_session_id>
function switch_session() {
    local direction=$1 client=$2 current=${3#\$}
    local ids=() i target

    mapfile -t ids < <(tmux list-sessions -F '#{session_id}' | sed 's/^\$//' | sort -n)

    for i in "${!ids[@]}"; do
        if [ "${ids[$i]}" == "$current" ]; then
            if [ "$direction" == "next" ]; then
                target=${ids[$(((i + 1) % ${#ids[@]}))]}
            else
                target=${ids[$(((i - 1 + ${#ids[@]}) % ${#ids[@]}))]}
            fi
            tmux switch-client -c "$client" -t "\$${target}"
            return
        fi
    done
}

case "${1:-}" in
update)
    update_sessions_list
    exit 0
    ;;
next | prev)
    switch_session "$1" "$2" "$3"
    exit 0
    ;;
esac

load_plugin

export plugin_sessions_icon plugin_sessions_accent_color plugin_sessions_accent_color_icon
