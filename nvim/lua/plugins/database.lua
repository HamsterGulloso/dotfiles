-- vim.pack.add{
--     'git@github.com:kristijanhusak/vim-dadbod-ui',
--
--     -- Dependencies:
--     'git@github.com:tpope/vim-dadbod',                     -- lazy = true },
--     'git@github.com:kristijanhusak/vim-dadbod-completion', -- ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
-- }
--
-- vim.g.db_ui_use_nerd_fonts = 1
--
-- vim.api.nvim_create_autocmd("FileType", {
--     pattern = { "mysql", "plsql" },
--     callback = function()
--         vim.keymap.set("v", "<C-CR>", ":DB<CR>", { buffer = true, desc = "Execute selected SQL" })
--         vim.keymap.set("n", "<C-CR>", "vas:DB<CR>", { buffer = true, desc = "Execute selected SQL" })
--     end
-- })
vim.pack.add{
    "git@github.com:kndndrj/nvim-dbee",

    -- Dependencies:
    "git@github.com:MunifTanjim/nui.nvim"
}

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-dbee" and (ev.data.kind == "install" or ev.data.kind == "update") then
      require("dbee").install()
    end
  end,
})

require("dbee").setup{}
