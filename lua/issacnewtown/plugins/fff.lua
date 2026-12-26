return {
    'dmtrKovalenko/fff',
    build = function()
        require("fff.download").download_or_build_binary()
    end,
    lazy = false,
    config = function()
        require('fff').setup({
            base_path = vim.fn.getcwd(),
            mapped_index = nil, -- optional saved .fff index for this directory
            prompt = '> ',
            title = 'FFFiles',
            max_results = 100,
            max_threads = 4,
            lazy_sync = true,
            prompt_vim_mode = false,
            wrap_around = false, -- true to wrap the cursor around when moving past the first/last item
            follow_symlinks = false,
            -- Allow indexing the user's $HOME directory. Enabled by default.
            -- Disable if you strictly sure you don't want this, as it makes whole fff error hard
            enable_home_dir_scanning = true,
            -- Allow indexing a filesystem root (e.g. `/`, `C:\`). Disabled by default
            enable_fs_root_scanning = false,
            layout = {
                height = 0.8,
                width = 0.8,
                prompt_position = 'bottom',   -- or 'top'
                preview_position = 'right',   -- 'left' | 'right' | 'top' | 'bottom'
                preview_size = 0.5,
                -- Border style for the picker windows. Leave unset (nil) to follow the
                -- global `vim.o.winborder`; set it to override fff's borders independently.
                border = 'none', -- 'single' | 'double' | 'rounded' | 'solid' | 'shadow' | 'none'
                -- border = {
                    --   { ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ' },
                    --   { ' ', ' ', ' ', ' ', ' ' },
                    -- },

                    flex = { size = 130, wrap = 'top' },
                    min_list_height = 10, --  do not display anything except the list below this threshold
                    show_scrollbar = true,
                    show_file_count = true, -- false hides the matched/total file count next to the prompt
                    title_position = 'left', -- 'left' | 'center' | 'right'
                    filename_position = 'left', -- preview title (file path) alignment: 'left' | 'center' | 'right'
                    path_shorten_strategy = 'middle', -- 'middle' | 'middle_number' | 'end' | 'start'
                    -- 'center' | 'top' | 'bottom' | 'left' | 'right' | 'top_left' | 'top_right' | 'bottom_left' | 'bottom_right'
                    anchor = 'center',
                    show_path_first = true, -- true renders results as `path/to/file` instead of `file path/to`
                },
                -- find_files specific rendering
                file_picker = {
                    current_file_label = '(current)', -- virtual text marking the buffer the picker was opened from
                    fuzzy_query_highlighting = false, -- true to highlight fuzzy query matches, not just the literal query
                },
                preview = {
                    enabled = true,
                    max_size = 10 * 1024 * 1024,
                    chunk_size = 8192,
                    binary_file_threshold = 1024,
                    imagemagick_info_format_str = '%m: %wx%h, %[colorspace], %q-bit',
                    line_numbers = false,
                    cursorlineopt = 'both',
                    wrap_lines = false,
                    filetypes = {
                        svg = { wrap_lines = true },
                        markdown = { wrap_lines = true },
                        text = { wrap_lines = true },
                    },
                },
                keymaps = {
                    close = '<Esc>',
                    select = '<CR>',
                    select_split = '<C-s>',
                    select_vsplit = '<C-v>',
                    select_tab = '<C-t>',
                    move_up = { '<Up>', '<C-p>' },
                    move_down = { '<Down>', '<C-n>' },
                    preview_scroll_up = '<C-u>',
                    preview_scroll_down = '<C-d>',
                    toggle_debug = '<F2>',
                    cycle_grep_modes = '<S-Tab>',
                    insert_newline_escape = '<C-CR>',
                    -- grep mode only: jump cursor to first match of next/prev file group
                    grep_jump_to_next_file = { '<C-A-n>', '<A-Down>' },
                    grep_jump_to_prev_file = { '<C-A-p>', '<A-Up>' },
                    cycle_previous_query = '<C-Up>',
                    cycle_forward_query = '<C-Down>',
                    -- unbound by default, wipes the whole input line
                    -- clear_query = '<C-u>', -- overrides preview_scroll_up in insert mode
                    toggle_select = '<Tab>',
                    send_to_quickfix = '<C-q>',
                    focus_list = '<leader>l',
                    focus_preview = '<leader>p',
                },
                -- extra keymaps for the picker input, keyed by mode, applied over the built-ins
                mappings = {
                    -- i = { ['<A-BS>'] = function() vim.api.nvim_input('<C-w>') end },
                },
                frecency = {
                    enabled = false,
                    db_path = vim.fn.stdpath('cache') .. '/fff_nvim',
                },
                history = {
                    enabled = false,
                    db_path = vim.fn.stdpath('data') .. '/fff_queries',
                    min_combo_count = 3,
                    combo_boost_score_multiplier = 100,
                },
                git = {
                    status_text_color = false, -- true to color filenames by git status
                    -- 'while_open' pauses git status while the picker is closed and refreshes it on open,
                    -- 'always' tracks every change in the background, 'manual' updates only on :FFFRefreshGit
                    status_updates = 'while_open',
                    -- files that participated in the last N configured commits will get scoring bonus
                    recency = {
                        enabled = true, -- boost files from recent commits of the current branch
                        max_commits = 10, -- analyze the last N branch-specific commits
                        max_files_per_commit = 50, -- skip bulk commits touching more files than this
                    },
                },
                select = {
                    -- Return winid to open the chosen file in, or nil to open in the original window
                    select_window = function(current_buf, action) --[[ default impl ]] end,
                },
                grep = {
                    max_file_size = 10 * 1024 * 1024,
                    max_matches_per_file = 100,
                    smart_case = true,
                    casing = nil, -- 'smart' | 'sensitive' | 'insensitive'; overrides smart_case when set
                    time_budget_ms = 150,
                    enforce_time_budget = false, -- apply time_budget_ms even before anything matched (off = zero-match queries scan everything)
                    modes = { 'plain', 'regex', 'fuzzy', 'definition_only' },
                    trim_whitespace = false,
                    classify_definitions = false, -- show matching definitions first within each page
                    enable_filename_constraint = false, -- treat filename-like tokens (e.g. `score.rs`) in a grep query as a file-path filter scoping the search; off = searched as literal text
                    location_format = ':%d:%d', -- printf format for line:col prefix in grep results, e.g. ':%d' for line-only
                },
                suggestions = {
                    enabled = true, -- when a query has no results, look them up in the other mode (files <-> grep) and show as a hint
                    grep_time_budget_ms = 50, -- hard cap for the grep hint in file mode; it is skipped until content indexing finishes
                },
                debug = {
                    enabled = false, -- show the file info panel next to the preview
                    show_scores = false, -- inline scores in the file list
                    -- Per-section toggles for the file info panel. Accepts a boolean shorthand
                    -- (`show_file_info = true|false`) to flip everything at once. The panel
                    -- adapts to width: narrow renders sections vertically, wide renders them
                    -- as a two-column grid. Disable a section to also shrink the panel.
                    show_file_info = {
                        file_info = true, -- size, type, git status, frecency
                        score_breakdown = true, -- total + match type, bonuses, modifiers, penalty
                        -- modified + accessed timestamps; pass a table to hide individual rows:
                        --   timings = { modified = false, accessed = true }
                        timings = true,
                        full_path = true, -- relative path at the bottom (wraps if too long)
                    },
                },
                logging = {
                    enabled = true,
                    -- logs will be written in a parent directory of this file path in files like
                    -- `<stem>+<UTC-timestamp>+<pid>.<ext>`. Run :FFFOpenLog to open current one
                    log_file = vim.fn.stdpath('log') .. '/fff.log',
                    log_level = 'info',
                    retain_runs = 20,
                },
            })

            vim.keymap.set("n", "<C-p>", require('fff').find_files)
            vim.keymap.set("n", "<leader>w", require('fff').live_grep)
        end
    }
