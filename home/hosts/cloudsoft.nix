{
  pkgs,
  lib,
  ...
}: {
  # Host-specific packages for this laptop.
  home.packages = with pkgs; [
    nodejs # provides npm
    playwright
    playwright-test
    # corepack provides the yarn/pnpm shims. nodejs ships its own (older)
    # bin/corepack, so give this one priority to resolve the buildEnv clash.
    (lib.hiPrio corepack)
  ];

  programs.git.settings.user.email = "alastair.flynn@cloudsoftcorp.com";

  # pi: default model (merged into the common settings in home/pi/pi.nix).
  programs.pi-coding-agent.settings = {
    defaultProvider = "anthropic";
    defaultModel = "claude-sonnet-5-5";
  };
}
