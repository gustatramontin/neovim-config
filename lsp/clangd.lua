-- ~/.config/nvim/lsp/clangd.lua
return {
  cmd = { "clangd", "--background-index", "--clang-tidy" },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
  root_markers = { ".git", "compile_commands.json", "compile_flags.txt" },
  -- Optional: add specific settings or capabilities here
}
