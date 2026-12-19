return {
    {
        "lewis6991/gitsigns.nvim",
        opts = function(_, opts)
            opts.signs = {
                add = { text = "▐" },
                change = { text = "▐" },
                delete = { text = "▐" },
                topdelete = { text = "◦" },
                changedelete = { text = "●" },
                untracked = { text = "○" },
            }

            -- keep LazyVim's <leader>gh* maps and also add the old <leader>h* ones
            local lazyvim_on_attach = opts.on_attach
            opts.on_attach = function(buffer)
                if lazyvim_on_attach then
                    lazyvim_on_attach(buffer)
                end
                local gs = package.loaded.gitsigns
                local function map(lhs, rhs, desc)
                    vim.keymap.set("n", lhs, rhs, { buffer = buffer, desc = desc })
                end
                map("<leader>hs", gs.stage_hunk, "Stage Hunk")
                map("<leader>hr", gs.reset_hunk, "Reset Hunk")
                map("<leader>hp", gs.preview_hunk, "Preview Hunk")
                map("<leader>hb", function()
                    gs.blame_line({ full = true })
                end, "Blame Line")
                map("<leader>hB", gs.toggle_current_line_blame, "Toggle Inline Blame")
                map("<leader>hd", gs.diffthis, "Diff This")
            end
        end,
    },
}
