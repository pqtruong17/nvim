vim.lsp.config['luals'] = {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
}
vim.lsp.config['clangd'] = {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp', 'cuda' },
}
vim.lsp.config['rust-analyzer'] = {
  cmd = { 'rust_analyzer' },
  filetypes = { 'rust' },
}
vim.lsp.config['hls'] = {
  cmd = { "haskell-language-server-wrapper", "--lsp" },
}
vim.lsp.config['jdtls'] = {
  cmd = { "jdtls" }
}
vim.lsp.config['pyright'] = {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
}
vim.lsp.enable({ 'luals', 'pyright', 'clangd', "jdtls", "rust-analyzer", "hls" })
