return {
    -- show hidden files in the explorer and file picker
    {
        "folke/snacks.nvim",
        opts = {
            picker = {
                sources = {
                    explorer = { hidden = true },
                    files = { hidden = true },
                },
            },
        },
    },

    {
        "folke/which-key.nvim",
        opts = {
            preset = "modern",
            delay = 100,
            icons = { mappings = false },
            spec = {
                { "<leader>h", group = "hunks" },
            },
        },
    },

    -- highlight trailing whitespace
    { "nvim-mini/mini.trailspace", event = { "BufReadPost", "BufNewFile" }, opts = {} },
}
