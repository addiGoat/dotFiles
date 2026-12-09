return {
    {
        'nvim-telescope/telescope.nvim', version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
        },
        config = function()
            local actions = require("telescope.actions")
            require('telescope').setup {
                defaults = {
                    mappings ={
                        i = {
                            ["<esc>"] = actions.close
                        }
                    },
                },

                pickers = {
                    buffers = {
                        mappings = {
                            i = {
                                ["<C-q>"] = actions.delete_buffer
                            }
                        }
                    }
                }
            }
            -- local bind_builtin = function(picker)
            -- end
            local builtin = require("telescope.builtin")
            vim.keymap.set('n', '<Leader>ff', builtin.find_files, { desc = 'Search file names' })
            vim.keymap.set('n', '<Leader>fg', builtin.live_grep, { desc = 'Live grep project' })
            vim.keymap.set('n', '<Leader>fh', builtin.help_tags, { desc = 'Search help docs' })
            vim.keymap.set('n', '<Leader>fb', builtin.buffers, { desc = 'Search buffers' })
            vim.keymap.set("n", "<leader>f/", builtin.current_buffer_fuzzy_find, { desc = "Find in current buffer" })

            vim.keymap.set('n', '<Leader>fc', function()
                builtin.find_files {
                    cwd = vim.fn.stdpath("config")
                }
            end, { desc = 'Find files in neovim config'})
        end
    },
    {
        'nvim-telescope/telescope-ui-select.nvim',
        config = function()
            require("telescope").setup {
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown {}
                    }
                }
            }
            require("telescope").load_extension("ui-select")
        end
    }
}
