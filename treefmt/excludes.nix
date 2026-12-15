_: {
  settings = {
    on-unmatched = "fatal";

    excludes = [
      ".git/**"
      "LICENSE"
      "*.png"
      "*.disabled"

      "README.md" # TODO: ../programs/default.nix:9
      "renovate.json" # TODO: ../programs/default.nix:9
    ];
  };
}
