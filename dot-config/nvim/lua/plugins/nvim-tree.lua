return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    enabled = false,
  },
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false, -- Load immediately so it catches `nvim /some/dir` on startup
    dependencies = {
      "AstroNvim/astrocore",
      opts = {
        autocmds = {
          nvim_tree_dir_root = {
            {
              event = "VimEnter",
              desc = "Set root to directory passed as CLI argument",
              callback = function(data)
                local is_dir = vim.fn.isdirectory(data.file) == 1
                if is_dir then
                  vim.cmd.cd(data.file)
                  require("nvim-tree.api").tree.open()
                end
              end,
            },
          },
        },
        mappings = {
          n = {
            ["<Leader>e"] = { "<Cmd>NvimTreeToggle<CR>", desc = "Toggle Explorer" },
            ["<Leader>o"] = {
              function()
                if vim.bo.filetype == "NvimTree" then
                  vim.cmd.wincmd "p"
                else
                  require("nvim-tree.api").tree.find_file { open = true, focus = true }
                end
              end,
              desc = "Focus Current File in Explorer",
            },
          },
        },
      },
    },
    opts = {
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      update_focused_file = {
        enable = true,
        update_root = true,
      },
      filters = {
        dotfiles = false,
      },
      disable_netrw = true,
      hijack_netrw = true,
      hijack_directories = {
        enable = true,
        auto_open = true,
      },
      view = {
        width = 30,
        preserve_window_proportions = true,
      },
      renderer = {
        root_folder_label = false,
        highlight_git = true,
        indent_markers = { enable = true },
      },
    },
  },
}
