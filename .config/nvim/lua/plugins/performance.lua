local function very_lazy()
  return { "VeryLazy" }
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      folds = { enable = false },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    event = very_lazy,
    opts = {
      current_line_blame = true,
      -- Meta-repo sessions cwd at the superproject. Pass the repo that owns
      -- the buffer so submodule files are not blamed as uncommitted.
      _on_attach_pre = function(bufnr, callback)
        local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
        local toplevel = vim.fn.systemlist({ "git", "-C", dir, "rev-parse", "--show-toplevel" })[1]
        local gitdir = vim.fn.systemlist({ "git", "-C", dir, "rev-parse", "--absolute-git-dir" })[1]
        if toplevel and gitdir and not toplevel:find("^fatal") and not gitdir:find("^fatal") then
          callback({ toplevel = toplevel, gitdir = gitdir })
        else
          callback()
        end
      end,
    },
  },
  { "nvim-treesitter/nvim-treesitter-context", event = very_lazy },
  { "gbprod/yanky.nvim", event = very_lazy },
  { "folke/todo-comments.nvim", event = very_lazy },
  { "nvim-mini/mini.hipatterns", event = very_lazy },
  {
    "windwp/nvim-ts-autotag",
    event = function()
      return {}
    end,
    ft = {
      "astro",
      "blade",
      "dot",
      "elixir",
      "eruby",
      "glimmer",
      "handlebars",
      "hbs",
      "heex",
      "html",
      "htmlangular",
      "htmldjango",
      "javascript",
      "javascript.glimmer",
      "javascript.jsx",
      "javascriptreact",
      "liquid",
      "markdown",
      "php",
      "rescript",
      "rust",
      "svelte",
      "templ",
      "twig",
      "typescript",
      "typescript.glimmer",
      "typescript.tsx",
      "typescriptreact",
      "vento",
      "vue",
      "xml",
    },
  },
}
