-- Loaded on VeryLazy after lazyvim.config.keymaps, overrides LazyVim's defaults

local keymap = vim.keymap

local opts = {
    silent = true,
}

local is_vscode = vim.g.vscode ~= nil
local function with_desc(tbl, desc)
    local new_opts = vim.fn.deepcopy(tbl)
    new_opts.desc = desc
    return new_opts
end

local function as_expr(tbl)
    local new_opts = vim.fn.deepcopy(tbl)
    new_opts.expr = true
    return new_opts
end

-- Remove LazyVim's global mappings under prefixes I use as single keys,
-- otherwise every press waits for 'timeoutlen'
local function clear_leader_prefix(prefix, include_self)
    local lhs_prefix = vim.g.mapleader .. prefix
    for _, mode in ipairs { "n", "x" } do
        for _, map in ipairs(vim.api.nvim_get_keymap(mode)) do
            if vim.startswith(map.lhs, lhs_prefix) and (include_self or #map.lhs > #lhs_prefix) then
                pcall(keymap.del, mode, map.lhs)
            end
        end
    end
end

for _, prefix in ipairs { "b", "g", "w" } do
    clear_leader_prefix(prefix, false)
end
-- Lazy & LazyVim changelog
clear_leader_prefix("l", true)
clear_leader_prefix("L", true)

-- LazyVim's window navigation, replaced by paging
pcall(keymap.del, "n", "<C-j>")
pcall(keymap.del, "n", "<C-k>")
-- LazyVim's line moving, replaced by insert mode movement
pcall(keymap.del, "i", "<A-j>")
pcall(keymap.del, "i", "<A-k>")

keymap.set({ "n", "v" }, "<C-k>", "<PageUp>", opts)
keymap.set({ "n", "v" }, "<C-j>", "<PageDown>", opts)

keymap.set("i", "<A-h>", "<Left>", opts)
keymap.set("i", "<A-j>", "<Down>", opts)
keymap.set("i", "<A-k>", "<Up>", opts)
keymap.set("i", "<A-l>", "<Right>", opts)

keymap.set("n", "<Leader>h", "<Cmd>noh<CR>", with_desc(opts, "Clear highlights"))
keymap.set({ "n", "v" }, "<Leader>y", "\"+y", with_desc(opts, "Yank to the system clipboard"))
keymap.set("n", "<Leader>Y", "<Cmd>let @+=@\"<CR>", with_desc(opts, "Copy \" to system clipboard"))

-- LSP
keymap.set("n",
    "<Leader>la",
    function() vim.lsp.buf.code_action() end,
    with_desc(opts, "[LSP] Code action"))

keymap.set("n",
    "<Leader>ls",
    function() vim.lsp.buf.hover() end,
    with_desc(opts, "[LSP] Hover"))

keymap.set("n",
    "<Leader>lr",
    function() return ":IncRename " .. vim.fn.expand("<cword>") end,
    with_desc(as_expr(opts), "[LSP] Rename"))

keymap.set("n",
    "<Leader>lf", function() LazyVim.format { force = true } end,
    with_desc(opts, "[LSP] Format"))

keymap.set("n",
    "<Leader>ld",
    function() vim.diagnostic.open_float() end,
    with_desc(opts, "[LSP] Hover diagnostic"))

keymap.set("n",
    "<Leader>lD", function() vim.lsp.buf.declaration() end,
    with_desc(opts, "[LSP] Show declaration"))

keymap.set("n",
    "<Leader>lg",
    function() vim.lsp.buf.definition() end,
    with_desc(opts, "[LSP] Show definition"))

keymap.set("n",
    "<Leader>l,", function() vim.diagnostic.jump { count = -1, float = true } end,
    with_desc(opts, "[LSP] Go to previous diagnostic"))

keymap.set("n",
    "<Leader>l.", function() vim.diagnostic.jump { count = 1, float = true } end,
    with_desc(opts, "[LSP] Go to next diagnostic"))

keymap.set("n",
    "<Leader>li",
    function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({}))
    end,
    with_desc(opts, "[LSP] Toggle inlay hints in current buffer"))

-- LuaSnip
keymap.set({ "i" }, "<C-k>", function()
    local luasnip = require("luasnip")
    luasnip.expand()
end, with_desc(opts, "[LuaSnip] Expand"))

keymap.set({ "i", "s" }, "<C-l>", function()
    local luasnip = require("luasnip")
    luasnip.jump(1)
end, with_desc(opts, "[LuaSnip] Jump forward"))

keymap.set({ "i", "s" }, "<C-h>", function()
    local luasnip = require("luasnip")
    luasnip.jump(-1)
end, with_desc(opts, "[LuaSnip] Jump Backwards"))

keymap.set({ "i", "s" }, "<C-e>", function()
    local luasnip = require("luasnip")
    if luasnip.choice_active() then
        luasnip.change_choice(1)
    end
end, with_desc(opts, "[LuaSnip] Change the current choice"))

if is_vscode then
    keymap.set("n", "<Leader>w", "<Cmd>call VSCodeNotify('workbench.action.files.save')<CR>", opts)
else
    keymap.set("n", "<Leader>w", "<Cmd>update<CR>", opts)
end

keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", as_expr(opts))
keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", as_expr(opts))

-- Incremental treesitter selection (nvim-treesitter main dropped its module)
keymap.set("n", "<CR>", function()
    if vim.bo.buftype ~= "" then return "<CR>" end
    return "van"
end, with_desc(as_expr { remap = true }, "Start incremental selection"))
keymap.set("x", "<CR>", "an", with_desc({ remap = true }, "Increment selection"))
keymap.set("x", "<Tab>", "an", with_desc({ remap = true }, "Increment selection"))
keymap.set("x", "<S-Tab>", "in", with_desc({ remap = true }, "Decrement selection"))

vim.api.nvim_create_user_command("ForEach", function(cmd_opts)
    vim.fn.execute(('%u,%ug/^/exe "normal! %s" | noh'):format(cmd_opts.line1, cmd_opts.line2,
        vim.fn.escape(cmd_opts.args, '"')))
end, {
    nargs = 1,
    complete = "mapping",
    range = "%"
})
