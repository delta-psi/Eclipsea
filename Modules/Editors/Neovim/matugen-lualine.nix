
{
  extraFiles."lua/lualine/themes/matugen-lualine.lua".text = ''
    local path = vim.fn.expand("~/.config/matugen/themes/nvim-colors.json")
    local ok, c = pcall(function()
      return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
    end)
    if not ok then c = {} end

    -- Change these four lines to match your kitty tabs
    local active   = { fg = c.on_primary,         bg = c.primary,           gui = "italic,bold" }
    local inactive = { fg = c.on_tertiary_container, bg = c.surface_variant, gui = "italic" }
    local fill     = { fg = c.on_surface_variant, bg = "NONE",              gui = "italic" }
    local mode     = { a = active, b = inactive, c = fill }

    return {
      normal = mode, insert = mode, visual = mode,
      replace = mode, command = mode,
      inactive = { a = inactive, b = inactive, c = fill },
    }
  '';
}
