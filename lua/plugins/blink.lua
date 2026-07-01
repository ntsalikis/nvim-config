return {
	{
    "saghen/blink.cmp",
    dependencies = { "rafamadriz/friendly-snippets" },
    version = "*",
    opts = {},
		config = function()
			require("blink.cmp").setup({
				keymap = { preset = "super-tab" }
			})
		end
	}
}
