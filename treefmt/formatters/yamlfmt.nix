_:
{
    programs.yamlfmt = {
        enable = true;
        settings = {
            formatter = {
                type = "basic";
                indent = 2;
                retain_line_breaks = true;
                eof_newline = false;
                array_indent = 2;
                force_quote_style = "double";
            };
        };
    };
}