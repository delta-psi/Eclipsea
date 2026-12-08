
{
  csvview = {
    enable = true;
    settings = {
      parser = {
        async_chunksize = 30;
        delimiter = {
          ft = {
            csv = ",";
            tsv = "\t";
          };
          fallbacks = [
            ","
            "\t"
            ";"
            "|"
            ":"
            " "
          ];
        };
        quote_char = ''"'';
        max_lookahead = 50;
      };
      view = {
        display_mode = "border";
        min_column_width = 5;
        spacing = 4;
        header_lnum = true;
        sticky_header = {
          enabled = true;
          separator = "─";
        };
      };
      keymaps = {
        # Text objects for selecting fields
        textobject_field_inner = {
          __unkeyed-1 = "if";
          mode = [ "o" "x" ];
        };
        textobject_field_outer = {
          __unkeyed-1 = "af";
          mode = [ "o" "x" ];
        };

        # Excel-like navigation
        jump_next_field_end = {
          __unkeyed-1 = "<Tab>";
          mode = [ "n" "v" ];
        };
        jump_prev_field_end = {
          __unkeyed-1 = "<S-Tab>";
          mode = [ "n" "v" ];
        };
        jump_next_row = {
          __unkeyed-1 = "<Enter>";
          mode = [ "n" "v" ];
        };
        jump_prev_row = {
          __unkeyed-1 = "<S-Enter>";
          mode = [ "n" "v" ];
        };
        # textobject_field_inner = { "if"; mode = [ "o" "x" ]; };
        # textobject_field_outer = { "af"; mode = { "o"; "x" } };
        #
        # # Use <Tab> and <S-Tab> to move horizontally between fields.
        # # Use <Enter> and <S-Enter> to move vertically between rows.
        # # Note: In terminals, you may need to enable CSI-u mode to use <S-Tab> and <S-Enter>.
        # jump_next_field_end = { "<Tab>", mode = { "n", "v" } };
        # jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } };
        # jump_next_row = { "<Enter>", mode = { "n", "v" } };
        # jump_prev_row = { "<S-Enter>", mode = { "n", "v" } };
      };
    };
  };
}
