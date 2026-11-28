-- this assumes that prettier-plugin-go-template is installed, and that the path below is correct
local go_template_plugin = "/usr/lib/node_modules/prettier-plugin-go-template/lib/index.js"

return {
  "stevearc/conform.nvim",
  opts = function(_, opts)
    -- Add markdown formatting with prettier
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    opts.formatters_by_ft.markdown = { "prettier" }

    opts.formatters_by_ft.html = { "prettier" }
    opts.formatters_by_ft.gohtml = { "prettier" }

    opts.formatters = opts.formatters or {}
    opts.formatters.prettier = {
      prepend_args = function(self, ctx)
        local args = { "--prose-wrap", "always", "--print-width", "80" }
        local ft = vim.bo[ctx.buf].filetype
        -- Hugo templtes live under layouts/
        local is_template = ctx.filename:match("/layouts/.*%.html$") or ctx.filename:match("%.gohtml")

        if is_template then
          vim.list_extend(args, { "--plugin", go_template_plugin, "--parser", "go-template" })
        elseif ft == "html" then
          vim.list_extend(args, { "--parser", "html" })
        end
        return args
      end,
    }

    return opts
  end,
}
