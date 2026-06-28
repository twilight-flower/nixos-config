{pkgs, ...}:

{
    environment.systemPackages = [pkgs.makemkv];
    boot.kernelModules = ["sg"]; # Enable optical drive access
}
