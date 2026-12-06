{
  rustPlatform,
  fetchFromGitHub,
  lib,
  stdenv,
  rust-jemalloc-sys,
  aws-lc,
  pkg-config,
}:
rustPlatform.buildRustPackage {
  pname = "blink.cmp";
  version = "1.10.2-unstable-2026-12-04";

  src = fetchFromGitHub {
    owner = "Saghen";
    repo = "blink.cmp";
    rev = "548789e0c5c799405d78fca3c89b2f855c1e5d10";
    hash = "sha256-mGnoJxOKP6rCoOEox2/P07sVU/0/Rm+F4edz71wv1gk=";
  };
  buildInputs = [
    aws-lc
  ]
  ++ lib.optional stdenv.hostPlatform.isAarch64 rust-jemalloc-sys;

  nativeBuildInputs = [
    pkg-config
  ];

  cargoHash = "sha256-W1itx0EY4nuPqKyKOlvdGwQH9bm5uh4Vui/gxWEBEDM=";

  # Tries to call git
  preBuild = ''
    rm build.rs
  '';

  postInstall = ''
    cp -r {lua,plugin} "$out"
    mkdir -p "$out/doc"
    cp 'doc/'*'.txt' "$out/doc/"
  '';

  env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";

  # Don't move /doc to $out/share
  forceShare = [ ];
}
