_: {
  imports = [
    ./yamllint.nix
  ];

  programs = {
    actionlint.enable = true;
  };
}
