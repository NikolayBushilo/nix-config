{config, pkgs, ...}:
{

    # NixOS entrypoint
    imports = [
        ../../hyprland
        ../../waybar
        ../../kitty
        ../../brightnessctl
    ];

    environment.systemPackages = with pkgs; [
    ];

    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
    };

}
