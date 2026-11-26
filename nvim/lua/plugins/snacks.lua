local function style_kitty_explorer(picker)
  if picker.closed then
    return
  end
  for _, name in ipairs({ "list", "input" }) do
    local window = picker[name].win
    local opts = picker.layout.win_opts[name]
    local winhl = opts.wo.winhighlight
    opts.wo.winhighlight = winhl:gsub("NormalFloat:[^,]+", "NormalFloat:SnacksExplorerBackground")
    window.opts.wo.winhighlight = opts.wo.winhighlight
    if window.win and vim.api.nvim_win_is_valid(window.win) then
      vim.wo[window.win].winhighlight = opts.wo.winhighlight
    end
  end
end

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          on_show = function(picker)
            if not vim.env.KITTY_WINDOW_ID or vim.g.neovide then
              return
            end
            style_kitty_explorer(picker)
          end,
        },
      },
    },
    dashboard = {
      preset = {
        header = table.concat({
          "██╗   ██╗███████╗███████╗███████╗███████╗███████╗██╗   ██╗██╗███╗   ███╗",
          "██║   ██║██╔════╝██╔════╝██╔════╝██╔════╝██╔════╝██║   ██║██║████╗ ████║",
          "██║   ██║███████╗█████╗  █████╗  ███████╗█████╗  ██║   ██║██║██╔████╔██║",
          "██║   ██║╚════██║██╔══╝  ██╔══╝  ╚════██║██╔══╝  ╚██╗ ██╔╝██║██║╚██╔╝██║",
          "╚██████╔╝███████║██║     ███████╗███████║███████╗ ╚████╔╝ ██║██║ ╚═╝ ██║",
          " ╚═════╝ ╚══════╝╚═╝     ╚══════╝╚══════╝╚══════╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
        }, "\n"),
      },
    },
    image = {
      enabled = true,
      doc = {
        -- 在 Markdown 文件中光标经过图片链接时自动悬浮或内联预览
        inline = true,
        float = true,
      },
    },
  },
}
