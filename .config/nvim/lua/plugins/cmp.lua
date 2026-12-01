return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      preset = "super-tab",
      ["<C-space>"] = { "accept", "fallback" },
      ["<CR>"] = { "fallback" }, -- Restores Enter to normal newline
    },
  },
}
