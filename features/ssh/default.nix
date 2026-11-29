{config, ...}:
let
    user = "niko";
in
{

    # NixOS entrypoint

    # Home-manager entrypoint
    home-manager.users.${user}.programs.ssh = {
        enable = true;
        matchBlocks = {

            vm-edge = {
                hostname = "vm-edge.home.arpa";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-core = {
                hostname = "vm-core.home.arpa";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-private = {
                hostname = "vm-private.home.arpa";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-public = {
                hostname = "vm-public.home.arpa";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-storage = {
                hostname = "vm-storage.home.arpa";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-edge-ip = {
                hostname = "10.1.0.71";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-core-ip = {
                hostname = "10.1.0.72";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-private-ip = {
                hostname = "10.1.0.73";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-public-ip = {
                hostname = "10.1.0.74";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };

            vm-storage-ip = {
                hostname = "10.1.0.75";
                user = "niko";
                port = 22;
                identityFile = "~/.ssh/id_ed25519_personal";
            };
            # ms-01 = {
            #     hostname = "10.1.0.10";
            #     user = "niko";
            #     port = 22;
            #     identityFile = "~/.ssh/id_ed25519_personal";
            # };

            # vm-edge = {
            #     hostname = "ssh.bushilo.com";
            #     user = "niko";
            #     port = 22;
            #     identityFile = "~/.ssh/id_ed25519_personal";
            #     proxyCommand = "cloudflared access ssh --hostname %h";
            # };
        };
    };
}
