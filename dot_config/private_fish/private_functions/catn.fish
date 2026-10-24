function catn --wraps bat --description 'bat with line numbers, no paging'
    bat --paging=never $argv
end
