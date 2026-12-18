
{
  codecompanion = {
    enable = true;

    settings = {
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
        };
      };

    };
  };
}
