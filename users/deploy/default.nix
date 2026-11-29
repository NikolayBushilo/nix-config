{...}:

{
    users.users.deploy = {
        isNormalUser = true;
        description = "NixOS deployment user";
        
        # No password-based login
        hashedPassword = "!";

        openssh.authorizedKeys.keyFiles = [
            ./id_ed25519_deploy.pub
        ];

        extraGroups = [ ];
    };

    security.sudo.extraRules = [
        {
            users = [ "deploy" ];
            commands = [
                {
                    command = "ALL";
                    options = [ "NOPASSWD" ];
                }
            ];
        }
    ];
}
