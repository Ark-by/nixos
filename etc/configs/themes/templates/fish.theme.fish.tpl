# ~/.config/fish/conf.d/ark-theme.fish
# Генерируется `set-theme` из палитры «@TITLE@».
# Применяется в новых сессиях fish (открой новый терминал).

# --- Основные цвета ---
set -g fish_color_normal '@FG@'
set -g fish_color_command '@ACCENT@'
set -g fish_color_param '@ANSI7@'
set -g fish_color_comment '@MUTED@'
set -g fish_color_error '@ANSI1@'
set -g fish_color_escape '@ANSI6@'
set -g fish_color_operator '@OPERATOR@'
set -g fish_color_quote '@ANSI2@'
set -g fish_color_redirection '@ANSI5@'
set -g fish_color_end '@OPERATOR@'
set -g fish_color_valid_path --underline

# --- Подсказки и выделение ---
set -g fish_color_autosuggestion '@MUTED@'
set -g fish_color_selection --background='@SURFACE@'
set -g fish_color_search_match --background='@ANSI3@'
set -g fish_color_history_current --bold

# --- Промпт ---
set -g fish_color_cwd '@ACCENT@'
set -g fish_color_user '@ANSI2@'
set -g fish_color_host '@ANSI5@'
set -g fish_color_host_remote '@ANSI5@'
set -g fish_color_cancel '@ANSI1@'

# --- Pager (автодополнение) ---
set -g fish_pager_color_completion '@FG@'
set -g fish_pager_color_description '@MUTED2@'
set -g fish_pager_color_prefix '@ACCENT@' --bold
set -g fish_pager_color_progress '@MUTED@'
set -g fish_pager_color_selected_background --background='@SURFACE@'
set -g fish_pager_color_selected_description '@FG@'
