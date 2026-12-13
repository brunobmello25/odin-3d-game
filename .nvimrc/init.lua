local dap = require("dap")

vim.keymap.set("n", "<M-m>", function()
	vim.cmd("Compile ./build.sh")
end, {})

vim.keymap.set("n", "<M-M>", function()
	vim.cmd("Compile ./build.sh --build-platform")
end, {})

vim.keymap.set("n", "<F5>", function()
	dap.continue()
end, {})

dap.configurations.odin = {
	{
		name = "Debug Game (codelldb)",
		type = "codelldb",
		request = "launch",
		program = vim.fn.getcwd() .. "/data/game",
		cwd = vim.fn.getcwd() .. "/data",
		stopOnEntry = false,
	},
}
