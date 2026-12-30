export BAT_THEME="TwoDark"
export BAT_STYLE="numbers,changes,header"
export BAT_PAGER="less -R"

# Enable paging when output exceeds the terminal height
alias bat='batcat --paging=auto'

# Display entire file without paging
alias batp='batcat --paging=never'

# Display plain text without decorations
alias batn='batcat --plain'

# Force interactive pager
alias batl='batcat --paging=always'

# less
export LESS="-R -i -M"
