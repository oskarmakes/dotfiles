return {
  --git status information
  {
    "lewis6991/gitsigns.nvim",
    event = "BufReadPost",
    opts = {
      signs = {
        delete = { text = "󰍵" },
        changedelete = { text = "󱕖" },
      },
      current_line_blame = false, -- toggle with <leader>hB
      current_line_blame_opts = {
        delay = 300,
      },
      current_line_blame_formatter = "<author>, <author_time:%R> · <summary>",
      -- IntelliJ-style annotate column: date + author, no commit summary
      blame_formatter = function(_, info, ctx)
        return {
          { os.date("%Y-%m-%d", info.author_time), ctx.hash_hl_group },
          { " " },
          { info.author },
        }, false
      end,
    },
  },
}
