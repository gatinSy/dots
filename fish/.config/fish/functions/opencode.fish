function opencode
    set -l bin ~/.opencode/bin/opencode
    if not pgrep -f "opencode serve --service" >/dev/null
        nohup grun $bin serve --service >/dev/null 2>&1 &
        disown
        sleep 3
    end
    grun $bin $argv
end