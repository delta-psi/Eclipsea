
{ lib, ... }:

{
  markview = {
    enable = true;
    settings = {
      preview = {
        filetypes = [
          "markdown"
          "markdown_inline"
          "quarto"
          "rmd"
          "codecompanion"
          "codecompanion_chat_input"
        ];
        ignore_buftypes.__empty = null;
        conceallevel = 2;
        icon_provider = "devicons";
        hybrid_mode = {
          enable = true;
        };
        callbacks = {
          on_attach = {
            __raw = ''
              function(_, win)
                vim.wo[win].conceallevel = 2
                vim.wo[win].concealcursor = "nc"
              end
            '';
          };
          on_enable = {
            __raw = ''
              function(_, win)
                vim.wo[win].conceallevel = 2
                vim.wo[win].concealcursor = "nc"
              end
            '';
          };
          on_render = {
            __raw = ''
              function(_, win)
                vim.wo[win].conceallevel = 2
                vim.wo[win].concealcursor = "nc"
              end
            '';
          };
          on_mode_change = {
            __raw = ''
              function(_, win)
                vim.wo[win].conceallevel = 2
                vim.wo[win].concealcursor = "nc"
              end
            '';
          };
        };
      };
      markdown = {
        headings = {
          enable = true;
          org_indent_wrap = false;
        }// lib.genAttrs [ "heading_1" "heading_2" "heading_3" "heading_4" "heading_5" "heading_6" ] (_: {
          style = "label";
          padding_left = " ";
          padding_right = " ";
          # corner_left = "";
          # corner_right = "";
        });
        tables.enable = true;
        code_blocks = {
          enable = true;
          # style = "block";
          sty = "simple";
        };
        list_items.enable = true;
        checkboxes.enable = true;
        block_quotes.wrap = false;
        list_items.wrap = false;
      };
      markdown_inline.checkboxes = {
        checked   = { text = "󰗠"; hl = "MarkviewCheckboxChecked"; };
        unchecked = { text = "󰄱"; hl = "MarkviewCheckboxUnchecked"; };
        custom = [
          { match_string = "-"; text = "󰥔"; hl = "MarkviewCheckboxPending"; }
          { match_string = "~"; text = "󰰱"; hl = "MarkviewCheckboxCancelled"; }
        ];
      };
      latex = {
        enable = false;
        blocks = { enable = false; };
        inlines = { 
          enable = false; 
          padding_left = "";
          padding_right = "";
          hl = "Normal";
        };
        subscripts = { enable = false; };
        superscripts = { enable = false; };
        symbols = { enable = false; };
        commands = { enable = false; };
      };
    };
  };


}
