return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    -- Explicitly initialize ToggleTerm with your choices
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<C-`>]], -- Keep your preferred Ctrl+Backtick mapping
      hide_numbers = true,
      shade_terminals = true,
      start_in_insert = true,
      insert_mappings = true,
      terminal_mappings = true,
      direction = "horizontal",
    })

    -- IDE Workflows: Setting up terminal-specific navigation mappings
    -- function _G.set_terminal_keymaps()
    --   local opts = { buffer = 0 }
    --   -- Escape terminal mode easily with Escape (instead of native <C-\><C-n>)
    --   vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], opts)
    --   -- Seamless window navigation out of the terminal pane using standard Ctrl+hjkl
    --   vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], opts)
    --   vim.keymap.set('t', '<C-j>', [[<Cmd>wincmd j<CR>]], opts)
    --   vim.keymap.set('t', '<C-k>', [[<Cmd>wincmd k<CR>]], opts)
    --   vim.keymap.set('t', '<C-l>', [[<Cmd>wincmd l<CR>]], opts)
    -- end
    --
    -- -- Tell Neovim to load our navigation keys whenever a ToggleTerm opens
    -- -- vim.cmd 'autocmd! TermOpen term://*toggleterm#* lua set_terminal_keymaps()'
    --
    -- -- IDE FALLBACK OVERRIDE:
    -- -- If your terminal swallows Ctrl+Backtick, this gives you an alternative
    -- -- "Space + t" shortcut to toggle the panel safely from Normal mode.
    -- vim.keymap.set('n', '<leader>t', [[<Cmd>ToggleTerm<CR>]], { desc = '[T]oggle Terminal Panel' })
  end,
}
