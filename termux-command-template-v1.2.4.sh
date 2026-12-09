termux_run() {
    local workdir fifo capture tee_pid RC tee_rc clipboard_pid had_monitor
    local status_dir status_file

    for i in 1 2 3 4 5 6 7; do printf "\n"; done
    printf "\\033[36m████████████\\033[33m████████████\\033[31m████████████\\033[32m████████████\\033[35m████████████\\033[0m\n"
    for i in 1 2 3 4 5 6 7; do printf "\n"; done

    workdir=$(mktemp -d "${TMPDIR:-$HOME}/termux-run.XXXXXX") || {
        printf "警告：无法创建临时目录，本次不复制剪贴板。\n" >&2
        "$@"; RC=$?
        printf "检查退出码: %s\n" "$RC"
        for i in 1 2 3 4; do printf "\n"; done
        return "$RC"
    }

    fifo="$workdir/output.fifo"
    capture="$workdir/output.txt"

    if ! mkfifo "$fifo"; then
        printf "警告：无法创建输出管道，本次不复制剪贴板。\n" >&2
        rm -rf -- "$workdir"
        "$@"; RC=$?
        printf "检查退出码: %s\n" "$RC"
        for i in 1 2 3 4; do printf "\n"; done
        return "$RC"
    fi

    tee "$capture" < "$fifo" &
    tee_pid=$!

    if "$@" > "$fifo" 2>&1; then
        RC=0
    else
        RC=$?
    fi

    wait "$tee_pid"
    tee_rc=$?
    printf "检查退出码: %s\n" "$RC" | tee -a "$capture"

    if command -v termux-clipboard-set >/dev/null 2>&1; then
        status_dir="$HOME/.termux-run-status"

        if mkdir -p "$status_dir"; then
            status_file="$status_dir/${workdir##*/}.status"

            case $- in
                *m*) had_monitor=1; set +m ;;
                *) had_monitor=0 ;;
            esac

            setsid nohup sh -c '
                capture=$1
                workdir=$2
                status_file=$3

                timeout -k 2s 8s termux-clipboard-set \
                    < "$capture" \
                    > "$workdir/clipboard.stdout" \
                    2> "$workdir/clipboard.stderr"
                clipboard_rc=$?

                status_tmp="${status_file}.tmp.$$"
                {
                    printf "SET_RC=%s\n" "$clipboard_rc"
                    printf "CAPTURE=%s\n" "$capture"
                    printf "WORKDIR=%s\n" "$workdir"
                } > "$status_tmp" && mv -f -- "$status_tmp" "$status_file"

                if [ "$clipboard_rc" -eq 0 ]; then
                    rm -rf -- "$workdir"
                fi

                exit "$clipboard_rc"
            ' termux-run-clipboard "$capture" "$workdir" "$status_file" \
                </dev/null >/dev/null 2>&1 &

            clipboard_pid=$!
            disown "$clipboard_pid" 2>/dev/null

            if [ "$had_monitor" -eq 1 ]; then set -m; fi
        else
            printf "警告：无法创建剪贴板状态目录，保留本次输出文件。\n" >&2
        fi
    else
        printf "警告：未找到剪贴板命令，本次未复制剪贴板。\n" >&2
    fi

    if [ "$tee_rc" -ne 0 ]; then
        printf "警告：输出捕获过程异常（状态码 %s）。\n" "$tee_rc" >&2
    fi

    for i in 1 2 3 4; do printf "\n"; done
    return "$RC"
}
