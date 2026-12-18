function tx11start
    pkill -x awesome 2>/dev/null
    pkill -x picom 2>/dev/null
    pkill -f "termux.x11" 2>/dev/null
    pulseaudio --kill 2>/dev/null
    sleep 1

    pulseaudio --start --load="module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1" --exit-idle-time=-1

    set -gx XDG_RUNTIME_DIR $TMPDIR
    set -gx PULSE_SERVER 127.0.0.1

    termux-x11 :0 >/dev/null &
    sleep 3

    am start --user 0 -n com.termux.x11/com.termux.x11.MainActivity >/dev/null 2>&1
    sleep 1

    env DISPLAY=:0 picom >/dev/null 2>&1 &
    sleep 2

    env DISPLAY=:0 dbus-launch --exit-with-session awesome >/dev/null 2>&1 &
end
