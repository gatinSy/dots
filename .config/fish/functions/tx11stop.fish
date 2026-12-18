function tx11stop
    pkill -f awesome 2>/dev/null
    pkill -f picom 2>/dev/null

    set -l x11_pids (pgrep -f "termux.x11")
    if test -n "$x11_pids"
        kill -15 $x11_pids 2>/dev/null
        sleep 1
        set -l remaining_x11 (pgrep -f "termux.x11")
        if test -n "$remaining_x11"
            kill -9 $remaining_x11 2>/dev/null
        end
    end

    pulseaudio --kill 2>/dev/null
end
