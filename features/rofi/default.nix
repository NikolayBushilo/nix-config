{config, ...}:
let
    user = "niko";
in
{

    # NixOS entrypoint

    # Home-manager entrypoint
    home-manager.users.${user}.programs.rofi = {
        enable = true;
        settings = {
            modes = [
              "drun"
            ];
            location = 0;
        };
    };

}
