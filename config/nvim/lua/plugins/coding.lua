local KIND_ICONS = {
    Text = "",
    Codeium = "󰚩",
    Method = "󰆧",
    Function = "󰊕",
    Constructor = "",
    Field = "󰇽",
    Variable = "󰂡",
    Class = "󰠲",
    Interface = "",
    Module = "󰆧",
    Property = "󰜢",
    Unit = "",
    Value = "󰎠",
    Enum = "",
    Keyword = "󰌋",
    Snippet = "",
    Color = "󰏘",
    File = "󰈙",
    Reference = "",
    Folder = "󰉋",
    EnumMember = "",
    Constant = "󰏿",
    Struct = "",
    Event = "",
    Operator = "󰆕",
    TypeParameter = "󰅲"
}

local function pad(max, len)
    return (" "):rep(max - len)
end

-- Stolen from https://github.com/ditsuke/nvim-config/blob/f4e73301a80834ec8c834fcb680e69ed1c09b085/lua/ditsuke/plugins/editor/cmp.lua#L46
---@param completion lsp.CompletionItem
---@param source cmp.Source
local function get_lsp_completion_context(completion, source)
    local src = source.source
    if src == nil then return end

    local client = src.client
    if client == nil then return end

    local source_name = client.config.name
    if source_name == "tsserver" then
        return completion.detail
    elseif source_name == "pyright" or source_name == "vtsls" then
        if completion.labelDetails ~= nil then
            return completion.labelDetails.description
        end
    elseif source_name == "gopls" then
        return completion.detail
    elseif source_name == "rust-analyzer" then
        local label_details = completion.labelDetails
        if label_details ~= nil then
            local detail = label_details.detail
            if detail ~= nil then
                -- Trim (use )
                return detail:sub(6, -2)
            end
        end
    end
end

-- Stolen from https://github.com/AlexvZyl/.dotfiles/blob/b4c7969ca50277b0d81fc93cfc9ccebf14aaca49/.config/nvim/lua/alex/lang/completion/ui.lua#L6
---@param entry cmp.Entry
---@param item vim.CompletedItem
local function format(entry, item)
    local MAX_LABEL_WIDTH = 50

    -- Limit content width.
    local content = item.abbr
    if #content > MAX_LABEL_WIDTH then
        ---@diagnostic disable-next-line: param-type-mismatch
        item.abbr = vim.fn.strcharpart(content, 0, MAX_LABEL_WIDTH) .. "…"
    else
        item.abbr = content
    end

    local abbr_len = vim.fn.strdisplaywidth(item.abbr)
    local ctx = get_lsp_completion_context(entry.completion_item, entry.source)
    if ctx ~= nil then
        local max_ctx_width = math.min(30, MAX_LABEL_WIDTH - abbr_len - 1 - 2)
        if #ctx > max_ctx_width then
            ctx = vim.fn.strcharpart(ctx, 0, max_ctx_width - 1) .. "…"
        end

        -- Right-align ctx
        local align = MAX_LABEL_WIDTH - abbr_len - vim.fn.strdisplaywidth(ctx)
        item.abbr = item.abbr .. (" "):rep(align) .. ctx
    elseif #content < MAX_LABEL_WIDTH then
        item.abbr = item.abbr .. pad(MAX_LABEL_WIDTH, abbr_len)
    end

    -- Replace kind with icons.
    item.kind = (" %s │"):format(KIND_ICONS[item.kind] or "")

    -- Remove gibberish.
    item.menu = nil

    return item
end

---@type LazySpec
return {
    {
        "hrsh7th/nvim-cmp",
        event = { "InsertEnter", "CmdlineEnter" },
        dependencies = {
            "hrsh7th/cmp-cmdline",
            "lukas-reineke/cmp-under-comparator",
        },
        opts = function(_, opts)
            local cmp = require("cmp")

            local bordered_window = cmp.config.window.bordered()
            bordered_window.winhighlight =
            "Normal:Normal,NormalFloat:NormalFloat,FloatBorder:FloatBorder,CursorLine:Visual"

            opts.performance = {
                debounce = 30,
                throttle = 30,
                fetching_timeout = 500,
                filtering_context_budget = 5,
                confirm_resolve_timeout = 80,
                async_budget = 5,
                max_view_entries = 100
            }
            opts.completion = { completeopt = "menu,menuone,noselect" }
            opts.preselect = cmp.PreselectMode.None
            opts.window = {
                completion = bordered_window,
                documentation = bordered_window,
            }
            opts.formatting = {
                expandable_indicator = true,
                fields = { "kind", "abbr" },
                format = format,
            }
            opts.mapping = cmp.mapping.preset.insert {
                ["<Tab>"] = cmp.mapping.select_next_item(),
                ["<S-Tab>"] = cmp.mapping.select_prev_item(),
                ["<C-Space>"] = cmp.mapping.complete {},
                ["<C-e>"] = cmp.mapping.abort(),
                ["<CR>"] = LazyVim.cmp.confirm { select = true },
            }
            opts.sorting = {
                priority_weight = 2,
                comparators = {
                    cmp.config.compare.score,
                    require("cmp-under-comparator").under,
                    cmp.config.compare.recently_used,
                    cmp.config.compare.locality,
                    cmp.config.compare.offset,
                    cmp.config.compare.order
                }
            }
            opts.experimental = { ghost_text = true }
            -- Add brackets on function completion (was nvim-autopairs' job)
            opts.auto_brackets = { "lua", "python", "rust", "go", "c", "cpp", "javascript", "typescript",
                "javascriptreact", "typescriptreact", "svelte" }
        end,
        config = function(_, opts)
            require("lazyvim.util.cmp").setup(opts)

            local cmp = require("cmp")
            cmp.setup.cmdline({ "/", "?" }, {
                mapping = cmp.mapping.preset.cmdline(),
                sources = {
                    { name = "buffer" }
                }
            })

            cmp.setup.cmdline({ ":" }, {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = "cmdline" },
                    { name = "path" }
                })
            })
        end,
    },
    {
        "L3MON4D3/LuaSnip",
        -- Expand/jump keys are set in config/keymaps.lua
        keys = {
            { "<tab>",   false, mode = "s" },
            { "<s-tab>", false, mode = { "i", "s" } },
        },
        config = function(_, opts)
            require("luasnip").setup(opts)
            require("plugins.configs.luasnip")()
        end,
    },
    {
        "folke/flash.nvim",
        keys = {
            -- Keep `s` free for mini.surround
            { "s", mode = { "n", "x", "o" }, false },
        },
    },
    {
        "nvim-mini/mini.surround",
        vscode = true,
        event = "VeryLazy",
        opts = {},
    },
    {
        "nvim-mini/mini.splitjoin",
        vscode = true,
        event = "VeryLazy",
        opts = {},
    },
    {
        "nvim-mini/mini.operators",
        vscode = true,
        event = "VeryLazy",
        opts = {},
    },
    {
        "nacro90/numb.nvim",
        vscode = true,
        event = "BufReadPost",
        opts = {}
    },
    {
        "Vigemus/iron.nvim",
        cmd = { "IronAttach", "IronRepl", "IronReplHere", "IronRestart", "IronFocus", "IronHide", "IronWatch" },
        config = function()
            local iron = require("iron.core")
            iron.setup {
                config = {
                    repl_definition = {
                        python = { command = "python" },
                        javascript = { command = "node" }
                    },
                    repl_open_cmd = require("iron.view").bottom(40),
                    ignore_blank_lines = true,
                },
                keymaps = {
                    visual_send = "<Leader>sc",
                    send_until_cursor = "<Leader>su"
                }
            }
        end,
        keys = {
            { "<Leader>rs", "<Cmd>IronRepl<CR>",    desc = "[Iron] Start Iron" },
            { "<Leader>rr", "<Cmd>IronRestart<CR>", desc = "[Iron] Restart Iron" },
            { "<Leader>rf", "<Cmd>IronFocus<CR>",   desc = "[Iron] Focus Iron" },
        },
    },
}
