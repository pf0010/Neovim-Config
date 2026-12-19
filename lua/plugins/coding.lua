return {
    -- keep the old completion keys on top of LazyVim's "enter" preset
    {
        "saghen/blink.cmp",
        opts = {
            keymap = {
                ["<C-Space>"] = { "show", "hide" },
                ["<C-j>"] = { "select_next", "fallback" },
                ["<C-k>"] = { "select_prev", "fallback" },
                ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
                ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
            },
        },
    },
}
