{
  pkgs,
  inputs,
  ...
}:

let
  unstablePkgs = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system};
in
{
  # System-scoped tools and libraries that belong on the host rather than
  # in a single user's profile (linking, containers, graphics stacks).
  environment.systemPackages = with pkgs; [
    git
    wget
    killall
    nixfmt
    vim

    docker
    docker-compose
    docker-buildx

    unstablePkgs.mesa
    vulkan-tools
    vulkan-loader
    vulkan-headers
    vulkan-validation-layers
    libGL
    libGL.dev
    glfw
    libxi
    libx11
    libxext
    libxrandr
    libxcursor
    libxinerama
    libxcb
    libxkbcommon
    # FFmpeg libraries and headers/pkg-config files for libavformat,
    # libavcodec, and libavutil.
    ffmpeg-full.lib
    ffmpeg-full.dev

    man-db
    man-pages
    man-pages-posix
  ];

  programs.nix-ld.enable = true;
}
