return
{
  "folke/which-key.nvim",
  event = "VeryLazy",
  ---@module "which-key"
  ---@type wk.Opts
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below

  },

  config =function ()
	  local which =require("which-key")
	  which.setup({
		  delay=2000
	  })
	  which.add({
		  { "zq", group = "multicursor", mode = { "n", "x" } },
		  { "zqw", desc = "cursor em cada palavra", mode = { "n", "x" } },
		  { "zq*", desc = "cursor em cada match da palavra", mode = { "n", "x" } },
		  { "zqn", desc = "cursor em cada match da busca", mode = { "n", "x" } },
		  { "zqgn", desc = "cursor em cada match da busca (seleciona)", mode = { "n", "x" } },
		  { "zqj", desc = "cursor em cada linha", mode = { "n", "x" } },
		  { "q=", desc = "toggle follow", mode = "n" },
		  { "]C", desc = "proximo cursor", mode = "n" },
		  { "[C", desc = "cursor anterior", mode = "n" },
		  { "gQ", desc = "restaura multicursores", mode = "n" },
	  })
  	
  end,
  
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
}
