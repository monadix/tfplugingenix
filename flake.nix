{
  description = "Flake providing derivations for tfpligingen utils";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    flake-utils.url = "github:numtide/flake-utils";

    tfplugingen-framework = {
      url = "github:hashicorp/terraform-plugin-codegen-framework?ref=v0.4.1";
      flake = false;
    };

    tfplugingen-openapi = {
      url = "github:hashicorp/terraform-plugin-codegen-openapi?ref=v0.3.0";
      flake = false;
    };
  };

  outputs = { 
    self,
    nixpkgs,
    flake-utils,
    tfplugingen-framework,
    tfplugingen-openapi,
  }: 
  flake-utils.lib.eachDefaultSystem (system:
  let
    pkgs = nixpkgs.legacyPackages.${system};
  in {

    packages = {
      tfplugingen-framework = pkgs.buildGoModule rec {
        pname = "tfplugingen-framework";
        version = "0.4.1";

        src = tfplugingen-framework;

        subPackages = [
          "cmd/${pname}"
        ];

        vendorHash = "sha256-pwdbpxOYQMxBuh4iq2M58YEn3tqyE1dn65yzsumJGhM=";
      };

      tfplugingen-openapi = pkgs.buildGoModule rec {
        pname = "tfplugingen-openapi";
        version = "0.3.0";

        src = tfplugingen-openapi;

        subPackages = [
          "cmd/${pname}"
        ];

        vendorHash = "sha256-PAygKSZjHiszNrU02xOqyGn+aj7sj34M8QXTpqZh/zQ=";
      };
    };

  });
}
