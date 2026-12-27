hook -group bird-ts-colors global BufSetOption filetype=bird %{
    set-face buffer ts_comment comment
    set-face buffer ts_string string
    set-face buffer ts_keyword keyword
    set-face buffer ts_constant value
    set-face buffer ts_function function
    set-face buffer ts_boolean value
    set-face buffer ts_number value
    set-face buffer ts_type type
    set-face buffer ts_attribute attribute
    set-face buffer ts_operator operator
    set-face buffer ts_module module
    set-face buffer ts_variable variable
    set-face buffer ts_property variable

    remove-hooks buffer bird-ts-reset
    hook -group bird-ts-reset -once -always buffer BufSetOption 'filetype=((?!bird).*|bird.+)' %{
        unset-face buffer ts_comment
        unset-face buffer ts_string
        unset-face buffer ts_keyword
        unset-face buffer ts_constant
        unset-face buffer ts_function
        unset-face buffer ts_boolean
        unset-face buffer ts_number
        unset-face buffer ts_type
        unset-face buffer ts_attribute
        unset-face buffer ts_operator
        unset-face buffer ts_module
        unset-face buffer ts_variable
        unset-face buffer ts_property
    }
}
