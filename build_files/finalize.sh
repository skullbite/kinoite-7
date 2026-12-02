#!/bin/bash

rsync -rvK /ctx/sys/ /

fc-cache -f -r -v

if [[ $GAMER == "1" ]]; then
    /ctx/gamer.sh
else
    systemctl disable plasmalogin.service
    systemctl enable sddm.service
fi

rm /etc/profile.d/user-motd
rm /usr/libexec/ublue-motd

echo "kinoite7" >> /etc/hostname

cat > /usr/share/kin7/image-info.json <<EOF
{
  "image-name": "kinoite-7",
  "image-vendor": "skullbite",
  "image-ref": "kinoite-7",
  "image-tag": "dev",
  "image-branch": "dev",
  "base-image-name": "kinoite",
  "fedora-version": "$(rpm -E %fedora)",
  "version": "$(rpm -E %fedora)",
  "version-pretty": "$(rpm -E %fedora)"
}
EOF

# bazzite-deck will totally break with this changed
# if [[ $GAMER == "0" ]]; then
#    cp -f /usr/share/kin7/image-info.json /usr/share/ublue-os/image-info.json
# fi


mv /usr/bin/plasma-systemmonitor /usr/bin/plasma-systemmonitor.real
ln -s /usr/bin/plasma-systemmonitor-wrapper /usr/bin/plasma-systemmonitor

# fixes opening task manager via right clicking panel
ln -s /usr/bin/plasma-systemmonitor-wrapper /usr/bin/ksysgaurd

sed -i "s/Exec=plasma-systemmonitor/Exec=plasma-systemmonitor.real/g" /usr/share/applications/org.kde.plasma-systemmonitor.desktop

mv /usr/bin/dolphin /usr/bin/dolphin.real
ln -s /usr/bin/dolphin-wrapper /usr/bin/dolphin
sed -i "s/Exec=dolphin/Exec=dolphin.real/g" /usr/share/applications/org.kde.dolphin.desktop

TAG="Desktop"
if [[ $GAMER == "1" ]]; then
    TAG="Gamer"
fi
sed -i "s/Variant=.*/Variant=${TAG} Edition/g" /etc/xdg/aerothemeplasma/kcm-about-distrorc


# install -d /usr/share/bash-completion/completions /usr/share/zsh/site-functions /usr/share/fish/vendor_completions.d/
# 7just --completions bash | sed -E 's/([\(_" ])just/\17just/g' > /usr/share/bash-completion/completions/7just
# 7just --completions zsh | sed -E 's/([\(_" ])just/\17just/g' > /usr/share/zsh/site-functions/_7just
# 7just --completions fish | sed -E 's/([\(_" ])just/\17just/g' > /usr/share/fish/vendor_completions.d/7just.fish

systemctl enable podman.socket
systemctl enable kin7-init.service
systemctl enable kin7-init-wrappers.service
