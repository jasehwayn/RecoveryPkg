#!/data/data/com.termux/files/usr/bin/sh

# 1. Initialization & Wake Lock
echo "[*] Initializing environment and preventing sleep..."
termux-wake-lock

# 2. Configure Repositories
echo "[*] Setting up official and custom repositories..."

# Install official helper repos
pkg install root-repo x11-repo game-repo science-repo tur-repo -y

# Apply your specific GNLUG and Community mirrors
echo "deb https://gnlug.org/pub/termux/termux-main stable main" > $PREFIX/etc/apt/sources.list
echo "deb https://gnlug.org/pub/termux/termux-root root stable" > $PREFIX/etc/apt/sources.list.d/root.list
echo "deb https://gnlug.org/pub/termux/termux-x11 x11 main" > $PREFIX/etc/apt/sources.list.d/x11.list
echo "deb https://rendiix.github.io termux main" > $PREFIX/etc/apt/sources.list.d/rendiix.list
echo "deb https://tur.kcubeterm.com tur-packages terminal" > $PREFIX/etc/apt/sources.list.d/tur.list

# Import GPG Keys for third-party repos
curl -L https://tur.kcubeterm.com/gpg.key | apt-key add -

# 3. Full System Update
echo "[*] Syncing databases and upgrading existing packages..."
pkg update -y && pkg upgrade -y -o Dpkg::Options::="--force-confold"

# 4. Mass Package Installation
echo "[*] Installing your custom package list..."

PACKAGES=(
  # Build Tools & Languages
  autoconf automake binutils bison build-essential clang cmake flex 
  gcc make ninja golang php python python-psutil ruby perl
  
  # Network & Security Tools
  nmap tcpdump wireshark-qt dirb feroxbuster crunch radare2 
  whois net-tools inetutils openvpn lsof curl wget axel
  
  # System Utilities
  coreutils diffutils findutils gawk grep sed tar zip unzip 
  gzip bzip2 xz-utils psmisc procps util-linux which sudo 
  proot proot-distro platform-tools termux-tools termux-am
  
  # Libraries & Dependencies
  openssl readline ncurses libpcap libcurl libevent libandroid-support 
  libc++ libgmp libgnutls libiconv zlib ffmpeg ghostscript
  
  # Editors & Miscellaneous
  nano bash dash ed dialog dos2unix patch gpgv gnupg
)

pkg install "${PACKAGES[@]}" -y

# 5. Cleanup
echo "[+] Setup complete! Cleaning up cache..."
pkg clean
termux-wake-unlock

echo "----------------------------------------------------"
echo " Your Termux environment has been fully restored."
echo "----------------------------------------------------"
