-- which-key groups that clash with my single-key leader mappings
local REMOVED_WK_GROUPS = {
    ["<leader>b"] = true,
    ["<leader>g"] = true,
    ["<leader>gh"] = true,
    ["<leader>w"] = true,
}

---@type LazySpec
return {
    {
        "stevearc/profile.nvim"
    },
    {
        "nvim-treesitter/nvim-treesitter",
        opts = {
            ensure_installed = {
                "sql",
                "slint",
                "wgsl",
                "dockerfile",
                "cpp",
                "rust",
                "css",
                "svelte",
                "nix",
            },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        opts = {
            move = {
                keys = {
                    goto_next_start = { ["]m"] = "@function.outer", ["]]"] = "@class.outer" },
                    goto_next_end = { ["]M"] = "@function.outer", ["]["] = "@class.outer" },
                    goto_previous_start = { ["[m"] = "@function.outer", ["[["] = "@class.outer" },
                    goto_previous_end = { ["[M"] = "@function.outer", ["[]"] = "@class.outer" },
                },
            },
        },
    },
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-telescope/telescope-ui-select.nvim",
            "debugloop/telescope-undo.nvim",
            "Marskey/telescope-sg"
        },
        keys = {
            -- Conflicts with my git/lazygit mapping
            { "<leader>gc", false },
            { "<leader>gl", false },
            { "<leader>gs", false },
            { "<leader>gS", false },
            -- Conflicts with iron.nvim
            { "<leader>sc", false },
            { "<Leader>tb", "<Cmd>Telescope buffers<CR>",     desc = "Find a buffer",                 silent = true },
            { "<Leader>tf", "<Cmd>Telescope find_files<CR>",  desc = "Find a file",                   silent = true },
            { "<Leader>tg", "<Cmd>Telescope live_grep<CR>",   desc = "Find in files",                 silent = true },
            { "<Leader>ta", "<Cmd>Telescope ast_grep<CR>",    desc = "Find in files using ast-grep",  silent = true },
            { "<Leader>td", "<Cmd>Telescope definitions<CR>", desc = "Find a definition",             silent = true },
            { "<Leader>tu", "<Cmd>Telescope undo<CR>",        desc = "List undo history",             silent = true },
            { "<Leader>tr", "<Cmd>Telescope resume<CR>",      desc = "Resumes last telescope search", silent = true },
            {
                "<Leader>t/",
                function()
                    local themes = require("telescope.themes")
                    require("telescope.builtin").current_buffer_fuzzy_find(themes.get_dropdown {
                        winblend = 10,
                        previewer = false,
                    })
                end,
                desc = "Find in current buffer",
                silent = true
            }
        },
        opts = function(_, opts)
            opts.extensions = {
                ["ui-select"] = {
                    require("telescope.themes").get_dropdown {
                        layout_strategy = "vertical",
                        layout_config = {
                            prompt_position = "bottom",
                            vertical = {
                                width = 0.5,
                                height = 0.4,
                            }
                        }
                    }
                },
                ast_grep = {
                    command = {
                        "ast-grep",
                        "run",
                        "--json=stream",
                    },
                    grep_open_files = false,
                    lang = nil,
                }
            }
        end,
        config = function(_, opts)
            local telescope = require("telescope")
            telescope.setup(opts)
            telescope.load_extension("ui-select")
            telescope.load_extension("undo")
            telescope.load_extension("ast_grep")
        end,
    },
    {
        "folke/which-key.nvim",
        opts = function(_, opts)
            for _, spec in ipairs(opts.spec) do
                for i = #spec, 1, -1 do
                    if type(spec[i]) == "table" and REMOVED_WK_GROUPS[spec[i][1]] then
                        table.remove(spec, i)
                    end
                end
            end
            table.insert(opts.spec, {
                { "<leader>l", group = "lsp" },
                { "<leader>t", group = "telescope" },
                { "<leader>p", group = "buffer pick" },
                { "<leader>r", group = "repl" },
            })
        end,
    },
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            -- LazyVim's <leader>gh* hunk mappings clash with <leader>g (lazygit)
            on_attach = function(buffer)
                local gs = package.loaded.gitsigns

                local function map(mode, l, r, desc)
                    vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
                end

                map("n", "]h", function()
                    if vim.wo.diff then
                        vim.cmd.normal { "]c", bang = true }
                    else
                        gs.nav_hunk("next")
                    end
                end, "Next Hunk")
                map("n", "[h", function()
                    if vim.wo.diff then
                        vim.cmd.normal { "[c", bang = true }
                    else
                        gs.nav_hunk("prev")
                    end
                end, "Prev Hunk")
                map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")
                map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")
                map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")
            end,
        },
    },
    {
        "nvim-mini/mini.files",
        dependencies = {
            "antosha417/nvim-lsp-file-operations",
        },
        keys = {
            { "<Leader>b", function() require("mini.files").open() end, desc = "Open file manager", silent = true }
        },
        opts = {
        },
        config = function(_, opts)
            require("mini.files").setup(opts)

            local lsp_file_operations = require("lsp-file-operations")
            local modules = {
                create = lsp_file_operations.create,
                delete = lsp_file_operations.delete,
                rename = lsp_file_operations.rename,
            }

            vim.api.nvim_create_autocmd("User", {
                pattern = { "MiniFilesActionCreate", "MiniFilesActionDelete", "MiniFilesActionRename" },
                callback = function(event)
                    local module = modules[event.data.action]
                    if not module then return end

                    local old_name = event.data.from
                    local new_name = event.data.to
                    if old_name and new_name then
                        module.callback({ old_name = old_name, new_name = new_name })
                    else
                        module.callback({ fname = old_name or new_name })
                    end
                end
            })
        end,
    },
    -- Replaced by auto-session
    { "folke/persistence.nvim", enabled = false },
    {
        "rmagatti/auto-session",
        dependencies = {
            "nvim-telescope/telescope.nvim"
        },
        keys = {
            {
                "<Leader>ts",
                function()
                    require("auto-session.session-lens").search_session()
                end,
                desc = "Lens sessions"
            }
        },
        init = function()
            -- Don't store fold state in sessions, folds come from treesitter/LSP
            vim.opt.sessionoptions:remove "folds"
        end,
        opts = {
            log_level = "error",
            suppressed_dirs = { "~/", "~/Downloads", "/" },
            auto_restore = true,
            post_restore_cmds = {
                -- Sessions saved before LazyVim contain `setlocal foldlevel=0`
                function()
                    for _, win in ipairs(vim.api.nvim_list_wins()) do
                        vim.wo[win].foldlevel = 99
                    end
                end,
            },
        },
        lazy = false
    },
    {
        "kwkarlwang/bufresize.nvim",
        event = "VeryLazy",
        opts = {},
    },
    {
        "iamcco/markdown-preview.nvim",
        ft = "markdown",
        config = function()
            vim.g.mkdp_filetypes = { "markdown" }
            vim.g.mkdp_open_ip = "127.0.0.1"
            vim.g.mkdp_port = "8001"
        end,
        build = "cd app && yarn install",
    },
}
