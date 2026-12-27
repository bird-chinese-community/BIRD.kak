hook global BufCreate '(.+\.bird[236]?|(.*/)?bird[236]?\.conf)' %{
    set-option buffer filetype bird
}

hook -group bird-highlight global WinSetOption filetype=bird %{
    require-module bird
    add-highlighter window/bird ref bird
    hook -once -always window WinSetOption filetype=.* %{
        remove-highlighter window/bird
    }
}

provide-module bird %{
    add-highlighter shared/bird regions
    add-highlighter shared/bird/code default-region group
    add-highlighter shared/bird/comment region '#' $ fill comment
    add-highlighter shared/bird/block region '/\*' '\*/' fill comment
    add-highlighter shared/bird/string region '"' '(?<!\\)(\\\\)*"' fill string
    add-highlighter shared/bird/name region "'" "'" fill variable

    add-highlighter shared/bird/code/ regex \
        '\b(router|id|include|define|protocol|template|filter|function|table|attribute|route|from|to|as|local|neighbor|import|export|limit|keep|filtered|where|if|then|else|case|return|accept|reject|log|debug|thread|group)\b' 0:keyword
    add-highlighter shared/bird/code/ regex \
        '\b(ipv[46]|vpn[46]|roa[46]|flow[46]|bgp|ospf|rip|babel|bfd|static|device|direct|kernel|pipe|rpki|bmp|mrt|radv)\b' 0:type
    add-highlighter shared/bird/code/ regex \
        '\b(on|off|yes|no|true|false|all|none|internal|external)\b' 0:value
    add-highlighter shared/bird/code/ regex \
        '(\b[0-9a-fA-F]*:|::)[0-9a-fA-F:.]+(/\d+)?|\b\d+(\.\d+){0,3}(/\d+)?\b' 0:value
    add-highlighter shared/bird/code/ regex \
        '\b(define|function|filter)\h+(\w+)' 2:variable
}
