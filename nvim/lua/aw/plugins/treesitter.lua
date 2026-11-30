-------------------------------------------------------------------------------
-- Treesitter
--
-- nvim-treesitter (main branch) only installs parsers and queries; highlighting,
-- folding and incremental selection are provided by Neovim itself and must be
-- enabled per buffer. Building parsers requires `tree-sitter-cli` and a C compiler.
-------------------------------------------------------------------------------
local ts = require("nvim-treesitter")

-- Start highlighting and indentation for a buffer if a parser is installed for it.
local function enable(buf)
    local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
    if not lang or not vim.treesitter.language.add(lang) then return end
    vim.treesitter.start(buf, lang)
    if #vim.treesitter.query.get_files(lang, "indents") > 0 then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
end

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("aw_treesitter", { clear = true }),
    callback = function(ev) enable(ev.buf) end,
})

-- No-op for parsers that are already installed. On a fresh machine this builds in
-- the background, so enable any buffers that were opened before it finished.
ts.install(require("aw.settings").treesitter_ensure_installed):await(vim.schedule_wrap(function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) and not vim.treesitter.highlighter.active[buf] then enable(buf) end
    end
end))

-- Incremental selection, built on Neovim's default `an` (parent node) and `in`
-- (child node) visual mappings, which fall back to LSP selection ranges.
vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Start Treesitter selection" })
vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Expand Treesitter selection" })
vim.keymap.set("x", "<bs>", "in", { remap = true, desc = "Shrink Treesitter selection" })
