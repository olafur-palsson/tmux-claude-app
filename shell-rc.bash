# Shell for the Ctrl+Y popup: your normal bash, plus Esc on its own closes the popup.
[[ -f ~/.bashrc ]] && source ~/.bashrc
bind 'set keyseq-timeout 80' # how long a lone Esc waits to make sure it isn't an arrow key etc.
bind -x '"\e": exit'
