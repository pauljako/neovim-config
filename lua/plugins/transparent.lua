return {
    'xiyaowong/transparent.nvim',
    config = function()
        vim.keymap.set('n', '<leader>at', ':TransparentToggle<CR>',
                       {desc = "Toggle Transparency"})
        vim.opt.termguicolors = true
    end
}
