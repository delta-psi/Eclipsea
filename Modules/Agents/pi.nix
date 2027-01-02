
{ ... }:

{
  home.file = {
    ".pi/agent/models.json".text = builtins.toJSON {
      providers = {
        llama-cpp = {
          baseUrl = "http://127.0.0.1:8080/v1";
          api = "openai-completions";
          apiKey = "local";
          models = [
            {
              id = "qwen3.5-2b";
              name = "Qwen 3.5 2B (Light)";
              reasoning = false;
              contextWindow = 16384; # 8192;
              maxTokens = 8192; # 2048;
            }
            {
              id = "qwen3.5-4b";
              name = "Qwen 3.5 4B (Heavy)";
              reasoning = true;
              contextWindow = 8192;
              maxTokens = 4096;
            }
            {
              id = "qwen2.5-coder-3b";
              name = "Qwen 2.5 Coder 3B (Code)";
              reasoning = false;
              contextWindow = 8192;
              maxTokens = 2048;
            }
          ];
        };
      };
    };

    ".pi/agent/settings.json".text = builtins.toJSON {
      defaultProvider = "llama-cpp";
      defaultModel = "qwen3.5-2b";
      defaultThinkingLevel = "off";
      compaction = {
        reserveTokens = 2048;
      };
    };
  };
}
