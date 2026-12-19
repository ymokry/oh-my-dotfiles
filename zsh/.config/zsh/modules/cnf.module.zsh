# https://docs.brew.sh/Command-Not-Found

function _init_cnf() {
    if command -v brew &>/dev/null; then
        local cnf_handler
        cnf_handler="$(brew --repository)/Library/Homebrew/command-not-found/handler.sh"

        if [[ -r "$cnf_handler" ]]; then
            source "$cnf_handler"
        fi
    fi
    unfunction _init_cnf
}

_init_cnf
