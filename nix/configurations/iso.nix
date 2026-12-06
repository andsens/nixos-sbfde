{ self, modulesPath, ... }:
{
  imports = [
    self.nixosModules.installer
    "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"
  ];
  config = {
    sbfde.installer = {
      enable = true;
      updateUrl = "git+https://github.com/andsens/nixos-sbfde#nixosConfigurations.iso.config.sbfde.installer.package";
    };
  };
}
