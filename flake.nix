{
  description = "SoftBound";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=24.05";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };

    softbound-fun = pkgs.coqPackages_8_5.mkCoqDerivation {
      pname = "softbound";
      defaultVersion = "0.0.1";
      src = ./.;

      meta = {
          description = "Proof of spatial safety of SoftBound";
      };
      installPhase = ''
        runHook preInstall

        mkdir -p $out/_build
        cp -v *.vo *.glob $out/_build/

        runHook postInstall
      '';
    };


    softbound-dev = pkgs.mkShell {
      inputsFrom = [ softbound-fun ];

      # packages = [
      #   pkgs.rocqPackages.vsrocq-language-server
      # ];
    };



  in
  {
    packages.${system} = {
      softbound = softbound-fun;
      default = softbound-fun;
    };

    devShells.${system} = {
      softbound-dev = softbound-dev;
      default = softbound-dev;
    };
  };
}
