return {
    {
        "kawre/leetcode.nvim",
        -- :NeetCode comes from lua/neetcode/ (this config). Listing it here makes
        -- lazy.nvim load leetcode.nvim the first time either command is used.
        cmd = { "Leet", "NeetCode" },
        dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
        opts = { lang = "cpp" },
        config = function(_, opts)
            require("leetcode").setup(opts)
            require("neetcode").setup()
        end,
    },
    {
        "AntonVanAssche/music-controls.nvim",
        opts = { default_player = "spotify" },
    },
}
