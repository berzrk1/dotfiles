function catp --wraps bat --description 'bat with line numbers in the pager'
    bat --paging=always $argv
end
