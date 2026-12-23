# Nushell Config
$env.config.show_banner = false
$env.config.highlight_resolved_externals = true

# SSH Agent
source login.nu

# Modular configs
source scripts/prompt.nu
source scripts/aliases.nu
source ~/.cache/nushell/zoxide-init.nu
source ~/.cache/nushell/jj-completions.nu

# Custom commands
source scripts/share.nu
source scripts/transcode.nu
source scripts/krc.nu
source scripts/metafy.nu
