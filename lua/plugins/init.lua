return {
  -- コメントアウト
  {
    "tomtom/tcomment_vim",
    keys = {
      { "fc", mode = { "n", "v" }, desc = "TComment operator" },
    },
    lazy = false, 
    init = function()
      vim.g.tcomment_opleader1 = "fc"
    end,
  },
  -- テンプレート
  {
    "thinca/vim-template",
    config = function()
      local template_group = vim.api.nvim_create_augroup('TemplateConfig', { clear = true })
      vim.api.nvim_create_autocmd('User', {
        group = template_group,
        pattern = 'plugin-template-loaded',
        callback = function()
          vim.cmd([[%s/<+DATE+>/\=strftime('%Y-%m-%d %H:%M:%S')/g]])
        end,
      })
      vim.api.nvim_create_autocmd('User', {
        group = template_group,
        pattern = 'plugin-template-loaded',
        callback = function()
          if vim.fn.search('<+CURSOR+>') > 0 then
            vim.cmd('normal! "_da>')
          end
        end,
      })
    end,
  },
}
