-- Disable Reason:
-- Architectural decisions are pretty messed up.
-- This will only create more problems in the future.
-- No signs of stability on NeoVim.

-- Positives:
-- * THE best plugin for bracket matching in the market
-- * Highlights tags in html files just like other brackets

-- Negatives:
-- * Overrides behavior of nvim-cmp?? even though it's very unrelated.

return {
  'andymass/vim-matchup',
  init = function()
    -- perf: lines to search for highlighting
    vim.g.matchup_treesitter_stopline = 69
    -- fix: lualine statusline flicker
    vim.g.matchup_matchparen_offscreen = {}
    -- fix: nvim-cmp lsp entry getting autoselected
    -- regression: nvim-cmp filepath completion doesn't work for dotfiles
    vim.g.matchup_matchparen_pumvisible = 0

    -- feat: auto edit closing tags just by normal editing
    vim.g.matchup_transmute_enabled = 1

    -- feat: highlight tags only
    vim.g.matchup_matchpref = {
      html = {
        tagnameonly = 1,
        nolists = 1,
      }
    }
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "htmldjango", "django" },
      callback = function()
        local html = vim.fn["matchup#util#standard_html"]()

        local django = table.concat({
          -- conditionals
          [[{%\s*if\>:{%\s*elif\>:{%\s*else\>}:{%\s*endif\s*%}]],
          -- loops
          [[{%\s*for\>:{%\s*empty\>}:{%\s*endfor\s*%}]],
          -- template structure
          [[{%\s*block\>:{%\s*endblock\s*%}]],
          [[{%\s*extends\>]], -- standalone, no closing pair
          [[{%\s*include\>]], -- standalone
          -- utilities
          [[{%\s*with\>:{%\s*endwith\s*%}]],
          [[{%\s*autoescape\>:{%\s*endautoescape\s*%}]],
          [[{%\s*filter\>:{%\s*endfilter\s*%}]],
          -- less common but valid
          [[{%\s*comment\>:{%\s*endcomment\s*%}]],
          [[{%\s*spaceless\>:{%\s*endspaceless\s*%}]],
          [[{%\s*verbatim\>:{%\s*endverbatim\s*%}]],
          -- translations (paired block form)
          [[{%\s*blocktrans\>:{%\s*plural\>}:{%\s*endblocktrans\s*%}]],
        }, ",")

        vim.b.match_words = table.concat({ html, django }, ",")
      end,
    })
  end,
}
