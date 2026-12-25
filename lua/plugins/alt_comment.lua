return {
  "celeste3z/celeste_comment.nvim",
  lazy = false,
  ---@type Celeste.Comment.PartialOpts
  opts = {
    -- Restore cursor position after comment/uncomment.
    keep_cursor = true,

    -- Restore selection after commenting.
    -- Possible values: "never" | "adjust" | "expand_block" | "expand_line" | "keep_visual"
    -- Can also combine, e.g. "expand_line | keep_visual" which means: force line comments to
    -- `V` mode and stay in visual mode
    -- See `:help celeste_comment-config-keep_selection` for more details
    keep_selection = "never",

    -- Insert space between comment marker and text.
    insert_space = true,
  }
}
