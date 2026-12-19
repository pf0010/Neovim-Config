-- Formatters default to 4 spaces. A project's own formatter config still wins.
-- C/C++ is formatted by clangd, which only reads this from a file: see ~/.clang-format
return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters = {
                prettier = {
                    prepend_args = { "--tab-width=4", "--config-precedence=prefer-file" },
                },
                stylua = {
                    -- stylua's flags override config files, so only pass them when there is none
                    prepend_args = function(_, ctx)
                        local config = vim.fs.find(
                            { "stylua.toml", ".stylua.toml", ".editorconfig" },
                            { path = ctx.dirname, upward = true }
                        )[1]
                        return config and {} or { "--indent-type=Spaces", "--indent-width=4" }
                    end,
                },
            },
        },
    },
}
