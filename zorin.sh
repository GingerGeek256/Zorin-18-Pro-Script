#!/usr/bin/env bash

echo "███████╗ ██████╗ ██████╗ ██╗███╗   ██╗     ██████╗ ███████╗    ██████╗ ██████╗  ██████╗ "
echo "╚══███╔╝██╔═══██╗██╔══██╗██║████╗  ██║    ██╔═══██╗██╔════╝    ██╔══██╗██╔══██╗██╔═══██╗"
echo "  ███╔╝ ██║   ██║██████╔╝██║██╔██╗ ██║    ██║   ██║███████╗    ██████╔╝██████╔╝██║   ██║"
echo " ███╔╝  ██║   ██║██╔══██╗██║██║╚██╗██║    ██║   ██║╚════██║    ██╔═══╝ ██╔══██╗██║   ██║"
echo "███████╗╚██████╔╝██║  ██║██║██║ ╚████║    ╚██████╔╝███████║    ██║     ██║  ██║╚██████╔╝"
echo "╚══════╝ ╚═════╝ ╚═╝  ╚═╝╚═╝╚═╝  ╚═══╝     ╚═════╝ ╚══════╝    ╚═╝     ╚═╝  ╚═╝ ╚═════╝ "
echo "|ZORIN-OS-PRO| |Script v6.0.0| |18 Added by Gingergeek256| |Overhauled By NamelessNanasi/gingergeek256| |original by PEAKYCOMMAND|"
echo ""
echo "(Please note this version ONLY works on Zorin 17 and 16 and 18)"
echo ""
echo "(to use this script on Zorin 16 add the -6 flag or -7 for zorin 17 or -8 for zorin 18)"
echo "(add -M for more content)"
echo ""
echo "THIS CODE AND ACCOMPANYING DOCUMENTATION WERE OVERHAULED SIGNIFICANTLY BY NamelessNanashi AND UPDATED TO 18 BY gingergeek256, "
echo "IF YOU GOT THIS CODE ELSEWHERE KNOW THAT THE CODE SHOULD NOT BE FULLY TRUSTED DUE TO THE IMPROPER ETIQUETTE AND ACTIONS OF THE ORIGINAL DEV!"
echo ""
sleep 8

function fail() {
        echo ""
        echo "You are not running this script correctly, read the GitHub https://github.com/gingergeek256/Zorin-OS-Pro/ for more info"
        echo ""
        exit 1
}

# Parse command line arguments for flag
while getopts "678M" opt; do
  case $opt in
    6)
        version="16"
    ;;
    7)
        version="17"
    ;;
    8)
        version="18"
    ;;
    M)
        more="true"
    ;;
    esac
done
if [ -z ${version+x} ] ; then fail; fi

echo ""
echo "Preparing to install dependencies..."
echo ""

# Prompt user
echo "Please Enter your sudo password!"

# Sudo -v so it always propts here
sudo -v

# Install ca-certificates and aptitude
sudo apt-get install ca-certificates aptitude

sleep 2

echo ""
echo "Updating the defaut sources.list for Zorin's custom resources..."
echo ""

if [ "$version" = "16" ]; then   
    # Copy zorin16.list mod
    sudo \cp -f ./zorin16.list /etc/apt/sources.list.d/zorin.list
elif [ "$version" = "17" ]; then
    # Copy zorin17.list mod
    sudo \cp -f ./zorin17.list /etc/apt/sources.list.d/zorin.list
elif [ "$version" = "18" ]; then
    # Copy zorin18.list mod
    sudo \cp -f ./zorin18.list /etc/apt/sources.list.d/zorin.list
else
    fail
fi

sleep 2

echo ""
echo "Adding Zorin's Package Keys..."
echo ""

sudo \cp -f ./zorin_apt-cdrom.gpg /etc/apt/trusted.gpg.d/
sudo \cp -f ./zorin-os-premium.gpg /etc/apt/trusted.gpg.d/
sudo \cp -f ./zorin-os.gpg /etc/apt/trusted.gpg.d/


sleep 2

echo ""
echo "adding premium flags..."
echo ""

# introduces premium user agent
sudo \cp -f ./99zorin-os-premium-user-agent /etc/apt/apt.conf.d/

sleep 2

echo ""
echo "Adding premium content..."
echo ""

# update packages
sudo aptitude update ; sudo apt-get update

if [ "$version" = "16" ]; then
    # install 16 pro content
    if [ "$more" = "true" ]; then
        sudo aptitude install zorin-additional-drivers-checker zorin-appearance zorin-appearance-layouts-shell-core zorin-appearance-layouts-shell-premium zorin-appearance-layouts-support zorin-auto-theme zorin-connect zorin-desktop-session zorin-desktop-themes zorin-exec-guard zorin-exec-guard-app-db zorin-gnome-tour-autostart zorin-icon-themes zorin-os-artwork zorin-os-default-settings zorin-os-docs zorin-os-file-templates zorin-os-keyring zorin-os-minimal zorin-os-overlay zorin-os-printer-test-page zorin-os-pro zorin-os-pro-creative-suite zorin-os-pro-productivity-apps zorin-os-pro-wallpapers zorin-os-pro-wallpapers-16 zorin-os-restricted-addons zorin-os-standard zorin-os-tour-video zorin-os-upgrader zorin-os-wallpapers zorin-os-wallpapers-16 zorin-os-www-browser zorin-sound-theme zorin-windows-app-support-installation-shortcut 
    else
        sudo aptitude install zorin-appearance zorin-appearance-layouts-shell-core zorin-appearance-layouts-shell-premium zorin-appearance-layouts-support zorin-auto-theme zorin-icon-themes zorin-os-artwork zorin-os-keyring zorin-os-pro zorin-os-pro-wallpapers zorin-os-pro-wallpapers-16 zorin-os-wallpapers zorin-os-wallpapers-16
    fi
elif [ "$version" = "17" ]; then
    # install 17 pro content
    if [ "$more" = "true" ]; then
        sudo aptitude install zorin-additional-drivers-checker zorin-appearance zorin-appearance-layouts-shell-core zorin-appearance-layouts-shell-premium zorin-appearance-layouts-support zorin-auto-theme zorin-connect zorin-desktop-session zorin-desktop-themes zorin-exec-guard zorin-exec-guard-app-db zorin-gnome-tour-autostart zorin-icon-themes zorin-os-artwork zorin-os-default-settings zorin-os-docs zorin-os-file-templates zorin-os-keyring zorin-os-minimal zorin-os-overlay zorin-os-printer-test-page zorin-os-pro zorin-os-pro-creative-suite zorin-os-pro-productivity-apps zorin-os-pro-wallpapers zorin-os-pro-wallpapers-16 zorin-os-pro-wallpapers-17 zorin-os-restricted-addons zorin-os-standard zorin-os-tour-video zorin-os-upgrader zorin-os-wallpapers zorin-os-wallpapers-16 zorin-os-wallpapers-17 zorin-os-www-browser zorin-sound-theme zorin-windows-app-support-installation-shortcut
    else
        sudo aptitude install zorin-appearance zorin-appearance-layouts-shell-core zorin-appearance-layouts-shell-premium zorin-appearance-layouts-support zorin-auto-theme zorin-icon-themes zorin-os-artwork zorin-os-keyring zorin-os-pro zorin-os-pro-wallpapers zorin-os-pro-wallpapers-17 zorin-os-wallpapers zorin-os-wallpapers-17
    fi
elif [ "$version" = "18" ]; then
    # install 18 pro content
    if [ "$more" = "true" ]; then
        sudo aptitude install zorin-additional-drivers-checker zorin-appearance zorin-appearance-layouts-shell-core zorin-appearance-layouts-shell-premium zorin-appearance-layouts-support zorin-auto-theme zorin-connect zorin-desktop-session zorin-desktop-themes zorin-exec-guard zorin-exec-guard-app-db zorin-gnome-tour-autostart zorin-icon-themes zorin-os-artwork zorin-os-default-settings zorin-os-docs zorin-os-file-templates zorin-os-keyring zorin-os-minimal zorin-os-overlay zorin-os-printer-test-page zorin-os-pro zorin-os-pro-creative-suite zorin-os-pro-productivity-apps zorin-os-pro-wallpapers zorin-os-pro-wallpapers-16 zorin-os-pro-wallpapers-18 zorin-os-restricted-addons zorin-os-standard zorin-os-tour-video zorin-os-upgrader zorin-os-wallpapers zorin-os-wallpapers-16 zorin-os-wallpapers-18 zorin-os-www-browser zorin-sound-theme zorin-windows-app-support-installation-shortcut
    else
        sudo aptitude install zorin-appearance zorin-appearance-layouts-shell-core zorin-appearance-layouts-shell-premium zorin-appearance-layouts-support zorin-auto-theme zorin-icon-themes zorin-os-artwork zorin-os-keyring zorin-os-pro zorin-os-pro-wallpapers zorin-os-pro-wallpapers-18 zorin-os-wallpapers zorin-os-wallpapers-18
    fi
else
    fail
fi

if [ "$more" = "true" ]; then
    echo ""
    echo "Installing Pro applications from Flathub..."
    echo ""
    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    FLATPAK_PACKAGES=(
        com.logseq.Logseq
        com.github.xournalpp.xournalpp
        net.scribus.Scribus
        org.gnome.gitlab.somas.Apostrophe
        org.gimp.GIMP
        org.kde.krita
        org.inkscape.Inkscape
        org.darktable.Darktable
        com.github.johnfactotum.Foliate
        org.freecadweb.FreeCAD
        org.librecad.librecad
        org.kde.kdenlive
        org.blender.Blender
        org.ardour.Ardour
        com.obsproject.Studio
    )
    for package in "${FLATPAK_PACKAGES[@]}"; do
        echo ""
        echo "Checking: $package"
        if flatpak info "$package" &>/dev/null; then
            echo "$package is already installed."
            continue
        fi
        echo "Installing: $package"
        if flatpak install -y flathub "$package"; then
            if flatpak info "$package" &>/dev/null; then
                echo "$package installed successfully."
            else
                echo "ERROR: $package installation could not be verified."
            fi
        else
            echo "ERROR: Installation failed for $package."
        fi
    done
    echo "Installing VirtualBox..."
    sudo apt-get install -y virtualbox
fi

echo ""
echo ""
echo "All done!"
echo ""
echo 'Please Reboot your Zorin Instance... you can do so with "sudo reboot"'
echo ""
echo ""
