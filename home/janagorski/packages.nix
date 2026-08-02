{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # CLI / shell
    tree
    gh
    fd
    fzf
    ripgrep
    coreutils
    zoxide
    tldr
    btop
    lazygit
    tmux
    neovim
    zsh
    zplug
    cacert
    zip
    unzip
    xclip
    expect
    pamixer
    brightnessctl
    bluetui
    speedread
    stylua
    lua-language-server
    statix

    # Terminals / WM helpers
    ghostty
    kitty
    alacritty
    rofi
    dunst
    picom
    pywal
    feh
    cava
    fontconfig

    # Editors / browsers / mail
    code-cursor
    thunderbird
    zathura
    libreoffice

    # Media / graphics
    vlc
    mpv
    ytfzf
    gimp
    ffmpeg-full
    imagemagick
    upscayl
    yt-dlp
    pandoc
    gomuks
    anydesk
    renderdoc
    nvtopPackages.intel
    intel-gpu-tools
    steam-tui
    perf

    # Languages / toolchains
    gcc15
    gdb
    lld
    binutils
    clang
    clang-tools
    llvmPackages_20.libllvm
    libcxx
    libgcc
    glibc
    gnumake
    cmake
    ninja
    cmake-format
    cppcheck
    bear
    onetbb
    openocd
    gcc-arm-embedded
    pkgsCross.riscv64.buildPackages.gcc
    pkgsCross.riscv64.buildPackages.binutils
    qemu

    haskell-language-server
    cabal-install
    openssl

    python3Packages.nbdime
    ruff
    mypy
    pyright
    uv
    conda
    rustup
    nodejs_latest

    # Misc apps
    android-studio
    ghidra
  ];
}
