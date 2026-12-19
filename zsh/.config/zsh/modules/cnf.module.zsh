# https://docs.brew.sh/Command-Not-Found

function _init_cnf() {
    if command -v brew &>/dev/null; then
        local brew_repo cnf_handler
        if brew_repo="$(brew --repository 2>/dev/null)"; then
            cnf_handler="$brew_repo/Library/Homebrew/command-not-found/handler.sh"

            if [[ -r "$cnf_handler" ]]; then
                source "$cnf_handler"
            fi
        fi
    fi
    unfunction _init_cnf
}

_init_cnf
