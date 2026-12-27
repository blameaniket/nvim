return {
    -- {
    --     "atlas.nvim",
    --     lazy = true,
    --     dir = "~/dev/atlastheme",
    --     -- lazy = false,
    --     -- priority = 1000,
    --     config = function()
    --         require('atlas').setup({
    --             variant = "main",
    --             disable_background = true,
    --         })
    --         -- vim.cmd([[color atlas]])
    --     end
    -- },
    { 'ThunderBoltCODMYT/gruber-darker.vim', lazy = true },
    {
        "sainnhe/gruvbox-material",
        lazy = true,
        config = function()
            vim.g.gruvbox_material_enable_italic = true
            vim.g.gruvbox_material_better_performance = 1
            vim.g.gruvbox_material_background = "soft"
        end
    },
    {
        "oskarnurm/koda.nvim",
        lazy = true,
        -- lazy = false, -- make sure we load this during startup if it is your main colorscheme
        -- priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
            -- require("koda").setup({ transparent = true })
            -- vim.cmd("colorscheme koda")
        end,
    },
    {
        "RRethy/base16-nvim",
        lazy = true,
        -- lazy = false,
        -- priority = 1000,
        config = function()
            require('base16-colorscheme').with_config({
                telescope = false,
            })

            -- vim.cmd([[color base16-vesper]])
        end
    },
    {
        'projekt0n/github-nvim-theme',
        name = 'github-theme',
        lazy = true, -- make sure we load this during startup if it is your main colorscheme
        -- priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
            require('github-theme').setup({
            })

            vim.cmd('colorscheme github_dark_default')
        end,
    },
    { 
        "folke/tokyonight.nvim", 
        lazy = true,
        config = function()
            require("tokyonight").setup({
                style = "moon", -- The theme comes in three styles, `storm`, a darker variant `night` and `day`
                light_style = "day", -- The theme is used when the background is set to light
                transparent = true, -- Enable this to disable setting the background color
                terminal_colors = true, -- Configure the colors used when opening a `:terminal` in Neovim
                styles = {
                    -- Style to be applied to different syntax groups
                    -- Value is any valid attr-list value for `:help nvim_set_hl`
                    comments = { italic = true },
                    keywords = { italic = true },
                    functions = {},
                    variables = {},
                    -- Background styles. Can be "dark", "transparent" or "normal"
                    sidebars = "dark", -- style for sidebars, see below
                    floats = "dark", -- style for floating windows
                },
                day_brightness = 0.3, -- Adjusts the brightness of the colors of the **Day** style. Number between 0 and 1, from dull to vibrant colors
                dim_inactive = false, -- dims inactive windows
                lualine_bold = false, -- When `true`, section headers in the lualine theme will be bold

                --- You can override specific color groups to use other groups or a hex color
                --- function will be called with a ColorScheme table
                ---@param colors ColorScheme
                on_colors = function(colors) end,

                --- You can override specific highlights to use other groups or a hex color
                --- function will be called with a Highlights and ColorScheme table
                ---@param highlights tokyonight.Highlights
                ---@param colors ColorScheme
                on_highlights = function(highlights, colors) end,

                cache = true, -- When set to true, the theme will be cached for better performance

                ---@type table<string, boolean|{enabled:boolean}>
                plugins = {
                    -- enable all plugins when not using lazy.nvim
                    -- set to false to manually enable/disable plugins
                    all = package.loaded.lazy == nil,
                    -- uses your plugin manager to automatically enable needed plugins
                    -- currently only lazy.nvim is supported
                    auto = true,
                    -- add any plugins here that you want to enable
                    -- for all possible plugins, see:
                    --   * https://github.com/folke/tokyonight.nvim/tree/main/lua/tokyonight/groups
                    -- telescope = true,
                },
            })
        end,
    },
    {
        "ellisonleao/gruvbox.nvim",
        lazy = true,
        config = function()
            require("gruvbox").setup({
                terminal_colors = true, -- add neovim terminal colors
                undercurl = true,
                underline = false,
                bold = true,
                italic = {
                    strings = false,
                    emphasis = false,
                    comments = false,
                    operators = false,
                    folds = false,
                },
                strikethrough = true,
                invert_selection = false,
                invert_signs = false,
                invert_tabline = false,
                invert_intend_guides = false,
                inverse = true, -- invert background for search, diffs, statuslines and errors
                contrast = "", -- can be "hard", "soft" or empty string
                palette_overrides = {},
                overrides = {},
                dim_inactive = false,
                transparent_mode = true,
            })

        end,
    },

    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require('kanagawa').setup({
                compile = true,
                transparent = true,
                colors = {                   -- add/modify theme and palette colors
                    palette = {},
                    theme = {
                        all = {
                            ui = {
                                bg_gutter = "none"
                            }
                        }
                    },
                },
                background = {               -- map the value of 'background' option to a theme
                    dark = "dragon",           -- try "dragon" !
                    light = "lotus"
                },
                overrides = function(colors) -- add/modify highlights
                    local theme = colors.theme

                    return {
                        NormalFloat = { bg = "none" },
                        FloatBorder = { bg = "none" },
                        FloatTitle = { bg = "none" },

                        -- Save an hlgroup with dark background and dimmed foreground
                        -- so that you can use it where your still want darker windows.
                        -- E.g.: autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
                        NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },

                        -- Popular plugins that open floats will link to NormalFloat by default;
                        -- set their background accordingly if you wish to keep them dark and borderless
                        LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
                        MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },

                        TelescopeSelectionCaret = { fg = "white", bg = "NONE" },                        

                        Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },  -- add `blend = vim.o.pumblend` to enable transparency
                        PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
                        PmenuSbar = { bg = theme.ui.bg_m1 },
                        PmenuThumb = { bg = theme.ui.bg_p2 },
                    }
                end    

            })

            vim.cmd([[colorscheme kanagawa]])
        end
    },
    {
        "rose-pine/neovim",
        lazy = true,
        name = "rose-pine",
        config = function()
            require('rose-pine').setup({
                disable_background = true,
                styles = {
                    italic = false,
                },
            })
        end
    },
}
