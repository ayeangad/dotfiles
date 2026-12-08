return {
	"folke/flash.nvim",
	enabled = true,
	event = "VeryLazy",
	keys = {
		-- 1. Explicitly disable the default LazyVim flash keys
		{ "s", mode = { "n", "x", "o" }, false },

		-- 2. Define your custom zk key
		{
			"zk",
			mode = { "n", "x", "o" },
			function()
				require("flash").jump({
					search = {
						forward = true,
						wrap = true,
						multi_window = true,
					},
				})
			end,
			desc = "Flash Jump",
		},
	},
	opts = {
		modes = {
			char = {
				enabled = false,
			},
		},
	},
}
