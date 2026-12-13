function fish_prompt --description 'Short PWD, error status and symbol'
    set -l last_pipestatus $pipestatus
    set -lx __fish_last_status $status # Нужно для __fish_print_pipestatus

    # Определение цвета директории и символа ($ для обычного пользователя, # для root)
    set -l color_cwd
    set -l suffix
    if functions -q fish_is_root_user; and fish_is_root_user
        set color_cwd (set -q fish_color_cwd_root; and echo $fish_color_cwd_root; or echo $fish_color_cwd)
        set suffix '#'
    else
        set color_cwd $fish_color_cwd
        set suffix '$'
    end

    # 1. Сокращённая директория (например, ~/tet4-server или ~/p/my-app)
    set_color $color_cwd
    echo -n (prompt_pwd)
    set_color normal

    # 2. Код ошибки (выводится в скобках [code], только если была ошибка)
    set -l status_color (set_color $fish_color_status)
    set -l statusb_color (set_color --bold $fish_color_status)
    set -l prompt_status (__fish_print_pipestatus " [" "]" "|" "$status_color" "$statusb_color" $last_pipestatus)
    echo -n $prompt_status
    set_color normal

    # 3. Знак доллара
    echo -n " $suffix "
end
