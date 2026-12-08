setopt correct
setopt prompt_subst
setopt ignore_eof
setopt nobeep

# history setting
setopt extended_history
setopt share_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_no_store
setopt hist_reduce_blanks
setopt hist_verify

# complete setting
setopt complete_in_word

# directory control
setopt auto_cd
setopt auto_pushd

case ${OSTYPE} in
    darwin*)
        ;;
    linux*)
        setopt re_match_pcre
        ;;
esac
