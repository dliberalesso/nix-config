{
  fetchurl,
  lib,
  python3,
  stdenvNoCC,
}:
let
  version = "1.400";

  source =
    family: style: hash:
    fetchurl {
      url = "https://raw.githubusercontent.com/githubnext/monaspace/v${version}/fonts/NerdFonts/Monaspace%20${family}/Monaspace${family}NF-${style}.otf";
      inherit hash;
    };

  faces = [
    {
      family = "Neon";
      style = "Regular";
      src = source "Neon" "Regular" "sha256-GpqLoccPtZURaPz+Jaj5rMkspVi6C2vC6RnTiHQLMvs=";
    }
    {
      family = "Xenon";
      style = "Italic";
      src = source "Xenon" "Italic" "sha256-f612MnSgY74lJH2qbCPkjYkBbey6IPA3rHgZBDxQDxo=";
    }
    {
      family = "Krypton";
      style = "Bold";
      src = source "Krypton" "Bold" "sha256-6N5YIiuz/whahOBnIRCJzBchIMr9+j/6cnz2QT0puIo=";
    }
    {
      family = "Xenon";
      style = "BoldItalic";
      src = source "Xenon" "BoldItalic" "sha256-Bj7aO1rgmCBN2Fu9l+heIZsJJwVRRmsumTjacVjEns4=";
    }
  ];
in
stdenvNoCC.mkDerivation {
  pname = "mixspace-nf";
  inherit version;

  dontUnpack = true;

  nativeBuildInputs = [ (python3.withPackages (ps: [ ps.fonttools ])) ];

  buildPhase = ''
    runHook preBuild
    ${lib.concatMapStrings (f: ''
      install -Dm644 ${f.src} "src/Monaspace ${f.family}/Monaspace${f.family}NF-${f.style}.otf"
    '') faces}
    python3 ${./build.py} src out
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm644 -t $out/share/fonts/opentype out/*.otf
    runHook postInstall
  '';

  meta = {
    description = "Monaspace NF faces merged into one family (Neon, Xenon italics, Krypton bold) with ss01-ss08 baked into calt";
    homepage = "https://github.com/githubnext/monaspace";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
