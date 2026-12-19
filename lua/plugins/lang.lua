return {
    -- extra parsers on top of LazyVim's defaults and lang extras
    {
        "nvim-treesitter/nvim-treesitter",
        opts = { ensure_installed = { "cpp", "css", "rust", "svelte", "vue" } },
    },

    -- bash language server (uses shellcheck for diagnostics); shfmt formats via conform
    {
        "neovim/nvim-lspconfig",
        opts = { servers = { bashls = {} } },
    },
    {
        "mason-org/mason.nvim",
        opts = { ensure_installed = { "shellcheck" } },
    },

    -- use markview instead of render-markdown (from the markdown extra)
    { "MeanderingProgrammer/render-markdown.nvim", enabled = false },
    { "OXY2DEV/markview.nvim", lazy = false },
  -- LaTeX: view PDFs in zathura (vimtex comes from the tex extra)
  {
    "lervag/vimtex",
    init = function()
      vim.g.vimtex_view_method = "zathura"
    end,
  },

  -- use markview instead of render-markdown (from the markdown extra)
  { "MeanderingProgrammer/render-markdown.nvim", enabled = false },
  { "OXY2DEV/markview.nvim", lazy = false },
}
