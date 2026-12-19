{ pkgs, username, ... }:
{
  home.packages = with pkgs; [
    git-credential-oauth
  ];

  programs = {
    git = {
      enable = true;
      package = pkgs.gitFull;
      lfs.enable = true;
      settings = {
        user = {
          name = "Brenden (Baconing) Freier";
          email = if username == "bkfreier" then "bkfreier@mtu.edu" else "iam@baconi.ng";
        };
        push.autoSetupRemote = true;
        pull.rebase = false;
        credential = {
          helper = [
            "cache --timeout 21600"
            "oauth"
            "libsecret"
          ];
          bitbucketAuthModes = "oauth";
        };
        alias = {
          pushf = "push --force-with-lease --force-if-includes";
          amend = "commit --amend";
        };
      };
      signing = {
        signByDefault = true;
      };
    };
  };
}
