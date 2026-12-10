
{
  extraFiles."lua/lualine/themes/matugen-lualine.lua".text = ''

    local path = vim.fn.expand("~/.config/matugen/themes/nvim-colors.json")
    local ok, m = pcall(function()
      return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
    end)
    if not ok then m = {} end

    local colors = {
      violet = m.primary,            -- normal
      blue   = m.tertiary,           -- insert
      cyan   = m.secondary,          -- visual
      red    = m.error,              -- replace
      black  = m.surface,            -- text on bright pills
      white  = m.on_surface,         -- text on dark pills
      grey   = m.surface_container,  -- dark pill background
    }

    return {
      normal = {
        a = { fg = colors.black, bg = colors.violet, gui = "italic,bold" },
        b = { fg = colors.white, bg = colors.grey, gui = "italic" },
        c = { fg = colors.white, bg = "NONE", gui = "italic" },
      },
      insert  = { a = { fg = colors.black, bg = colors.blue, gui = "italic,bold" } },
      visual  = { a = { fg = colors.black, bg = colors.cyan, gui = "italic,bold" } },
      replace = { a = { fg = colors.black, bg = colors.red, gui = "italic,bold" } },
      inactive = {
        a = { fg = m.on_tertiary_container, bg = colors.grey, gui = "italic" },
        b = { fg = m.on_tertiary_container, bg = colors.grey, gui = "italic" },
        c = { fg = m.on_tertiary_container, bg = "NONE", gui = "italic" },
      },
    }

  '';
    # local path = vim.fn.expand("~/.config/matugen/themes/nvim-colors.json")
    # local ok, c = pcall(function()
    #   return vim.json.decode(table.concat(vim.fn.readfile(path), "\n"))
    # end)
    # if not ok then c = {} end
    #
    # -- Change these four lines to match your kitty tabs
    # local active   = { fg = c.on_primary,         bg = c.primary,           gui = "italic,bold" }
    # local inactive = { fg = c.on_tertiary_container, bg = c.surface_variant, gui = "italic" }
    # local fill     = { fg = c.on_tertiary_container, bg = "NONE",              gui = "italic" }
    # local mode     = { a = active, b = inactive, c = fill }
    #
    # return {
    #   normal = mode, insert = mode, visual = mode,
    #   replace = mode, command = mode,
    #   inactive = { a = inactive, b = inactive, c = fill },
    # }

}
