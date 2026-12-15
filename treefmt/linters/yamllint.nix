_: {
  programs.yamllint = {
    enable = true;
    
    excludes = [
      ".*(?:\.secret|secret)\.yaml$"
    ];

    settings = {
      extends = "default";

      rules = {
        anchors = {
          forbid-undeclared-aliases = true;
          forbid-duplicated-anchors = true;
          forbid-unused-anchors = true;
        };
        braces = {
          min-spaces-inside = 1;
          max-spaces-inside = 1;
          min-spaces-inside-empty = 0;
          max-spaces-inside-empty = 0;
        };
        brackets = {
          min-spaces-inside = 1;
          max-spaces-inside = 1;
          min-spaces-inside-empty = 0;
          max-spaces-inside-empty = 0;
        };
        colons = {
          max-spaces-before = 0;
          max-spaces-after = 1;
        };
        commas = {
          max-spaces-before = 0;
          max-spaces-after = 1;
        };
        comments = {
          level = "error";
          require-starting-space = true;
          ignore-shebangs = true;
          min-spaces-from-content = 1;
        };
        comments-indentation = "disable";
        document-end = "disable";
        document-start = "disable";
        empty-lines = "enable";
        empty-values = "enable";
        float-values = {
          require-numeral-before-decimal = true;
        };
        key-duplicates = {
          forbid-duplicated-merge-keys = true;
        };
        key-ordering = "disable";
        line-length = {
          max = 120;
          allow-non-breakable-words = true;
          allow-non-breakable-inline-mappings = true;
        };
        new-line-at-end-of-file = "enable";
        new-lines = "enable";
        octal-values = {
          forbid-implicit-octal = true;
          forbid-explicit-octal = true;
        };
        quoted-strings = {
          quote-type = "double";
          required = "only-when-needed";
        };
        trailing-spaces = "enable";
        truthy = {
          level = "error";
        };
      };
    };
  };
}
