# Define the palette
carbonfox_palette = {
    "bg_0": "#161616",
    "bg_1": "#2a2a2a",
    "bg_2": "#282828",
    "dim_0": "#484848",
    "fg_0": "#dfdfe0",
    "fg_1": "#f2f4f8",
    "red": "#ee5396",
    "green": "#25be6a",
    "yellow": "#08bdba",
    "blue": "#78a9ff",
    "magenta": "#be95ff",
    "cyan": "#33b1ff",
    "orange": "#3ddbd9",
    "violet": "#be95ff",
    "br_red": "#f16da6",
    "br_green": "#46c880",
    "br_yellow": "#2dc7c4",
    "br_blue": "#8cb6ff",
    "br_magenta": "#c8a5ff",
    "br_cyan": "#52bdff",
    "br_orange": "#3ddbd9",
    "br_violet": "#c8a5ff",
}

# Prevent flake8 errors
c = c  # noqa: F821 pylint: disable=E0602,C0103
config = config  # noqa: F821 pylint: disable=E0602,C0103

# Completion background
c.colors.completion.category.bg = carbonfox_palette["bg_0"]
c.colors.completion.category.border.bottom = carbonfox_palette["bg_0"]
c.colors.completion.category.border.top = carbonfox_palette["bg_0"]
c.colors.completion.even.bg = carbonfox_palette["bg_0"]
c.colors.completion.odd.bg = carbonfox_palette["bg_0"]
c.colors.completion.item.selected.bg = carbonfox_palette["bg_1"]
c.colors.completion.item.selected.border.bottom = carbonfox_palette["bg_1"]
c.colors.completion.item.selected.border.top = carbonfox_palette["bg_1"]
c.colors.completion.scrollbar.bg = carbonfox_palette["bg_0"]

# Completion foreground
c.colors.completion.category.fg = carbonfox_palette["fg_1"]
c.colors.completion.fg = carbonfox_palette["fg_0"]
c.colors.completion.item.selected.fg = carbonfox_palette["fg_1"]
c.colors.completion.item.selected.match.fg = carbonfox_palette["red"]
c.colors.completion.match.fg = carbonfox_palette["orange"]
c.colors.completion.scrollbar.fg = carbonfox_palette["dim_0"]

# Download background
c.colors.downloads.bar.bg = carbonfox_palette["bg_0"]
c.colors.downloads.error.bg = carbonfox_palette["bg_0"]
c.colors.downloads.start.bg = carbonfox_palette["bg_0"]
c.colors.downloads.stop.bg = carbonfox_palette["bg_0"]

# Download foreground
c.colors.downloads.error.fg = carbonfox_palette["red"]
c.colors.downloads.start.fg = carbonfox_palette["fg_0"]
c.colors.downloads.stop.fg = carbonfox_palette["fg_0"]

# Hint colors
c.colors.hints.bg = carbonfox_palette["bg_0"]
c.hints.border = "1px solid" + carbonfox_palette["bg_1"]
c.colors.hints.fg = carbonfox_palette["fg_0"]
c.colors.hints.match.fg = carbonfox_palette["fg_1"]

# Keyhint colors
c.colors.keyhint.bg = carbonfox_palette["bg_0"]
c.colors.keyhint.fg = carbonfox_palette["fg_0"]
c.colors.keyhint.suffix.fg = carbonfox_palette["fg_1"]

# Message background
c.colors.messages.error.bg = carbonfox_palette["bg_0"]
c.colors.messages.error.border = carbonfox_palette["bg_0"]
c.colors.messages.info.bg = carbonfox_palette["bg_0"]
c.colors.messages.info.border = carbonfox_palette["bg_0"]
c.colors.messages.warning.bg = carbonfox_palette["bg_0"]
c.colors.messages.warning.border = carbonfox_palette["bg_0"]

# Message Foreground
c.colors.messages.error.fg = carbonfox_palette["red"]
c.colors.messages.info.fg = carbonfox_palette["fg_0"]
c.colors.messages.warning.fg = carbonfox_palette["orange"]

# Prompt colors
c.colors.prompts.bg = carbonfox_palette["bg_0"]
c.colors.prompts.border = "1px solid" + carbonfox_palette["bg_0"]
c.colors.prompts.fg = carbonfox_palette["fg_0"]
c.colors.prompts.selected.bg = carbonfox_palette["bg_1"]

# Status bar background
c.colors.statusbar.caret.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.caret.selection.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.command.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.command.private.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.insert.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.normal.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.passthrough.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.private.bg = carbonfox_palette["bg_0"]
c.colors.statusbar.progress.bg = carbonfox_palette["fg_0"]

# Status bar foreground
c.colors.statusbar.caret.fg = carbonfox_palette["magenta"]
c.colors.statusbar.caret.selection.fg = carbonfox_palette["magenta"]
c.colors.statusbar.command.fg = carbonfox_palette["fg_0"]
c.colors.statusbar.command.private.fg = carbonfox_palette["fg_0"]
c.colors.statusbar.insert.fg = carbonfox_palette["orange"]
c.colors.statusbar.normal.fg = carbonfox_palette["fg_0"]
c.colors.statusbar.passthrough.fg = carbonfox_palette["br_orange"]
c.colors.statusbar.private.fg = carbonfox_palette["fg_0"]
c.colors.statusbar.url.error.fg = carbonfox_palette["red"]
c.colors.statusbar.url.fg = carbonfox_palette["fg_0"]
c.colors.statusbar.url.hover.fg = carbonfox_palette["blue"]
c.colors.statusbar.url.success.http.fg = carbonfox_palette["green"]
c.colors.statusbar.url.success.https.fg = carbonfox_palette["green"]
c.colors.statusbar.url.warn.fg = carbonfox_palette["orange"]

# Tab bar background
c.colors.tabs.bar.bg = carbonfox_palette["bg_2"]
c.colors.tabs.even.bg = carbonfox_palette["bg_2"]
c.colors.tabs.odd.bg = carbonfox_palette["bg_2"]
c.colors.tabs.pinned.even.bg = carbonfox_palette["blue"]
c.colors.tabs.pinned.odd.bg = carbonfox_palette["blue"]
c.colors.tabs.pinned.selected.even.bg = carbonfox_palette["bg_0"]
c.colors.tabs.pinned.selected.odd.bg = carbonfox_palette["bg_0"]
c.colors.tabs.selected.even.bg = carbonfox_palette["bg_0"]
c.colors.tabs.selected.odd.bg = carbonfox_palette["bg_0"]

# Tab bar foreground
c.colors.tabs.even.fg = carbonfox_palette["fg_0"]
c.colors.tabs.odd.fg = carbonfox_palette["fg_0"]
c.colors.tabs.pinned.even.fg = carbonfox_palette["fg_0"]
c.colors.tabs.pinned.odd.fg = carbonfox_palette["fg_0"]
c.colors.tabs.pinned.selected.even.fg = carbonfox_palette["fg_1"]
c.colors.tabs.pinned.selected.odd.fg = carbonfox_palette["fg_1"]
c.colors.tabs.selected.even.fg = carbonfox_palette["fg_1"]
c.colors.tabs.selected.odd.fg = carbonfox_palette["fg_1"]

# Tab indicator
c.colors.tabs.indicator.error = carbonfox_palette["red"]
c.colors.tabs.indicator.start = carbonfox_palette["green"]
c.colors.tabs.indicator.stop = carbonfox_palette["green"]

# Loading background
c.colors.webpage.bg = carbonfox_palette["fg_0"]
