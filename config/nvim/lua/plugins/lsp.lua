-- Language servers are provided by nix (modules/users/applications/neovim)
local servers = {
    "gopls",
    "golangci_lint_ls",

    "basedpyright",
    "ruff",

    "cssls",
    "eslint",
    "html",
    "svelte",
    "tailwindcss",

    "clangd",
    "cmake",

    "zls",
    "nil_ls",
    "lua_ls",

    "taplo",
    "yamlls",
    "jsonls",
    "slint_lsp",
}

---@type LazySpec
return {
    -- Tools are installed with nix
    { "mason-org/mason.nvim",           enabled = false },
    { "mason-org/mason-lspconfig.nvim", enabled = false },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "b0o/schemastore.nvim",
        },
        opts = function(_, opts)
            local utils = require("utils")

            opts.diagnostics = vim.tbl_deep_extend("force", opts.diagnostics, {
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = utils.diagnostic_signs.error,
                        [vim.diagnostic.severity.WARN] = utils.diagnostic_signs.warn,
                        [vim.diagnostic.severity.INFO] = utils.diagnostic_signs.info,
                        [vim.diagnostic.severity.HINT] = utils.diagnostic_signs.hint,
                    },
                },
                virtual_text = { prefix = "●" },
                update_in_insert = true,
                float = {
                    focused = false,
                    style = "minimal",
                    border = "rounded",
                    source = true,
                    header = "",
                    prefix = ""
                },
            })

            vim.list_extend(opts.servers["*"].keys, {
                -- Glance owns these
                { "gD",    false },
                -- mini.operators replace
                { "gr",    false },
                -- Treesitter class motions
                { "]]",    false },
                { "[[",    false },
                -- LuaSnip expand
                { "<c-k>", false, mode = "i" },
            })

            for _, server in ipairs(servers) do
                if opts.servers[server] == nil then
                    opts.servers[server] = {}
                end
            end

            opts.servers.lua_ls = vim.tbl_deep_extend("force", opts.servers.lua_ls or {}, {
                settings = {
                    Lua = {
                        telemetry = {
                            enable = false
                        }
                    }
                }
            })

            opts.servers.svelte = vim.tbl_deep_extend("force", opts.servers.svelte, {
                capabilities = {
                    workspace = {
                        didChangeWatchedFiles = { dynamicRegistration = true }
                    }
                }
            })

            opts.servers.jsonls = vim.tbl_deep_extend("force", opts.servers.jsonls, {
                settings = {
                    json = {
                        schemas = require("schemastore").json.schemas(),
                        validate = { enable = true }
                    }
                }
            })

            opts.servers.yamlls = vim.tbl_deep_extend("force", opts.servers.yamlls, {
                settings = {
                    yaml = {
                        format = {
                            enable = true
                        },
                        schemaStore = {
                            enable = true
                        },
                        schemas = {
                            kubernetes = "*.yaml",
                        }
                    }
                }
            })
        end,
    },
    {
        "mrcjkb/rustaceanvim",
        version = "^6",
        lazy = false,
        init = function()
            ---@module "rustaceanvim"
            ---@type rustaceanvim.Config
            vim.g.rustaceanvim = {
                tools = {
                    reload_workspace_from_cargo_toml = true,
                    inlay_hints = {
                        auto = true,
                        only_current_line = true,
                        show_parameter_hints = true,
                        parameter_hints_prefix = "<- ",
                        other_hints_prefix = "=> ",
                        max_len_align = false,
                        max_len_align_padding = 1,
                        right_align = false,
                        right_align_padding = 7,
                        highlight = "Comment"
                    }
                },
                hover_actions = {
                    border = {
                        { "╭", "FlatBorder" },
                        { "─", "FloatBorder" },
                        { "╮", "FloatBorder" },
                        { "│", "FloatBorder" },
                        { "╯", "FloatBorder" },
                        { "─", "FloatBorder" },
                        { "╰", "FloatBorder" },
                        { "│", "FloatBorder" },
                    },
                    auto_focus = false
                },
                server = {
                    standalone = false,
                    settings = {
                        ["rust-analyzer"] = {
                            checkOnSave = { command = "clippy" }
                        }
                    }
                }
            }
        end,
    },
    {
        "pmizio/typescript-tools.nvim",
        dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
        ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
        opts = {},
    },
    {
        "stevearc/conform.nvim",
        init = function()
            vim.api.nvim_create_user_command("AutoFormatEnable", function()
                vim.g.autoformat = true
            end, {})

            vim.api.nvim_create_user_command("AutoFormatDisable", function()
                vim.g.autoformat = false
            end, {})
        end,
        opts = {
            formatters_by_ft = {
                c = { "clang-format" },
                cpp = { "clang-format" },
                python = { "ruff_organize_imports", "ruff_format" },
                javascript = { "prettierd", "prettier", stop_after_first = true },
                typescript = { "prettierd", "prettier", stop_after_first = true },
                javascriptreact = { "prettierd", "prettier", stop_after_first = true },
                typescriptreact = { "prettierd", "prettier", stop_after_first = true },
                nix = { "alejandra" },
                rust = { "rustfmt" },
                -- Format with lua_ls instead of stylua
                lua = {},
                sh = {},
            },
            default_format_opts = {
                timeout_ms = 2000,
            },
        },
    },
    {
        "ray-x/lsp_signature.nvim",
        event = "BufRead",
        dependencies = {
            "neovim/nvim-lspconfig",
        },
        opts = {
            bind = true,
            handler_opts = {
                border = "rounded"
            }
        },
    },
    {
        "DNLHC/glance.nvim",
        event = "VeryLazy",
        keys = {
            { "gD", "<Cmd>Glance definitions<CR>",      desc = "[Glance] Show definitions",      silent = true },
            { "gR", "<Cmd>Glance references<CR>",       desc = "[Glance] Show references",       silent = true },
            { "gY", "<Cmd>Glance type_definitions<CR>", desc = "[Glance] Show type definitions", silent = true },
            { "gM", "<Cmd>Glance implementations<CR>",  desc = "[Glance] Show implementations",  silent = true },
        },
        opts = {},
    },
    {
        "smjonas/inc-rename.nvim",
        cmd = "IncRename",
        opts = {},
    },
}
