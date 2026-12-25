return {
  "monkoose/matchparen.nvim",
  config = function()
    require("matchparen").setup({})
    vim.api.nvim_set_hl(0, "MatchParen", {fg="#fab387", bg="#4a1e03", bold=true})
  end,
}
