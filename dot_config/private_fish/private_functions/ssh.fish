function ssh --wraps ssh --description 'ssh with a TERM every host has a terminfo entry for'
    TERM=xterm-256color command ssh $argv
end
