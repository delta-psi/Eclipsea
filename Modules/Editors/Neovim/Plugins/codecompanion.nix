
{
  codecompanion = {
    enable = true;

    settings = {
      extensions = {
        spinner = {
          opts = {
            style = "lualine";
          };
        };
      };
      adapters = {
        http = {
          llama_cpp = {
            __raw = ''
              function()
                return require("codecompanion.adapters").extend("openai_compatible", {
                  env = {
                    url = "http://127.0.0.1:8080",
                    api_key = "TERM", -- non-empty placeholder for local llama-server
                    chat_url = "/v1/chat/completions",
                    models_endpoint = "/v1/models",
                  },
                  schema = {
                    model = {
                      default = "qwen2.5-coder-3b", -- match exact ID from /v1/models
                    },
                  },
                })
              end
            '';
          };
        };
      };

      strategies = {
        agent = {
          adapter = "llama_cpp";
        };
        chat = {
          adapter = "llama_cpp";
        };
        inline = {
          adapter = "llama_cpp";
        };
      };

      interactions = {
        chat = {
          adapter = {
            name = "llama_cpp";
            model = "qwen2.5-coder-3b";
          };
        };
        inline = {
          adapter = {
            name = "llama_cpp";
            model = "qwen2.5-coder-3b";
          };
        };
      };

      display = {
        action_palette = {
          opts = {
            show_default_prompt_library = true;
          };
          provider = "default";
        };
        chat = {
          input = {
            layout = "split";
            height = 8;
          };
          window = {
            layout = "vertical";
            position = "right";
            sticky = true;
            opts = {
              breakindent = true;
            };
          };
          title.position = "winbar";
          show_header_separator = false;
          fold_context = true;
          intro_message = "Ask away. Press ? for keymaps";
        };
      };

    };
  };

  codecompanion-history = {
    enable = true;
    settings = {
      auto_save = false;
      continue_last_chat = true;
      memory = {
        index_on_startup = true;
        notify = false;
      };
      picker = "snacks";
      summary = {
        generation_opts = {
          model = "qwen2.5-coder-3b";
        };
      };
      # title_generation_opts = {
      #   model = "gpt-4o-mini";
      #   refresh_every_n_prompts = 3;
      # };
    };
  };
}
