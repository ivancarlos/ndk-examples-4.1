#!/usr/bin/env bash

PACKAGE="$1"
ACTIVITY="$2"

case "$3" in
    start)
        adb shell am start -n $PACKAGE/$ACTIVITY
        ;;
    stop)
        adb shell am force-stop $PACKAGE
        ;;
    restart)
        adb shell am force-stop $PACKAGE
        sleep 1
        adb shell am start -n $PACKAGE/$ACTIVITY
        ;;
    log)
        adb logcat | grep -i android.app.NativeActivity
        ;;
    *)
        echo "Uso: $0 {start|stop|restart|log}"
        ;;
esac

exit 0

