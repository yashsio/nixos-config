return {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.gruvbox_material_background = "hard"
    vim.g.gruvbox_material_foreground = "material"
    vim.g.gruvbox_material_spell_foreground = "colored"
    vim.g.gruvbox_material_enable_italic = 1
    vim.g.gruvbox_material_enable_bold = 1
    vim.g.gruvbox_material_cursor = "auto"
    vim.g.gruvbox_material_transparent_background = 1
    vim.g.gruvbox_material_dim_inactive_windows = 0
    vim.g.gruvbox_material_diagnostic_text_highlight = 1
    vim.g.gruvbox_material_diagnostic_line_highlight = 1
    vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
    vim.g.gruvbox_material_float_style = "bright"
    vim.g.gruvbox_material_better_performance = 1

    vim.cmd.colorscheme("gruvbox-material")

    vim.keymap.set("n", "<leader>ut", function()
      vim.g.gruvbox_material_foreground = vim.g.gruvbox_material_foreground == "material" and "original" or "material"
      vim.cmd.colorscheme("gruvbox-material")
    end, { desc = "toggle gruvbox material/original" })
  end,
}
