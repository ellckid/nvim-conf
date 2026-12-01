-- Zenbones: контрастный UI, приглушённая подсветка, минимум цветов.
-- Светлый/тёмный вариант выбирается по vim.o.background, который nvim 0.10+
-- сам определяет из фона терминала (kitty auto_color_scheme) при старте.
---@type LazySpec
return {
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = { "rktjmp/lush.nvim" },
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.zenbones_transparent_background = true
      vim.g.zenbones_compat = 1 -- обычные highlight-группы, без lush-рантайма
      vim.g.zenbones_darken_comments = 45 -- комментарии тише основного текста
      vim.g.zenbones_solid_line_nr = true
      vim.g.zenbones_solid_vert_split = true
      vim.g.zenbones_lighten_noncurrent_window = true
    end,
  },
}
