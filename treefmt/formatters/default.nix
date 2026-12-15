_: {
  imports = [
    ./yamlfmt.nix
  ];

  programs = {
    nixfmt.enable = true;
  };
}
