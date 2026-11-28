return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Force UTF-16 encoding for Python LSP servers to avoid pyright/ruff conflict
      servers = {
        pyright = {
          capabilities = {
            general = {
              positionEncodings = { "utf-16" },
            },
          },
        },
        ruff = {
          capabilities = {
            general = {
              positionEncodings = { "utf-16" },
            },
          },
        },
        html = {},
        gopls = {
          filetypes = { "go", "gomod", "gowork", "gotmpl", "html" },
          root_dir = function(bufnr, on_dir)
            local name = vim.api.nvim_buf_get_name(bufnr)
            -- Skip .html files that aren't Hugo templates
            if name:match("%.html$") and not name:match("/layouts/") then
              return
            end
            on_dir(vim.fs.root(bufnr, { "go.work", "go.mod", "hugo.toml", ".git" }))
          end,
          settings = {
            gopls = {
              -- Template support for these extensions
              templateExtensions = { "html", "gohtml", "gotmpl" },
            },
          },
        },
      },
    },
  },
}
