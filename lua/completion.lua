-- vim.cmd[[set completeopt +=menuone, noselect, popup]] 
vim.opt.completeopt  = {'menuone', 'noselect', 'popup'}

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, args.buf, {autotrigger = false})
      vim.keymap.set('i', '<c-space>', function() vim.lsp.completion.get() end, {buffer = args.buf, noremap = true})
    end
  end,
})
