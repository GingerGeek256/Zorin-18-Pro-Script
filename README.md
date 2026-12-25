
<td align="center"><a href="https://github.com/GingerGeek256/Zorin-OS-Pro-18-free/raw/main/pro-inator.png"><img src="https://github.com/GingerGeek256/Zorin-OS-Pro-18-free/raw/main/pro-inator.png" width="280" height="160"></a></td>
<td align="center">

# The Zorin Pro-Inator

The Zorin Pro-Inator is a community installer designed to transform the free Zorin Core into premium paid Zorin Pro `like` OS. It automates the installation and configuration of Zorin's premium software packages, desktop themes, layouts, icons, wallpapers and bundled applications for your convenience. These packages can be obtained for free by downloading and installing manually or by paying the Zorin OS Pro fee. The Zorin Pro-Inator may just be the better choice.

It provides two installation options:

- **Theme Install:** Installs the available Zorin Pro appearance components.
- **Full Install:** Installs the appearance components, premium packages and bundled applications.

The result is a Zorin OS installation equipped with the additional software and customization components associated with premium tier Zorin OS Pro 18.

Tested 100% Working On Zorin OS 18

If you like Zorin and feel it's right to do so, please consider buying a copy https://zorin.com/

**THIS IS NOT OFFICIAL. THIS IS A COMMUNITY SCRIPT. THIS IS NOT IN ANY WAY ASSOCIATED WITH THE ZORIN PROJECT.**


### What You Get:

Themes:

1. macOS-like
2. Windows 11-like
3. Windows Classic-like
4. ChromeOS-like
5. Compact panel
6. Ubuntu-like
7. elementary OS-like
8. Cinnamon-like

Wallpaper: 
1. zorin os pro wallpapers
2. zorin os pro 16 wallpapers
3. zorin os pro 18 wallpapers

This themes list is not exact. It is now 2:30am on christmas eve with jamaican rum...<br> So Happy Christmas if it's your thing.<br>
If not, then happy whatever :)<br><br>
Software:

- Logseq
- Xournal++
- Scribus
- Apostrophe Graphics and photography
- GIMP
- Krita
- Inkscape
- Darktable
- Foliate CAD
- FreeCAD
- LibreCAD Audio and video
- Kdenlive
- Blender
- Ardour
- OBS Studio System tools
- VirtualBox



<br>

## Installation

1. Click the green **[<> Code]** button on this GitHub page and select **Download ZIP**
2. Extract the ZIP file and open the extracted folder
3. Right-click inside the folder and select **Open Terminal Here**
4. Run the command for your Zorin OS version below e.g `./zorin.sh -8 -M`, then enter your password when prompted and wait for the script to complete.
5. Restart your computer with Zorin OS Pro appearance and all installed packages.

<br>


### Theme install

```bash
# zorin 16
./zorin.sh -6
```

```bash
# zorin 17
./zorin.sh -7
```

```bash
# zorin 18
./zorin.sh -8
```

### Full Install

```bash
# zorin 16
./zorin.sh -6 -M
```

```bash
# zorin 17
./zorin.sh -7 -M
```

```bash
# zorin 18
./zorin.sh -8 -M
```
<br>

## Why This Repository Exists

I was planning to buy Zorin OS Pro.<br>
During installation, my existing windows and macOs BOOTx64.EFI was overridden by Zorin's bootloader.<br> This was an EFI partition on an entirely separate NVMe drive. Not Zorin's EFI partition. Not Zorin's drive. But another drive, entirely hijacking an existing chain loader!.<br>
I could just about forgive that ***but*** Zorin ***also*** installed a ***second*** bootloader on its ***own*** EFI partition ***which*** removed all other UEFI boot entries from the BIOS accept for Zorin!<br>

So I restored my windows and macOS bootloader(s) and reset my BIOS, checked both booted fine and then booted back into Zorin via my chain-loader pointing at Zorin's EFI grubx64.<br> Another reboot later and the boot priority was changed ***again***!. My chain-loader had no BIOS entry ***yet again***!<br>

I was annoyed so I went on a rampage mission hungry for sweet revenge!<br>
This repository is the result Zorin OS 18 Pro free and a rant.<br>
Make of that what you will.
<br><br>
The trick - for anyone installing a multi boot system - is to DISABLE the Zorin boot option in the BIOS completely and let your 
chain-loader handle the rest. Make sure you pul all other drives out of the machine to install<br>
<br>

# Credits

- Thanks To [The Zorin Team](https://zorin.com/about/) For a Pretty UI
- Thanks To [Gingergeek256](https://github.com/gingergeek256) (Me) For Being a Tight Wad And Making This Work Properly.
- Thanks To [NamelessNanasi/NanashiTheNameless](https://github.com/kauancvlcnt/Zorin-OS-Pro-Nanabo) For Adding Zorin OS 17 Support
- Thanks To [PEAKYCOMMAND](https://github.com/kauancvlcnt/Zorin-OS-Pro/blob/main/README.md) For The Original Code
- Thanks To All Other Github Contributors