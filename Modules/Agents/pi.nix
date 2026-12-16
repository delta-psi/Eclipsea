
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
              id = "qwen3.5-4b.gguf";
              name = "Qwen 3.5 4B (Local Main)";
              contextWindow = 16384;
              maxTokens = 4096;
            }
            {
              id = "qwen2.5-coder-3b.gguf";
              name = "Qwen 2.5 Coder 3B (Local Code)";
              contextWindow = 16384;
              maxTokens = 4096;
            }
          ];
        };
      };
    };

    ".pi/agent/settings.json".text = builtins.toJSON {
      defaultProvider = "llama-cpp";
      defaultModel = "qwen3.5-4b.gguf";
      compaction = {
        reserveTokens = 4096;
      };
    };
  };
}
