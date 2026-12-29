#!/system/bin/sh
# Boot ADSP remoteproc so PMIC Glink exposes /sys/class/power_supply/battery
if [ -d /firmware/image ] && [ -d /vendor/firmware ]; then
    cp /firmware/image/adsp* /vendor/firmware/ 2>/dev/null
fi
for rproc in /sys/class/remoteproc/remoteproc*; do
    [ -f "$rproc/name" ] || continue
    case "$(cat "$rproc/name" 2>/dev/null)" in
        *adsp*)
            state="$(cat "$rproc/state" 2>/dev/null)"
            if [ "$state" != "running" ]; then
                echo start > "$rproc/state" 2>/dev/null
            fi
            break
            ;;
   esac
done