return {
  {
    "williamboman/mason.nvim",
    lazy = false,
    config = function()
      require("mason").setup()
    end
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    opts = {
      auto_install = true,
    },
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
      })

      vim.lsp.config("jsonls", {
        capabilities = capabilities,
      })

      vim.lsp.config("gopls", {
        capabilities = capabilities,
      })

      vim.lsp.config("cssls", {
        capabilities = capabilities,
      })

      vim.lsp.config("html", {
        capabilities = capabilities,
      })

      vim.lsp.config("htmx", {
        capabilities = capabilities,
      })

      vim.lsp.config("ts_ls", {
        capabilities = capabilities,
      })

      vim.lsp.config("pyright", {
        capabilities = capabilities,
      })

      vim.lsp.config("terraformls", {
        capabilities = capabilities,
      })

      vim.lsp.config("tailwindcss", {
        capabilities = capabilities,
      })

      vim.lsp.config("emmet_ls", {
        capabilities = capabilities,
      })

      vim.lsp.config("omnisharp", {
        capabilities = capabilities,
        cmd = {
          "omnisharp",
          "--languageserver",
          "--hostPID",
          tostring(vim.fn.getpid())
        },
      })

      -- Enable all configured LSPs
      vim.lsp.enable({
        "lua_ls",
        "jsonls",
        "gopls",
        "cssls",
        "html",
        "htmx",
        "ts_ls",
        "omnisharp",
        "terraformls",
        "tailwindcss",
        "emmet_ls",
      })

      vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, {})
      vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})

      vim.keymap.set('n', 'gd', require('telescope.builtin').lsp_definitions, {})
      vim.keymap.set('n', 'gr', require('telescope.builtin').lsp_references, {})
      vim.keymap.set('n', 'gI', require('telescope.builtin').lsp_implementations, {})
      vim.keymap.set('n', '<leader>D', require('telescope.builtin').lsp_type_definitions, {})

      -- See `:help K` for why this keymap
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
      vim.keymap.set('n', '<C-K>', vim.lsp.buf.signature_help, {})
    end
  }
}
