{config, pkgs, ...}:
let
    user = "niko";
in
{

    # NixOS entrypoint

    # Home-manager entrypoint
    home-manager.users.${user} = {
        home.packages = with pkgs; [
            krita
        ];

    xdg.desktopEntries."org.kde.krita" = {
        name = "Krita";
        genericName = "Digital Painting";
        exec = "env QT_QPA_PLATFORM=wayland krita %F";
        icon = "krita";
        terminal = false;
        categories = [
            "Qt"
            "KDE"
            "Graphics"
            "2DGraphics"
            "RasterGraphics"
        ];
        mimeType = [ "application/x-krita" ];
        startupNotify = true;
    };
    };

}
