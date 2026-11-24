{ config, ... }:
{
  services.karakeep = {
    enable = true;
    environmentFile = config.sops.secrets.karakeep.path;
    extraEnvironment = {
      PORT = "1234";
      # Enable registration for the first user, then disable it.
      DISABLE_SIGNUPS = "false";
      DISABLE_NEW_RELEASE_CHECK = "true";
      OPENAI_BASE_URL = "https://generativelanguage.googleapis.com/v1beta";
      INFERENCE_TEXT_MODEL = "gemini-3.5-flash-lite";
      INFERENCE_IMAGE_MODEL = "gemini-3.5-flash-lite";
      EMBEDDING_TEXT_MODEL = "gemini-embedding-2";
      EMBEDDING_DIMENSIONS = "3072";
      INFERENCE_ENABLE_AUTO_SUMMARIZATION = "true";
    };
  };
  sops.secrets.karakeep = { };
}
