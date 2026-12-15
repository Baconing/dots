_: {
  imports = [
    # Linters
    ./yamllint.nix

    # Formatters

    # Combo/Ambiguous
    # ./dprint.nix # TODO: wait for nixpkgs to update dprint plugins
  ];

  programs = {
    # Linters
    actionlint.enable = true;

    # Formatters
    nixfmt.enable = true;

    # Combo/Ambiguous
    # ...
  };
}
