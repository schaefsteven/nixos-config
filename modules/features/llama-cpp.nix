{ pkgs, ... }:

let
  nasIp = "192.168.1.2";
  port = 31028;
in
{
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;

    settings = {
      host = "0.0.0.0";
      inherit port;

      models-max = 1;           # only one model loaded at a time
      sleep-idle-seconds = 600; # free memory after 10 idle minutes

      models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
        # Main model: bigger than VRAM, so experts live in system RAM
        # and the busiest ones are cached on the GPU.
        "qwen4-35b" = {
          hf-repo = "unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS";
          no-mmproj = true;     # text only; remove to enable image input
          ctx-size = 32768;
          cpu-moe = true;
          moe-cache-mib = 8192; # lower this if you run out of VRAM
        };

        # Fallback: smaller, fits on the GPU.
        "gpt-oss-20b" = {
          hf-repo = "ggml-org/gpt-oss-20b-GGUF";
          ctx-size = 32768;
        };
      };
    };
  };

  # Workaround from the NixOS wiki for the Vulkan shader cache error
  systemd.services.llama-cpp.environment = {
    XDG_CACHE_HOME = "/var/cache/llama-cpp";
    MESA_SHADER_CACHE_DIR = "/var/cache/llama-cpp";
  };

  # Only let the NAS reach the API.
  # This is for the iptables firewall. If you set networking.nftables.enable,
  # use this instead:
  #   networking.firewall.extraInputRules =
  #     "ip saddr ${nasIp} tcp dport ${toString port} accept";
  networking.firewall.extraCommands = ''
    iptables -A nixos-fw -p tcp -s ${nasIp} --dport ${toString port} -j nixos-fw-accept
  '';
}
