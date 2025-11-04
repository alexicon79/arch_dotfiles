local force_enabled = false

return {
  "saghen/blink.cmp",
  dependencies = { { "joelazar/blink-calc" } },
  keys = {
    {
      "<leader>tb",
      function()
        -- Toggle force enable blink.cmp
        force_enabled = not force_enabled
        local blink = require("blink.cmp")
        if force_enabled then
          blink.show()
          vim.notify("Blink.cmp force enabled")
        else
          blink.hide()
          vim.notify("Blink.cmp force disabled")
        end
      end,
      desc = "Force toggle blink.cmp",
    },
  },
  opts = function(_, opts)
    -- Configure sources
    opts.sources = opts.sources or {}
    opts.sources.default = { "lsp", "path", "snippets", "buffer", "calc" }
    opts.sources.providers = opts.sources.providers or {}
    opts.sources.providers.calc = {
      name = "Calc",
      module = "blink-calc",
    }
    -- Configure enabled function
    opts.enabled = function()
      if force_enabled then
        return true
      end
      local filetype = vim.bo.filetype
      if filetype == "markdown" or filetype == "text" then
        return false
      end
      return true
    end
    return opts
  end,
}
