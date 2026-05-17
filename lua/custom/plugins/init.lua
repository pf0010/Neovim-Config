local dir = vim.fn.stdpath("config") .. "/lua/custom/plugins"
local files = {}
for name, type in vim.fs.dir(dir) do
	if (type == "file" or type == "link") and name:sub(-4) == ".lua" and name ~= "init.lua" then
		table.insert(files, name)
	end
end
table.sort(files)
for _, name in ipairs(files) do
	require("custom.plugins." .. name:sub(1, -5))
end
