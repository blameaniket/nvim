return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        -- { 'nvim-mini/mini.icons', version = '*' },
        -- "https://github.com/nvim-tree/nvim-web-devicons"
    },
    config = function()
        local actions = require("telescope.actions")
        local action_layout = require("telescope.actions.layout")
        require('telescope').setup({
            defaults = {
                previewer = false,
                borderchars = { "", "", "", "", "", "", "", "" },
                -- file_ignore_patterns = {
                --     "^.git/",
                --     "node_modules/",
                --     "%.pyc$",
                --     "__pycache__/",
                -- },
                -- above are for linux or unix based filesystems with dir/
                -- windows friendly file ignore patters below
                file_ignore_patterns = {
                    "^.git[/\\]",
                    "^.zig%-cache[/\\]",
                    "node_modules[/\\]",
                    "%.pyc$",
                    "__pycache__[/\\]",
                },
                mappings = {
                    n = {
                        ["<M-p>"] = action_layout.toggle_preview,
                    },
                    i = {
                        ["<M-p>"] = action_layout.toggle_preview,
                    },
                }
            }
        })

        require('telescope').load_extension('fzf')
        -- require("telescope").load_extension('harpoon')

        -- require("nvim-web-devicons").setup({})
        -- require('mini.icons').setup()
        -- require('mini.icons').mock_nvim_web_devicons()

        local builtin = require("telescope.builtin")
        local themes = require("telescope.themes")

        vim.keymap.set("n", "<C-p>", function ()
            local opts = {
                previewer = false,
                hidden = true,
                no_ignore = true,
                borderchars = { "", "", "", "", "", "", "", "" },
            }

            builtin.find_files(opts)
        end)

        vim.keymap.set("n", "<M-b>", function()
            local opts = {
                previewer = false,
                borderchars = { "", "", "", "", "", "", "", "" },
            }
            builtin.buffers(themes.get_dropdown(opts))
            -- builtin.buffers()
        end)
        vim.keymap.set("n", "<M-h>", builtin.help_tags)
        vim.keymap.set('n', '<leader>W', function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end)
        vim.keymap.set('n', '<C-s>', function()
            local opts = {
                previewer = false,
                layout_strategy = "bottom_pane",
                sorting_strategy = "ascending",
                layout_config = {
                    height = 15,
                    prompt_position = "bottom",
                }
            }
            builtin.current_buffer_fuzzy_find(opts)
        end)

        vim.keymap.set("n", "<M-x>", function()
            -- local opts = {
            --     layout_strategy = "bottom_pane",
            --     layout_config = {
            --         height = 15,
            --         prompt_position = "bottom",
            --     }
            -- }
            -- builtin.builtin(opts)
            builtin.colorscheme(themes.get_dropdown())
        end)


        -- vim.keymap.set("n", "<C-f>", function()
        --     local opts = {
        --         previewer = false,
        --         hidden = true,
        --     }
        --     require("telescope").extensions.harpoon.marks(themes.get_dropdown(opts))
        -- end, { desc = "Harpoon marks with custom layout" })


        require("issacnewtown.telescope.multigrep").setup()
        -- require("issacnewtown.telescope.command_palette").setup()
    end
}
