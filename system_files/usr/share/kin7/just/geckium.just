geckium-latest := "b0.20.21.2"

install-geckium $profile_path="choose":
    #!/bin/bash
    
    set -e
    GECKIUM_PATH=/tmp/geckium-k7
    MAJOR_FEDORA_VERSION=$(7just-debug _get-fedora-version)

    7just-debug _open-firefox-support
    
    PROFILE_PATH=""
    if [[ $profile_path == "choose" ]]; then
        read -p "Find the 'Profile Directory' field and paste it here: " PROFILE_PATH
    else
        PROFILE_PATH=$profile_path
    fi

    if [[ ! -d $PROFILE_PATH ]]; then
        echo "Path not found. Aborting..."
        exit 1
    fi
    
    cd /tmp
    
    curl -OSsL https://github.com/Neo-Kitchenfox/Geckium/releases/download/b0.20.21.2/Geckium_Public_Beta_1.19.7.zip
    unzip -d /tmp/geckium Geckium_Public_Beta_1.19.7.zip

    mkdir -p $GECKIUM_PATH/usr/lib64/firefox/
    mkdir -p $GECKIUM_PATH/usr/lib/extension-release.d/
    
    cp -r "/tmp/geckium/Firefox Folder/"* $GECKIUM_PATH/usr/lib64/firefox
    rm -f $GECKIUM_PATH/usr/lib/extension-release.d/extension-release.geckium-k7
    (
        echo "ID=fedora"
        echo "VESRION_ID=$MAJOR_FEDORA_VERSION"
    ) > $GECKIUM_PATH/usr/lib/extension-release.d/extension-release.geckium-k7


    sudo mkdir -p /var/lib/extensions
    sudo mv -f $GECKIUM_PATH /var/lib/extensions/
    sudo systemd-sysext merge
    if [[ -z "$(systemctl status systemd-sysext | grep "; enabled;")" ]]; then
        sudo systemctl enable systemd-sysext
    fi

    cp -r "/tmp/geckium/Profile Folder/"* $PROFILE_PATH

    {{ set-config }} geckium-profile-path "$PROFILE_PATH"
    {{ set-config }} geckium-installed "1"
    {{ set-config }} geckium-version {{ geckium-latest }}

    echo "Geckium installed!"
    echo "Run 'Clear startup cache...' in the 'about:support' tab, and restart Firefox to see changes."


remove-geckium:
    #!/bin/bash

    set -e

    if [[ $({{ get-config }} geckium-installed 0) == "0" ]]; then
        echo "Geckium not installed."
        exit
    fi
    
    PROFILE_PATH=$({{ get-config }} geckium-profile-path)
    rm -rf "$PROFILE_PATH/chrome"
    rm -rf "$PROFILE_PATH/chrThemes"

    {{ set-config }} geckium-installed 0
    {{ set-config }} geckium-profile-path ""
    {{ set-config }} geckium-version ""

    sudo rm -rf /var/lib/extensions/geckium-k7
    echo "Geckium uninstalled."

    7just-debug _open-firefox-support
    echo "Run 'Clear startup cache...' in the tab, and restart Firefox to see changes."
    sudo systemd-sysext merge
    
    
update-geckium:
    #!/bin/bash

    set -e
    
    MAJOR_FEDORA_VERSION=$(7just-debug _get-fedora-version)

    if [[ $({{ get-config }} geckium-installed 0) == "0" ]]; then
        echo "Geckium not installed."
        exit
    fi

    sudo sed -i "s/VERSION_ID=.*/VERSION_ID=$MAJOR_FEDORA_VERSION/" -f "/var/lib/extensions/geckium-k7/usr/lib/extension-release.d/extension-release.geckium-k7"

    if [[ $({{ get-config }} geckium-version) == "{{ geckium-latest }}" ]]; then
        echo "Latest geckium already installed."
        exit
    fi

    PROFILE_PATH=$({{ get-config }} geckium-profile-path)
    rm -rf "$PROFILE_PATH/chrome"
    rm -rf "$PROFILE/chrThemes"


_open-firefox-support:
    #!/bin/bash
    
    echo "Firefox will open 'about:support' shortly."
    sleep 3
    &>/dev/null firefox about:support & 
    
_get-fedora-version:
    @cat /etc/os-release | grep VERSION_ID | sed "s/VERSION_ID=//"