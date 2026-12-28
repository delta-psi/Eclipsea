
{ pkgs, config, ... }:

let 
  render-latex-nvim-src = pkgs.fetchFromGitHub {
    owner = "techwizrd";
    repo = "render-latex.nvim";
    rev = "v0.1.0-rc3";
    hash = "sha256-aPoUVIR9wx/7F7dkzXht6ipm/A+tYYWPrRV21Ixs4Oo=";
  };

  render-latex-worker = pkgs.rustPlatform.buildRustPackage {
    pname = "render-latex-worker";
    version = "v0.1.0-rc3";
    src = render-latex-nvim-src;
    cargoLock = {
      lockFile = "${render-latex-nvim-src}/Cargo.lock";
      outputHashes = {
        "ratex-font-0.1.4" = "sha256-/iYc5D2jnNGmztYsAnHJuV84XkS9E8EbZTE4xHwp9ic=";       
      };
    };
  };

  matugen-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "matugen.nvim";
    version = "unstable";
    src = pkgs.fetchFromGitHub {
      owner = "Senal-D-A-Gunaratna";
      repo = "matugen.nvim";
      rev = "8e42f63f9da5013f824a3bef106d4863b844377f";
      hash = "sha256-GcxtY4IFgr5W1/ICquM6gnNQVB6yOQOmicsknwms3/c=";
    };
  };

  matugen-overrides = pkgs.writeTextDir "transparent.lua" ''
    return function(c, hl)
      -- Snacks explorer, picker and inputs
      hl("NormalFloat",       { fg = c.on_surface, bg = "NONE" })
      hl("FloatBorder",       { fg = c.primary, bg = "NONE" })
      hl("FloatTitle",        { fg = c.primary, bg = "NONE", bold = true })
      hl("SnacksNormal",      { fg = c.on_surface, bg = "NONE" })
      hl("SnacksNormalNC",    { fg = c.on_surface_variant, bg = "NONE" })
      hl("SnacksBorder",      { fg = c.outline_variant, bg = "NONE" })
      hl("SnacksPickerBorder",{ fg = c.primary, bg = "NONE" })
      hl("SnacksPickerTitle", { fg = c.primary, bg = "NONE", bold = true })
      hl("SnacksInputNormal", { fg = c.on_surface, bg = "NONE" })
      hl("SnacksInputBorder", { fg = c.primary, bg = "NONE" })
      hl("SnacksInputTitle",  { fg = c.primary, bg = "NONE" })

      -- Statusline and tabline fill
      hl("StatusLine",   { fg = c.on_surface_variant, bg = "NONE" })
      hl("StatusLineNC", { fg = c.on_surface_variant, bg = "NONE" })
      hl("TabLineFill",  { bg = "NONE" })
      hl("TabLine",      { bg = "NONE" })
      hl("TabLineSel",   { bg = "NONE" })
    end
  '';

  himalaya-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "himalaya.nvim";
    version = "git";
    src = pkgs.fetchFromGitHub {
      owner = "knownasnaffy";
      repo = "himalaya.nvim";
      # rev = "81a283beba8d628b9977d82270d0110bc743a6ca";
      rev = "main";
      hash = "sha256-hMGa9iTEvODyOEj9gwa082oTTEPpuCps5OK7oNsy2sM=";
    };
    dependencies = [ pkgs.vimPlugins.nui-nvim ];
  };
  codecompanion-spinners = pkgs.vimUtils.buildVimPlugin {
    pname = "codecompanion-spinners.nvim";
    version = "unstable";
    src = pkgs.fetchFromGitHub {
      owner = "lalitmee";
      repo = "codecompanion-spinners.nvim";
      rev = "main"; # replace with a commit SHA
      hash = "sha256-SOjECXjHu+JjGIAFDFroOyHsBqYGK3+xZ8f7w7yjFvQ=";
    };
    doCheck = false; # optional spinner backends can fail the require check
  };
in
{
  extraConfigVim = ''
    let g:vimtex_view_automatic = 1
  '';

  extraPackages = with pkgs; [
    python3Packages.pylatexenc
    neovim-remote  
    fd 
    ghostscript
    trash-cli
    poppler-utils
  ];

  extraPlugins = [
    matugen-nvim
    himalaya-nvim
    codecompanion-spinners
  ];

  extraConfigLuaPre = ''
    require("matugen").setup({
      load_theme = true,
      palette_path = "${config.xdg.configHome}/matugen/themes/nvim-colors.json",
      custom_templates = "${matugen-overrides}",
    })
  '';

  extraConfigLua = ''

    -- vim.cmd("colorscheme matugen")
    -- vim.api.nvim_create_autocmd("Signal", {
    --     pattern = "SIGUSR1",
    --     command = "colorscheme matugen",
    -- })

    require("himalaya").setup({
      icons_enabled = true,
      wrap_folder_navigation = true,
      sidebar = { width = 30 },
      split_ratio = 0.4,
    })
    
    local typst_write_timer = nil

    local function schedule_typst_write()
      if typst_write_timer then
        typst_write_timer:stop()
        typst_write_timer:close()
      end
      typst_write_timer = (vim.uv or vim.loop).new_timer()
      typst_write_timer:start(400, 0, vim.schedule_wrap(function()
        if vim.bo.filetype == "typst" and vim.bo.modified then
          vim.cmd("silent! noautocmd update")
        end
      end))
    end

    vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
      pattern = "*.typ",
      group = vim.api.nvim_create_augroup("TypstLiveWrite", { clear = true }),
      callback = schedule_typst_write,
    })

    local function open_typst_preview()

    local sock = vim.env.KITTY_LISTEN_ON
    if sock == nil or vim.b.typst_preview_started then
      return
    end
    vim.b.typst_preview_started = true

    local file = vim.fn.expand("%:p")
    local pdf = vim.fn.expand("%:p:r") .. ".pdf"
    local dir = vim.fn.expand("%:p:h")
    local log = "/tmp/typst-watch-" .. vim.fn.fnamemodify(pdf, ":t:r") .. ".log"

    local inner_cmd = string.format(
      "typst watch %s %s >%s 2>&1 & sleep 0.3; exec bookokrat --zen-mode %s",
      vim.fn.shellescape(file), vim.fn.shellescape(pdf),
      vim.fn.shellescape(log), vim.fn.shellescape(pdf)
    )

      vim.system({
        "kitten", "@", "--to", sock, "launch",
        "--location=vsplit", "--cwd", dir, "--keep-focus",
        "--title", "typst-preview", "sh", "-c", inner_cmd,
      }, { text = true }, function(res)
        local wid = vim.trim(res.stdout or "")
        if res.code ~= 0 or wid == "" then return end
        vim.defer_fn(function()
          vim.system({ "kitten", "@", "--to", sock, "send-text", "--match", "id:" .. wid, " w" })
        end, 1500)
      end)
    end

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "typst",
      group = vim.api.nvim_create_augroup("TypstPreview", { clear = true }),
      callback = open_typst_preview,
    })

    vim.g.vimtex_compiler_progname = 'nvr'
    vim.g.tex_flavor = 'latex'
    
    vim.api.nvim_create_autocmd("User", {
      pattern = "MarkviewUpdate",
      callback = function()
        if vim.bo.filetype == "markdown" then
          vim.opt_local.conceallevel = 2
          vim.opt_local.concealcursor = "nc"
        end
      end
    })

    vim.opt.runtimepath:append("${render-latex-nvim-src}")
    vim.defer_fn(function ()
      require("render_latex").setup({
        install = { auto = false, version = "v0.1.0-rc3" },
        worker = {
          bin = "${render-latex-worker}/bin/render-latex-worker",
        },
        render = {
          preset = "presentation",
          inline = "conceal",
          inline_symbols = true,
          hide_on_cmdline = false,
        },
        image = {
          backend = "kitty",
        },
      })
      require("render_latex").refresh()
    end, 100)


    -- require("plenary").setup()
    -- require("markdown-latex-render").setup()
    -- require("volt").setup()
    -- require("triforce").setup()
    -- require("typr").setup()
  '';
}
