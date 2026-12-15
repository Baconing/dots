{ pkgs, ... }:
{
  programs.dprint = {
    enable = true;

    includes = [
      "*.json"
      "*.md"
    ];

    settings = {
      incremental = false;

      lineWidth = 120;
      indentWidth = 2;
      newLineKind = "lf";
      useTabs = false;

      json = {
        eofNewLine = true;
        preferSingleLine = true;
        spaceSurroundingProperties = true;
        trailingCommas = "never";

        commentLine.forceSpaceAfterSlashes = true;
      };

      markdown = {
        maxBlankLines = 1;

        textWrap = "maintainAndWrap";
        wrapCodeSpans = false;

        emphasisKind = "asterisks";
        strongKind = "asterisks";
        hardBreakKind = "backslash";

        heading.kind = "atx";
        thematicBreak.kind = "dashes";
        lists.unorderedMarker = "dashes";

        codeBlock.useTabs = false;

        html.preferSingleLine = true;
      };

      plugins = (
        pkgs.dprint-plugins.getPluginList (
          plugins: with plugins; [
            dprint-plugin-json
            dprint-plugin-markdown
          ]
        )
      );
    };
  };
}
