# ~/.config/fish/conf.d/ark-theme.fish
# Генерируется `set-theme` из палитры «Dracula».
# Применяется в новых сессиях fish (открой новый терминал).

# --- Основные цвета ---
set -g fish_color_normal '#f8f8f2'
set -g fish_color_command '#bd93f9'
set -g fish_color_param '#f8f8f2'
set -g fish_color_comment '#6272a4'
set -g fish_color_error '#ff5555'
set -g fish_color_escape '#8be9fd'
set -g fish_color_operator '#ff79c6'
set -g fish_color_quote '#50fa7b'
set -g fish_color_redirection '#ff79c6'
set -g fish_color_end '#ff79c6'
set -g fish_color_valid_path --underline

# --- Подсказки и выделение ---
set -g fish_color_autosuggestion '#6272a4'
set -g fish_color_selection --background='#44475a'
set -g fish_color_search_match --background='#f1fa8c'
set -g fish_color_history_current --bold

# --- Промпт ---
set -g fish_color_cwd '#bd93f9'
set -g fish_color_user '#50fa7b'
set -g fish_color_host '#ff79c6'
set -g fish_color_host_remote '#ff79c6'
set -g fish_color_cancel '#ff5555'

# --- Pager (автодополнение) ---
set -g fish_pager_color_completion '#f8f8f2'
set -g fish_pager_color_description '#7a86b8'
set -g fish_pager_color_prefix '#bd93f9' --bold
set -g fish_pager_color_progress '#6272a4'
set -g fish_pager_color_selected_background --background='#44475a'
set -g fish_pager_color_selected_description '#f8f8f2'
