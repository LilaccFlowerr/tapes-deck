{
  pkgs,
  lib,
  ...
}:
let
  runtimeLibs = with pkgs; [
    fontconfig
    freetype
    libxkbcommon
    wayland
    libGL
    vulkan-loader
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libXrandr
  ];
in
{
  languages.rust = {
    enable = true;
  };

  packages =
    with pkgs;
    [
      pkg-config
      git
      util-linux
    ]
    ++ runtimeLibs;

  env = {
    LD_LIBRARY_PATH = lib.makeLibraryPath runtimeLibs;
    RUSTC_WRAPPER = "";
  };

}
