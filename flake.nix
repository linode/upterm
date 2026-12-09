{
  description = "upterm: terminal sharing over SSH (the client and host CLI)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
      # The latest release this fork's changes are based on, as `upterm version`
      # must print a semantic version: action-upterm reads it to gate features.
      # The revision follows, so a build says which source it came from.
      baseVersion = "0.40.1-exec";
      version = "${baseVersion}.g${self.shortRev or self.dirtyShortRev or "dev"}";
    in
    {
      packages = forAll (pkgs: {
        default = pkgs.buildGoModule {
          pname = "upterm";
          inherit version;
          src = ./.;
          subPackages = [ "cmd/upterm" ];
          # Same as .goreleaser.yml: static, stripped, version stamped.
          env.CGO_ENABLED = "0";
          ldflags = [
            "-s"
            "-w"
            "-X github.com/owenthereal/upterm/internal/version.Version=${version}"
            "-X github.com/owenthereal/upterm/internal/version.GitCommit=${self.rev or self.dirtyRev or "unknown"}"
          ];
          vendorHash = "sha256-RJucMsDyr61GJPYNru9Yk7lZDH+GpejSSXxKuyxj7mM=";
          meta = {
            description = "Terminal sharing over SSH";
            homepage = "https://upterm.dev";
            license = pkgs.lib.licenses.mit;
            mainProgram = "upterm";
          };
        };
      });

      devShells = forAll (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.go pkgs.gopls pkgs.gotools ];
        };
      });
    };
}
