get-config := "/usr/libexec/kin7-config-get"
set-config := "/usr/libexec/kin7-config-set"

get-task-manager:
    @{{ get-config }} task-manager task-manager

set-task-manager $option="choose":
    #!/bin/bash

    set -e pipefail
    OPTIONS=("task-manager system-monitor")

    if [[ $option == "choose" ]]; then
        echo -e "Choose an app to be your Task Manager.\nTask Manager is a recreation of the Windows 7 task manager.\nSystem Monitor is KDE's built-in task manager."
        option=$(gum choose $OPTIONS)
    fi

    if [[ $(echo $OPTIONS | sed "s/$option/ /g") == $OPTIONS ]]; then
        echo "Invalid option '$option':"
        echo $OPTIONS
        exit 1
    fi

    TARGET=""
    DELETE_TARGET=""

    case $option in
        task-manager)
            TARGET="org.kde.plasma-systemmonitor"
            DELETE_TARGET="linux-taskmgr"
          ;;
        system-monitor)
            TARGET="linux-taskmgr"
            DELETE_TARGET="org.kde.plasma-systemmonitor"
          ;;
    esac

    7just _mask-desktop-file $TARGET $DELETE_TARGET

    {{ set-config }} system-monitor $option

get-file-explorer:
    @{{ get-config }} file-explorer dolphin

set-file-explorer $option="choose":
    #!/bin/bash
    
    OPTIONS=("file-explorer dolphin")

    if [[ $option == "choose" ]]; then
        echo -e "Choose an app to be your File Explorer.\nFile Explorer is a recreation of the Windows 7 file explorer. (Has less features than dolphin)\nDolphin is KDE's built-in file explorer."
        option=$(gum choose $OPTIONS)
    fi

    if [[ $(echo $OPTIONS | sed "s/$option/ /g") == $OPTIONS ]]; then
        echo "Invalid option '$option':"
        echo $OPTIONS
        exit 1
    fi

    TARGET=""
    DELETE_TARGET=""

    case $option in
        file-explorer)
            TARGET="org.kde.dolphin"
            DELETE_TARGET="linux-explorer"
          ;;
        dolphin)
            TARGET="linux-explorer"
            DELETE_TARGET="org.kde.dolphin"
          ;;
    esac

    7just _mask-desktop-file $TARGET $DELETE_TARGET

    {{ set-config }} file-explorer $option

_mask-desktop-file $target $delete_target:
    #!/bin/bash
    
    rm -f ~/.local/share/applications/$delete_target.desktop
    cp /usr/share/applications/$target.desktop ~/.local/share/applications
    sed -i "s/\[Desktop Entry\]/[Desktop Entry]\nNoDisplay=true/" ~/.local/share/applications/$target.desktop

