#!/usr/bin/env bash

echo "+---------------------------------------------------------------------------------+"
echo "|                            Zorin OS Pro Installer                               |"
echo "|                              By The GingerGeek256                               |"
echo "|                                                                                 |"
echo "|                      ███████╗ ██████╗ ██████╗ ██╗███╗   ██╗                     |"
echo "|                      ╚══███╔╝██╔═══██╗██╔══██╗██║████╗  ██║                     |"
echo "|                        ███╔╝ ██║   ██║██████╔╝██║██╔██╗ ██║                     |"
echo "|                       ███╔╝  ██║   ██║██╔══██╗██║██║╚██╗██║                     |"
echo "|                      ███████╗╚██████╔╝██║  ██║██║██║ ╚████║                     |"
echo "|                      ╚══════╝ ╚═════╝ ╚═╝  ╚═╝╚═╝╚═╝  ╚═══╝                     |"
echo "|                                                                                 |"
echo "|  ██████╗ ██████╗  ██████╗       ██╗███╗   ██╗ █████╗ ████████╗ ██████╗ ██████╗  |"
echo "|  ██╔══██╗██╔══██╗██╔═══██╗      ██║████╗  ██║██╔══██╗╚══██╔══╝██╔═══██╗██╔══██╗ |"
echo "|  ██████╔╝██████╔╝██║   ██║█████╗██║██╔██╗ ██║███████║   ██║   ██║   ██║██████╔╝ |"
echo "|  ██╔═══╝ ██╔══██╗██║   ██║╚════╝██║██║╚██╗██║██╔══██║   ██║   ██║   ██║██╔══██╗ |"
echo "|  ██║     ██║  ██║╚██████╔╝      ██║██║ ╚████║██║  ██║   ██║   ╚██████╔╝██║  ██║ |"
echo "|  ╚═╝     ╚═╝  ╚═╝ ╚═════╝       ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝ |"
echo "|                                                                                 |"
echo "|                                                                                 |"
echo "|                                   -*-*-*-*-                                     |"
echo "|                             -*-*- Zorin Pro -*-*-                               |"
echo "|                      -*-*-*- GingerGeek Edition -*-*-*-                         |" 
echo "|                           -*-*-*-*-*-  -*-*-*-*-*-                              |"
echo "|                                                                                 |"
echo "|                                                                                 |"
echo "+---------------------------------------------------------------------------------+"
echo ""
echo ""
echo "ZORIN PROINATOR Script v1.0.1 For Zorin Pro 18 With Full Theme And Software Package Download By Gingergeek256" 
echo "Forked From NamelessNanashi/NanashiTheNameless - Original Code By PEAKYCOMMAND"
echo ""
echo "(Please note this version ONLY tested on Zorin 18)"
echo "(Enter password and wait to ok [Y] installation when prompted. Software will take a few minutes)"
echo ""

echo ""
sleep 8

function fail() {
        echo ""
        echo "You are not running this script correctly! Example use: ./zorin.sh -8 -M"
        echo ""
        exit 1
}

# Parse command line arguments for flag
while getopts "678M" opt; do
  case $opt in
    6) version="16" ;;
    7) version="17" ;;
    8) version="18" ;;
    M) more="true"  ;;
  esac
done

# If no flags given, prompt interactively
if [ -z ${version+x} ]; then
    echo "Select Zorin OS version:"
    echo "  6) Zorin OS 16"
    echo "  7) Zorin OS 17"
    echo "  8) Zorin OS 18"
    read -rp "Enter version (6/7/8): " ver_input
    case "$ver_input" in
        6) version="16" ;;
        7) version="17" ;;
        8) version="18" ;;
        *) fail ;;
    esac

    echo ""
    echo "Select install mode:"
    echo "  T) Theme install only"
    echo "  M) Full install (themes + software)"
    read -rp "Enter mode (T/M): " mode_input
    case "${mode_input^^}" in
        M) more="true"  ;;
        T) more="false" ;;
        *) fail ;;
    esac
fi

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
sudo apt-get update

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
echo 'To Finish The Process Please Reboot Your PC.... Enjoy'
echo ""
