{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  bison,
  flex,
  python3,
  glslang,
  wayland-scanner,
  elfutils,
  expat,
  libdrm,
  udev,
  wayland,
  wayland-protocols,
  libx11,
  libxcb,
  libxcb-keysyms,
  libxshmfence,
  xorgproto,
  zlib,
  zstd,
}:

stdenv.mkDerivation {
  pname = "mesa-directmesh-radv";
  version = "26.2.1-directmesh-1.4";

  src = fetchFromGitHub {
    owner = "lonewolf0622";
    repo = "Mesh-Shaders-for-Rdna-1-";
    rev = "cac0bcc597c719183d158dd024e687b7fc8416c8";
    hash = "sha256-jfwyb4/4uijwjYOMTZlnOtX3VyKK1XSEMhUTdhTcmTY=";
  };

  strictDeps = true;
  enableParallelBuilding = true;
  separateDebugInfo = true;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    bison
    flex
    (python3.withPackages (p: [ p.mako p.packaging p.pyyaml ]))
    (lib.getBin glslang)
    wayland-scanner
  ];

  buildInputs = [
    elfutils
    expat
    libdrm
    udev
    wayland
    wayland-protocols
    libx11
    libxcb
    libxcb-keysyms
    libxshmfence
    xorgproto
    zlib
    zstd
  ];

  mesonBuildType = "release";
  mesonFlags = [
    "-Dauto_features=disabled"
    "-Dvulkan-drivers=amd"
    "-Dgallium-drivers="
    "-Dplatforms=x11,wayland"
    "-Dllvm=disabled"
    "-Dvideo-codecs="
    "-Dglx=disabled"
    "-Degl=disabled"
    "-Dgbm=disabled"
    "-Dopengl=false"
    "-Dgles1=disabled"
    "-Dgles2=disabled"
    "-Dvulkan-layers="
    "-Dtools="
    "-Dbuild-tests=false"
  ];

  meta = {
    description = "Experimental RDNA1 mesh/task shaders, isolated RADV driver";
    homepage = "https://github.com/lonewolf0622/Mesh-Shaders-for-Rdna-1-";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
  };
}
