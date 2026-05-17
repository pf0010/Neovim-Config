vim.pack.add({"https://github.com/nvim-lua/plenary.nvim"})
vim.pack.add({"https://github.com/MunifTanjim/nui.nvim"})
vim.pack.add({
	{
		src = "https://github.com/kawre/leetcode.nvim",
		branch = "main",
		build = ":TSUpdate html",
	},
})

require("leetcode").setup({
	lang = "cpp",
})
