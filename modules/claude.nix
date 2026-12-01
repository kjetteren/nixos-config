{ inputs, ... }: {
  imports = [ inputs.claude-desktop.nixosModules.default ];

  programs.claude-desktop = {
    enable = true;
    cowork = {
      enable = true;
      users = [ "kjetteren" ];
    };
  };
}
