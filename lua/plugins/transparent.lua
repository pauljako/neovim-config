return {
    'xiyaowong/transparent.nvim',
    config = function()
        vim.keymap.set('n', '<leader>t', ':TransparentToggle<CR>',
                       {desc = "Toggle Transparency"})
        vim.opt.termguicolors = true
    end
}
