{
  pkgs,
  inputs,
  ...
}:

let
  unstablePkgs = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  # User-facing packages. Program-specific tools (e.g. stylua) live in that
  # program's module under modules/home/.
  home.packages = with pkgs; [
    # CLI / shell
    tree
    gh
    kubectl
    minikube
    kind
    fd
    fzf
    ripgrep
    jq
    yq-go
    coreutils
    zoxide
    tldr
    btop
    lazygit
    zsh
    zplug
    cacert
    zip
    unzip
    xclip
    expect
    pamixer
    playerctl
    brightnessctl
    bluetui
    speedread
    statix

    # Terminals / WM helpers
    kitty
    alacritty
    rofi
    dunst
    picom
    pywal16
    feh
    cava
    fontconfig

    # Editors / browsers / mail
    code-cursor
    unstablePkgs.codex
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
    flameshot

    # Languages / toolchains
    gcc15
    gdb
    gnumake
    cmake
    ninja
    cmake-format
    cppcheck
    bear
    onetbb
    openocd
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
    ghidra
  ];
}
