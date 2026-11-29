{config, inputs, ...}:
let
  userzz = builtins.attrNames inputs.home-manager.users;
  user = "niko";
in
{

    # NixOS entrypoint
    programs.hyprland = {
        enable = true;
    };

    # Home-manager entrypoint
    home-manager.users.${user}.wayland.windowManager.hyprland = {
        enable = true;
        xwayland.enable = true;
        systemd.enable = true;
        configType = "lua";
        package = null;
        portalPackage = null;

        extraLuaFiles = {
            settings = ./settings.lua;
            bindings = ./bindings.lua;
            autostart = ./autostart.lua;
            rules = ./rules.lua;
            # hyprbars = ./hyprbars.lua;
        };
    };
}
