-- ==========================================================
-- FASTIK NEOVIM
-- C++ IDE
-- ==========================================================


-- ==========================================================
-- LAZY.NVIM
-- ==========================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

vim.opt.rtp:prepend(lazypath)


require("lazy").setup({
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "c",
                    "cpp",
                    "lua",
                    "vim",
                    "vimdoc",
                },

                highlight = {
                    enable = true,
                },

                indent = {
                    enable = true,
                },
            })
        end,
    },
})



-- ==========================================================
-- LEADER
-- ==========================================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ==========================================================
-- EDITOR
-- ==========================================================

vim.opt.termguicolors = true

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.cursorline = true

vim.opt.signcolumn = "yes"

vim.opt.wrap = false

vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.mouse = "a"

vim.opt.clipboard = "unnamedplus"

vim.opt.updatetime = 250

vim.opt.timeoutlen = 400


-- ==========================================================
-- COLORS
-- ==========================================================

local c = {
    bg = "#222530",
    surface = "#303442",

    fg = "#e6e7eb",
    muted = "#9aa0ad",

    blue = "#8aadf4",
    purple = "#c6a0f6",
    cyan = "#8bd5ca",

    green = "#a6da95",
    red = "#ed8796",
    yellow = "#eed49f",
}


-- ==========================================================
-- HIGHLIGHTS
-- ==========================================================

vim.api.nvim_set_hl(0, "Normal", {
    fg = c.fg,
    bg = c.bg
})

vim.api.nvim_set_hl(0, "NormalFloat", {
    fg = c.fg,
    bg = c.surface
})

vim.api.nvim_set_hl(0, "CursorLine", {
    bg = c.surface
})

vim.api.nvim_set_hl(0, "LineNr", {
    fg = c.muted
})

vim.api.nvim_set_hl(0, "CursorLineNr", {
    fg = c.blue,
    bold = true
})

vim.api.nvim_set_hl(0, "Visual", {
    fg = c.bg,
    bg = c.blue
})

vim.api.nvim_set_hl(0, "Search", {
    fg = c.bg,
    bg = c.yellow
})

vim.api.nvim_set_hl(0, "IncSearch", {
    fg = c.bg,
    bg = c.purple
})

vim.api.nvim_set_hl(0, "StatusLine", {
    fg = c.fg,
    bg = c.surface
})

vim.api.nvim_set_hl(0, "VertSplit", {
    fg = c.surface
})


-- ==========================================================
-- KEYBINDS
-- ==========================================================

local map = vim.keymap.set


-- ----------------------------------------------------------
-- File
-- ----------------------------------------------------------

map("n", "<leader>w", "<cmd>w<CR>", {
    desc = "Save file"
})

map("n", "<leader>q", "<cmd>q<CR>", {
    desc = "Quit"
})

map("n", "<leader>e", "<cmd>Ex<CR>", {
    desc = "File explorer"
})

map("n", "<leader>t", "<cmd>terminal<CR>", {
    desc = "Terminal"
})

map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search"
})


-- ----------------------------------------------------------
-- Window navigation
-- ----------------------------------------------------------

map("n", "<leader>h", "<C-w>h", {
    desc = "Move left"
})

map("n", "<leader>j", "<C-w>j", {
    desc = "Move down"
})

map("n", "<leader>k", "<C-w>k", {
    desc = "Move up"
})

map("n", "<leader>l", "<C-w>l", {
    desc = "Move right"
})


-- ==========================================================
-- C / C++
-- ==========================================================

vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "c",
        "cpp",
        "h",
        "hpp"
    },

    callback = function()

        vim.opt_local.tabstop = 2

        vim.opt_local.shiftwidth = 2

        vim.opt_local.expandtab = true

    end
})


-- ==========================================================
-- TERMINAL
-- ==========================================================

vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()

        vim.opt_local.number = false
        vim.opt_local.relativenumber = false

    end
})


-- ==========================================================
-- GENERAL
-- ==========================================================

vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()

        vim.highlight.on_yank({
            timeout = 150
        })

    end
})

-- ==========================================================
-- LSP: C / C++
-- ==========================================================

vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
    },

    root_markers = {
        "compile_commands.json",
        "compile_flags.txt",
        ".git",
    },
})

vim.lsp.enable("clangd")

-- ==========================================================
-- LSP KEYMAPS
-- ==========================================================

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local opts = { buffer = event.buf, silent = true }
        local map = vim.keymap.set

        map("n", "gd", vim.lsp.buf.definition, opts)
        map("n", "gr", vim.lsp.buf.references, opts)
        map("n", "K", vim.lsp.buf.hover, opts)
        map("n", "<leader>rn", vim.lsp.buf.rename, opts)
        map("n", "<leader>ca", vim.lsp.buf.code_action, opts)

        map("n", "[d", vim.diagnostic.goto_prev, opts)
        map("n", "]d", vim.diagnostic.goto_next, opts)
        map("n", "<leader>d", vim.diagnostic.open_float, opts)
    end,
})
