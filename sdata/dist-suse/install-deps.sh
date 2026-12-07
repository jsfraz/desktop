# This script is meant to be sourced.
# It's not for directly running.

# -------------------------
# CONFIG
# -------------------------
# quickshell and matugen are not in Tumbleweed OSS. AvengeMedia is the
# upstream quickshell project; its package is the version pinned by dist-arch.
obs_repo_alias="ii-quickshell"
obs_repo_url="https://download.opensuse.org/repositories/home:AvengeMedia:danklinux/openSUSE_Tumbleweed/"

# -------------------------
# FUNCTIONS
# -------------------------
install_suse_fonts(){
  v install-Rubik
  v install-font-file "MaterialSymbolsRounded.ttf" "https://raw.githubusercontent.com/google/material-design-icons/master/variablefont/MaterialSymbolsRounded%5BFILL%2CGRAD%2Copsz%2Cwght%5D.ttf"
  v install-font-file "MaterialSymbolsOutlined.ttf" "https://raw.githubusercontent.com/google/material-design-icons/master/variablefont/MaterialSymbolsOutlined%5BFILL%2CGRAD%2Copsz%2Cwght%5D.ttf"
  v install-font-file "ReadexPro.ttf" "https://raw.githubusercontent.com/google/fonts/main/ofl/readexpro/ReadexPro%5BHEXP%2Cwght%5D.ttf"
  v install-font-file "SpaceGrotesk.ttf" "https://raw.githubusercontent.com/google/fonts/main/ofl/spacegrotesk/SpaceGrotesk%5Bwght%5D.ttf"
  v install-font-file "JetBrainsMonoNerdFont-Regular.ttf" "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/patched-fonts/JetBrainsMono/Ligatures/JetBrainsMonoNerdFont-Regular.ttf"
  v install-font-file "JetBrainsMonoNerdFont-Bold.ttf" "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/patched-fonts/JetBrainsMono/Ligatures/JetBrainsMonoNerdFont-Bold.ttf"
  v install-font-file "JetBrainsMonoNerdFont-Italic.ttf" "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/patched-fonts/JetBrainsMono/Ligatures/JetBrainsMonoNerdFont-Italic.ttf"
  v install-font-file "JetBrainsMonoNerdFont-BoldItalic.ttf" "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/patched-fonts/JetBrainsMono/Ligatures/JetBrainsMonoNerdFont-BoldItalic.ttf"
  v fc-cache -fv
}

# -------------------------
# MAIN
# -------------------------
if ! command -v zypper >/dev/null 2>&1; then
  printf "${STY_RED}[$0]: zypper not found, it seems that the system is not openSUSE or SUSE-based. Aborting...${STY_RST}\n"
  exit 1
fi

if ! zypper -q lr "$obs_repo_alias" >/dev/null 2>&1; then
  v sudo zypper addrepo --refresh "$obs_repo_url" "$obs_repo_alias"
  v sudo zypper --gpg-auto-import-keys refresh "$obs_repo_alias"
fi

case $SKIP_SYSUPDATE in
  true) true ;;
  *) v sudo zypper -n dup --no-allow-vendor-change ;;
esac

packages=(
  # Audio
  cava
  pavucontrol-qt
  wireplumber
  pipewire-pulseaudio
  libdbusmenu-gtk3-4
  playerctl
  # Backlight
  geoclue2
  brightnessctl
  ddcutil
  # Basic
  bc
  coreutils
  cliphist
  cmake
  curl
  wget
  git
  ripgrep
  jq
  xdg-user-dirs
  rsync
  # Fonts & themes
  breeze6
  eza
  fish
  fontconfig
  kitty
  matugen
  quickshell
  starship
  twemoji-color-font
  # Hyprland
  hyprland
  hyprland-guiutils
  hyprsunset
  wl-clipboard
  # KDE
  bluedevil6
  gnome-keyring
  NetworkManager
  plasma6-nm
  polkit-kde-agent-6
  dolphin
  systemsettings6
  # MicroTeX build
  make
  gcc
  gcc-c++
  tinyxml2-devel
  gtkmm3-devel
  gtksourceviewmm-devel
  cairomm-devel
  fontconfig-devel
  # Portal
  xdg-desktop-portal
  xdg-desktop-portal-kde6
  xdg-desktop-portal-gtk
  xdg-desktop-portal-hyprland
  # Python
  clang
  python313-uv
  gtk4-devel
  libadwaita-devel
  libsoup-devel
  libportal-gtk4-1
  gobject-introspection-devel
  glib2-devel
  cairo-devel
  dbus-1-devel
  libffi-devel
  pkgconf
  # Quickshell extras
  libQt6Core5Compat6
  qt6-imageformats
  qt6-multimedia
  qt6-positioning
  libQt6QuickTimeline6
  qt6-sensors
  qt6-tools
  qt6-translations
  qt6-virtualkeyboard
  qt6-wayland
  kf6-kirigami
  kf6-syntax-highlighting
  kdialog
  # Screencapture
  hyprshot
  slurp
  swappy
  tesseract-ocr
  tesseract-ocr-traineddata-eng
  wf-recorder
  # Toolkit
  upower
  wtype
  ydotool
  # Widgets
  fuzzel
  glib2-tools
  ImageMagick
  hypridle
  hyprlock
  hyprpicker
  translate-shell
  qalculate
  wlogout
  # Extra
  mpvpaper
  plasma6-systemmonitor
  unzip
)

v sudo zypper -n install "${packages[@]}"

showfun install_suse_fonts
v install_suse_fonts

showfun install-MicroTeX
v install-MicroTeX

## Optional dependencies
if ! rpm -q plasma6-browser-integration >/dev/null 2>&1; then
  if $ask; then
    echo -e "${STY_YELLOW}[$0]: NOTE: \"plasma6-browser-integration\" is needed if you want playtime of media in Firefox to be shown on the music controls widget.${STY_RST}"
    echo -e "${STY_YELLOW}It may pull a large part of Plasma if you don't have KDE installed.${STY_RST}"
    echo -e "${STY_YELLOW}Install it? [y/N]${STY_RST}"
    read -p "====> " p
  else
    p=y
  fi
  case $p in
    y) x sudo zypper -n install plasma6-browser-integration ;;
    *) echo "Ok, won't install" ;;
  esac
fi
