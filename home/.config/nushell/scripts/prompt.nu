def format-pwd [] {
    let home = ($env.HOME? | default "")
    $env.PWD | str replace $home "~"
}

def chevron [hex: string] {
    $"(ansi {fg: '#454758', bg: $hex})\u{e0b0}(ansi reset)(ansi {fg: $hex})\u{e0b0}(ansi reset) "
}

$env.PROMPT_COMMAND = {|| $"(ansi {fg: '#ffffff', bg: '#454758'})  (format-pwd) (ansi reset)" }

$env.PROMPT_COMMAND_RIGHT = {||
    $"(ansi {fg: '#ae8fe7'})(date now | format date '%a %b %e %T %:z')(ansi reset)"
}

$env.PROMPT_INDICATOR = {|| chevron "#ae8fe7" }
$env.PROMPT_INDICATOR_VI_INSERT = $env.PROMPT_INDICATOR
$env.PROMPT_INDICATOR_VI_NORMAL = {|| chevron "#b28500" }

$env.PROMPT_MULTILINE_INDICATOR = {|| $"(ansi {fg: '#576d74'})··(ansi reset) " }
