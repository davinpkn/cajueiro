# Nub — TypeScript-first Node runtime (https://nubjs.com)
#
# nub ships platform binaries as optional npm dependencies
# (@nubjs/nub-linux-x64, ...), so packaging is: main package + the
# matching platform package side by side in a node_modules-style tree.
#
# Bump: update VERSION and re-prefetch the two tarball hashes:
#   nix-prefetch-url https://registry.npmjs.org/@nubjs/nub/-/nub-${VERSION}.tgz
#   nix-prefetch-url https://registry.npmjs.org/@nubjs/nub-${PLATFORM_PKG}/-/${PLATFORM_PKG}-${VERSION}.tgz
{
  lib,
  stdenvNoCC,
  fetchzip,
  makeWrapper,
  nodejs_24,
}:

let
  version = "0.6.0";
  # system -> optional dependency package name
  platformPkg = {
    x86_64-linux = "@nubjs/nub-linux-x64";
    aarch64-linux = "@nubjs/nub-linux-arm64";
    x86_64-darwin = "@nubjs/nub-darwin-x64";
    aarch64-darwin = "@nubjs/nub-darwin-arm64";
  }.${stdenvNoCC.hostPlatform.system} or (throw "unsupported system: ${stdenvNoCC.hostPlatform.system}");
  scopeName = lib.removePrefix "@" (builtins.head (lib.splitString "/" platformPkg));
  pkgName = builtins.elemAt (lib.splitString "/" platformPkg) 1;
in
stdenvNoCC.mkDerivation rec {
  pname = "nub";
  inherit version;

  src = fetchzip {
    url = "https://registry.npmjs.org/@nubjs/nub/-/nub-${version}.tgz";
    sha256 = "12vb5hjx0i6wnv4ffnzzc02wks55x7kyncjzmlg6fxq3jsswbdln";
  };

  platformSrc = fetchzip {
    url = "https://registry.npmjs.org/${platformPkg}/-/${pkgName}-${version}.tgz";
    sha256 =
      if platformPkg == "@nubjs/nub-linux-x64" then
        "1xv5j780dqjvfr95y14f5fipnh0mw19avkv3dx2adaljn8wd4y6z"
      else
        throw "add sha256 for ${platformPkg} (nix-prefetch-url --unpack)";
  };

  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ nodejs_24 ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/node_modules/@nubjs
    # fetchzip strips the single top-level dir, so $src == the package/ content
    cp -r $src/. $out/lib/node_modules/@nubjs/nub
    cp -r $platformSrc/. $out/lib/node_modules/${platformPkg}

    # postinstall.js normally chmods at npm install time; in the Nix store
    # everything extracts 0o644, so do it here (launchers + platform binaries).
    chmod +x $out/lib/node_modules/@nubjs/nub/bin/nub \
             $out/lib/node_modules/@nubjs/nub/bin/nubx \
             $out/lib/node_modules/${platformPkg}/bin/nub \
             $out/lib/node_modules/${platformPkg}/bin/nubx

    mkdir -p $out/bin
    makeWrapper $out/lib/node_modules/@nubjs/nub/bin/nub $out/bin/nub \
      --prefix PATH : ${lib.makeBinPath [ nodejs_24 ]}
    makeWrapper $out/lib/node_modules/@nubjs/nub/bin/nubx $out/bin/nubx \
      --prefix PATH : ${lib.makeBinPath [ nodejs_24 ]}

    runHook postInstall
  '';

  meta = {
    description = "TypeScript-first developer supertool — Node runtime, script runner, package manager";
    homepage = "https://nubjs.com";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = [ ];
  };
}
