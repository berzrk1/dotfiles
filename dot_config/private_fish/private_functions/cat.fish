function cat --wraps bat --description 'bat without line numbers or paging'
    bat --paging=never --style=plain --wrap=never $argv
end
