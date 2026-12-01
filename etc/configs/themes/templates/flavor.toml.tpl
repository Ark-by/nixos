# vim:fileencoding=utf-8:foldmethod=marker
#
# Цвета согласованы с темой Zed (config/zed/themes/ark-*.json):
#   UI-текст      -> ACCENT          (text.accent)
#   выделение     -> MUTED           (element.selected)
#   поверхность   -> SURFACE         (tab.active_background)
#   строки        -> ANSI2           (syntax.string)
#   ключевые слова-> ANSI5           (syntax.keyword)
#   числа         -> ORANGE          (syntax.number)
#   операторы     -> OPERATOR        (syntax.operator)
#   ошибки        -> ANSI1           (syntax.tag)
#
# Секции app.overall, indicator.padding, icon — намеренно не заданы:
#   app.overall перекрасил бы фон терминала и убил прозрачность,
#   indicator.padding — символы, icon — цвета Nerd Font.

# : Manager {{{

[mgr]
cwd = { fg = "@ACCENT@" }

# Find
find_keyword  = { fg = "@BG@", bg = "@ANSI3@", bold = true }
find_position = { fg = "@ANSI5@", bg = "reset", bold = true, italic = true }

# Symlink
symlink_target = { fg = "@MUTED2@", italic = true }

# Marker
marker_copied   = { fg = "@BG@", bg = "@ANSI2@" }
marker_cut      = { fg = "@BG@", bg = "@ANSI1@" }
marker_marked   = { fg = "@BG@", bg = "@ANSI6@" }
marker_selected = { fg = "@BG@", bg = "@ANSI3@" }
marker_symbol   = "│"

# Count
count_copied   = { fg = "@BG@", bg = "@ANSI2@" }
count_cut      = { fg = "@BG@", bg = "@ANSI1@" }
count_selected = { fg = "@BG@", bg = "@ANSI3@" }

# Border
border_symbol = "│"
border_style  = { fg = "@ANSI8@" }

# : }}}


# : Tabs {{{

[tabs]
active   = { fg = "@FG@", bg = "@SURFACE@", bold = true }
inactive = { fg = "@MUTED@", bg = "reset" }

# Separator
sep_inner = { open = "", close = "" }
sep_outer = { open = "", close = "" }

# : }}}


# : Mode {{{

[mode]

normal_main = { fg = "@BG@", bg = "@ACCENT@", bold = true }
normal_alt  = { fg = "@ACCENT@", bg = "@SURFACE@" }

# Select mode
select_main = { fg = "@BG@", bg = "@ANSI2@", bold = true }
select_alt  = { fg = "@ANSI2@", bg = "@SURFACE@" }

# Unset mode
unset_main = { fg = "@BG@", bg = "@ANSI5@", bold = true }
unset_alt  = { fg = "@ANSI5@", bg = "@SURFACE@" }

# : }}}


# : Indicator of hovered file {{{

[indicator]
parent  = { fg = "@BG@", bg = "@ACCENT@" }
current = { fg = "@BG@", bg = "@ACCENT@", bold = true }
preview = { fg = "@BG@", bg = "@ACCENT@" }

# : }}}


# : Status bar {{{

[status]
overall   = { fg = "@ACCENT@" }
sep_left  = { open = "", close = "" }
sep_right = { open = "", close = "" }

# Progress
progress_label  = { fg = "@BG@", bold = true }
progress_normal = { fg = "@ACCENT@", bg = "@SURFACE@" }
progress_error  = { fg = "@ANSI1@", bg = "@SURFACE@" }

# Permissions
perm_sep   = { fg = "@ACCENT@" }
perm_type  = { fg = "@ANSI2@" }
perm_read  = { fg = "@ANSI3@" }
perm_write = { fg = "@ANSI1@" }
perm_exec  = { fg = "@ANSI5@" }

# : }}}


# : Which {{{

[which]
border          = { fg = "@ACCENT@" }
mask            = { bg = "@BG3@" }
cand            = { fg = "@ANSI2@" }
rest            = { fg = "@ANSI7@" }
desc            = { fg = "@MUTED2@" }
separator       = "  "
separator_style = { fg = "@MUTED@" }

# : }}}


# : Confirm {{{

[confirm]
border    = { fg = "@ACCENT@" }
title     = { fg = "@ACCENT@", bold = true }
body      = { fg = "@FG@" }
list      = { fg = "@FG@" }
btn_yes   = { fg = "@BG@", bg = "@ANSI2@", bold = true }
btn_no    = { fg = "@ANSI1@" }
btn_labels = [ "  [Y]es  ", "  (N)o  " ]

# : }}}


# : Pick {{{

[pick]
border   = { fg = "@ACCENT@" }
active   = { fg = "@ACCENT@", bold = true }
inactive = { fg = "@MUTED2@" }

# : }}}


# : Input {{{

[input]
border   = { fg = "@ACCENT@" }
title    = { fg = "@MUTED2@" }
value    = { fg = "@FG@" }
hint     = { fg = "@MUTED@", italic = true }
selected = { reversed = true }

# : }}}


# : Completion {{{

[cmp]
border   = { fg = "@ACCENT@" }
active   = { fg = "@ACCENT@", bold = true }
inactive = { fg = "@MUTED2@" }

# : }}}


# : Tasks {{{

[tasks]
border  = { fg = "@ACCENT@" }
title   = { fg = "@MUTED2@" }
hovered = { fg = "@ACCENT@", underline = true }

# : }}}


# : Help {{{

[help]
border  = { fg = "@ACCENT@" }
chord   = { fg = "@ANSI2@" }
action  = { fg = "@FG@" }
hovered = { reversed = true, bold = true }

# : }}}


# : Spotter {{{

[spot]
border   = { fg = "@ACCENT@" }
title    = { fg = "@ACCENT@" }
tbl_col  = { fg = "@ANSI2@" }
tbl_cell = { fg = "@FG@", bg = "@SURFACE@" }

# : }}}


# : Notify {{{

[notify]
title_info  = { fg = "@ANSI6@" }
title_warn  = { fg = "@ANSI3@" }
title_error = { fg = "@ANSI1@" }

# : }}}


# : File-specific styles {{{

[filetype]

rules = [
	# Images — как constant/number в Zed
	{ mime = "image/*", fg = "@ORANGE@" },

	# Media
	{ mime = "video/*", fg = "@ANSI1@" },
	{ mime = "audio/*", fg = "@ANSI1@" },

	# Archives — как keyword
	{ mime = "application/zip",             fg = "@ANSI5@" },
	{ mime = "application/x-tar",           fg = "@ANSI5@" },
	{ mime = "application/x-bzip*",         fg = "@ANSI5@" },
	{ mime = "application/x-bzip2",         fg = "@ANSI5@" },
	{ mime = "application/x-7z-compressed", fg = "@ANSI5@" },
	{ mime = "application/x-rar",           fg = "@ANSI5@" },
	{ mime = "application/x-xz",            fg = "@ANSI5@" },

	# Documents — как string
	{ mime = "application/doc",      fg = "@ANSI2@" },
	{ mime = "application/epub+zip", fg = "@ANSI2@" },
	{ mime = "application/pdf",      fg = "@ANSI2@" },
	{ mime = "application/rtf",      fg = "@ANSI2@" },
	{ mime = "application/vnd.*",    fg = "@ANSI2@" },

	# Special files
	{ mime = "*", is = "orphan", fg = "@BG@", bg = "@ANSI1@", bold = true },
	{ mime = "application/*exec*", fg = "@ANSI1@" },

	# Fallback: обычные файлы — как variable/property, каталоги — как function
	{ url = "*",  fg = "@FG@" },
	{ url = "*/", fg = "@ACCENT@" },
]

# : }}}


# : Icons {{{

# Цвета иконок — из палитры, чтобы папки и спецпапки не оставались дефолтными.
[icon]
dirs = [
	{ name = ".config",     text = "", fg = "@ORANGE@" },
	{ name = ".git",        text = "", fg = "@ANSI1@" },
	{ name = ".github",     text = "", fg = "@ACCENT@" },
	{ name = ".npm",        text = "", fg = "@ANSI1@" },
	{ name = "Desktop",     text = "", fg = "@ANSI6@" },
	{ name = "Development", text = "", fg = "@ANSI2@" },
	{ name = "Documents",   text = "", fg = "@ANSI6@" },
	{ name = "Downloads",   text = "", fg = "@ANSI2@" },
	{ name = "Library",     text = "", fg = "@ANSI3@" },
	{ name = "Movies",      text = "", fg = "@ANSI5@" },
	{ name = "Music",       text = "", fg = "@ANSI5@" },
	{ name = "Pictures",    text = "", fg = "@TEAL@" },
	{ name = "Public",      text = "", fg = "@ANSI7@" },
	{ name = "Videos",      text = "", fg = "@ANSI5@" },
]

conds = [
	# Special files
	{ if = "orphan", text = "", fg = "@ANSI1@" },
	{ if = "link",   text = "", fg = "@MUTED2@" },
	{ if = "block",  text = "", fg = "@ANSI3@" },
	{ if = "char",   text = "", fg = "@ANSI3@" },
	{ if = "fifo",   text = "", fg = "@ANSI3@" },
	{ if = "sock",   text = "", fg = "@ANSI3@" },
	{ if = "sticky", text = "", fg = "@ANSI3@" },
	{ if = "dummy",  text = "", fg = "@ANSI1@" },

	# Fallback
	{ if = "dir & hovered", text = "", fg = "@ACCENT@" },
	{ if = "dir",           text = "", fg = "@ACCENT@" },
	{ if = "exec",          text = "", fg = "@ANSI2@" },
	{ if = "!dir",          text = "", fg = "@FG@" },
]

# : }}}
