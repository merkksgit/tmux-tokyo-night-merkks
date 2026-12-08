# tmux-tokyo-night-merkks

[![tmux](https://img.shields.io/badge/tmux-1BB91F?logo=tmux&logoColor=fff)](#) [![Bash](https://img.shields.io/badge/Bash-4EAA25?logo=gnubash&logoColor=fff)](#) [![License](https://img.shields.io/github/license/merkksgit/tmux-tokyo-night-merkks)](#) [![Tokyo Night](https://img.shields.io/badge/Tokyo_Night-7aa2f7?style=flat&logoColor=white)](#)

A custom variation of [tmux-powerkit](https://github.com/fabioluciano/tmux-powerkit) with personalized Tokyo Night color schemes.

## Installation

### Using TPM (Tmux Plugin Manager)

Add the following line to your `~/.tmux.conf`:

```tmux
set -g @plugin 'merkksgit/tmux-tokyo-night-merkks'
```

Then press `prefix + I` (capital i, as in Install) to fetch the plugin.

### Manual Installation

Clone this repository:

```bash
git clone https://github.com/merkksgit/tmux-tokyo-night-merkks ~/.tmux/plugins/tmux-tokyo-night-merkks
```

Add this line to your `~/.tmux.conf`:

```tmux
run-shell ~/.tmux/plugins/tmux-tokyo-night-merkks/tmux-tokyo-night-merkks.tmux
```

Reload tmux configuration:

```bash
tmux source-file ~/.tmux.conf
```

## Theme Variations

This plugin offers three theme variations:

### Night (Default)
The original Tokyo Night color scheme.

![Night Preview](./previews/preview-night.png)

### Merkks
My own custom theme variation with personalized colors.

![Merkks Preview](./previews/preview-merkks.png)

### Merkks Dark
Same as Merkks, but with a darker blue status bar background (`#1a1b26`).

To set your preferred theme variation, add this line to your `~/.tmux.conf`:

```tmux
# For the original Tokyo Night theme (default)
set -g @theme_variation "night"

# Or for the merkks theme
set -g @theme_variation "merkks"

# Or for the merkks theme with a darker status bar
set -g @theme_variation "merkks-dark"
```

Then reload tmux:

```bash
tmux source-file ~/.tmux.conf
```

## Plugins

Plugins are shown on the right side of the status bar, in the order given:

```tmux
set -g @theme_plugins "sessions,datetime"
```

### Sessions

Lists every open tmux session by name, in session index order. The session you are
attached to is highlighted, and the list is hidden when only one session exists.

`prefix + (` and `prefix + )` are rebound to cycle sessions in the same order as the
status bar. Set `@theme_plugin_sessions_bind_keys` to `false` to keep tmux's default
(alphabetical) behaviour.

```tmux
set -g @theme_plugin_sessions_icon " "
set -g @theme_plugin_sessions_current_color "blue"    # palette color name
set -g @theme_plugin_sessions_inactive_color "comment" # palette color name
set -g @theme_plugin_sessions_separator " "
set -g @theme_plugin_sessions_bind_keys "true"
```

### Datetime

```tmux
set -g @theme_plugin_datetime_format " %H:%M"
```

## License

See [LICENSE](LICENSE) file.
