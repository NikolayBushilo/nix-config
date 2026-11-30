# This file defines overlays
{inputs, ...}: {
  # This one brings our custom packages from the 'pkgs' directory
  additions = final: _prev: import ../pkgs final.pkgs;

  # This one contains whatever you want to overlay
  # You can change versions, add patches, set compilation flags, anything really.
  # https://nixos.wiki/wiki/Overlays
    modifications = final: prev: {
    # example = prev.example.overrideAttrs (oldAttrs: rec {
    # ...
    # });
        # Dirty patch until I get around to fixing it.
        # python3Packages = prev.python3Packages.override {
        #     overrides = pyfinal: pyprev: {
        #         picosvg = pyprev.picosvg.overridePythonAttrs (_: {
        #             doCheck = false;
        #       });
        #     };
        # };
        brscan4 = prev.brscan4.overrideAttrs (old: {
            passthru = (old.passthru or {}) // {
                saneBackendNames = [ "brother4" ];
            };
        });
    };

  # When applied, the unstable nixpkgs set (declared in the flake inputs) will
  # be accessible through 'pkgs.unstable'
  unstable-packages = final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      system = final.system;
      config.allowUnfree = true;
    };
  };
}
