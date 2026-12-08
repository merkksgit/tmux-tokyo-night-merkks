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

function load_plugin() {
    local current="#[fg=${PALLETE[$plugin_sessions_current_color]}#,bold]#{session_name}#[nobold]"
    local inactive="#[fg=${PALLETE[$plugin_sessions_inactive_color]}]#{session_name}"

    # #{S:...} loops over every session, highlighting the one this client is attached to
    echo "#{S:${plugin_sessions_separator}#{?#{==:#{session_name},#{client_session}},${current},${inactive}}}"
}
load_plugin

export plugin_sessions_icon plugin_sessions_accent_color plugin_sessions_accent_color_icon
