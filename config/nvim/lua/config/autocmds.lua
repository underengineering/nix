-- Loaded on VeryLazy after lazyvim.config.autocmds

-- Highlight on yank (replaces LazyVim's)
vim.api.nvim_create_augroup("lazyvim_highlight_yank", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.on_yank { higroup = "IncSearch", timeout = 400 }
    end,
    group = vim.api.nvim_create_augroup("YankHighlight", { clear = true }),
    pattern = "*",
})

if not vim.g.vscode then require("highlight") end
