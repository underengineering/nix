---@type LazySpec
return {
    -- Replaced by heirline
    { "nvim-lualine/lualine.nvim", enabled = false },
    {
        "nvim-mini/mini.icons",
        -- Use the real nvim-web-devicons, tiny-devicons-auto-colors recolors it
        init = function() end,
    },
    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
    },
    {
        "rachartier/tiny-devicons-auto-colors.nvim",
        event = "VeryLazy",
        dependencies = {
            "nvim-tree/nvim-web-devicons"
        },
        config = function()
            local colors = {}
            for _, v in pairs(require("gruvbox").palette) do
                colors[#colors + 1] = v
            end
            require("tiny-devicons-auto-colors").setup({
                colors = colors
            })
        end,
    },
    {
        "rebelot/heirline.nvim",
        config = require "plugins/configs/heirline",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "lewis6991/gitsigns.nvim",
        },
    },
    {
        "goolord/alpha-nvim",
        config = require "plugins/configs/alpha"
    },
    {
        "folke/noice.nvim",
        opts = {
            lsp = {
                signature = { enabled = false },
            },
            presets = {
                inc_rename = true,
                lsp_doc_border = true,
            }
        },
    },
    {
        "folke/snacks.nvim",
        ---@type snacks.Config
        opts = {
            -- Replaced by alpha
            dashboard = { enabled = false },
            -- Replaced by indent-blankline
            indent = { enabled = false },
            scroll = { enabled = false },
            lazygit = {
                win = {
                    wo = {
                        winhighlight = "NormalFloat:Normal",
                    },
                },
            },
        },
        keys = {
            {
                "<Leader>g",
                function()
                    Snacks.lazygit.open()
                end,
                desc = "Open lazygit"
            }
        }
    },
    {
        "petertriho/nvim-scrollbar",
        event = "BufReadPost",
        opts = {
            exclude = {
                filetypes = { notify = true },
            },
            scrollbar = {
                visibility = "all",
                hide_if_all_visible = true,
                thumb = {
                    highlight = "BufferLineTabSelected",
                },
            },
        },
    },
    {
        "underengineering/ccc.nvim",
        event = "BufReadPost",
        keys = {
            { "<Leader>cp", "<Cmd>CccPick<CR>", desc = "Pick color" },
        },
        opts = {
            highlighter = {
                auto_enable = true,
                lsp = true,
            }
        },
    },
    {
        "HiPhish/rainbow-delimiters.nvim",
        vscode = true,
        event = { "BufEnter", "VeryLazy" },
        config = require "plugins.configs.rainbow-delimiters"
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        event = "BufEnter",
        config = require "plugins/configs/indent-blankline",
    },
    {
        "lukas-reineke/virt-column.nvim",
        event = "BufEnter",
        opts = {},
    },
    {
        "akinsho/bufferline.nvim",
        keys = {
            -- Conflicts with <Leader>b (file manager)
            { "<leader>bp", false },
            { "<leader>bP", false },
            { "<leader>br", false },
            { "<leader>bl", false },
            { "<leader>bj", false },
            { "<C-,>",      "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer",              silent = true },
            { "<C-.>",      "<Cmd>BufferLineCycleNext<CR>", desc = "Next buffer",              silent = true },
            { "<C-;>",      "<Cmd>BufferLineMovePrev<CR>",  desc = "Move buffer to the left",  silent = true },
            { "<C-'>",      "<Cmd>BufferLineMoveNext<CR>",  desc = "Move buffer to the right", silent = true },
            { "<Leader>po", "<Cmd>BufferLinePick<CR>",      desc = "Pick buffer to open",      silent = true },
            { "<Leader>pc", "<Cmd>BufferLinePickClose<CR>", desc = "Pick buffer to close",     silent = true },
        },
        opts = {
            options = {
                separator_style = "thin",
                always_show_bufferline = true,
            },
        },
    }
}
