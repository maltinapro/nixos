{ pkgs, ... }:

{
  system.nixos.label = "development";
  networking.hostName = "maltinas-thinkpad-t490-dev";
  
  # Development Tools and Environments
  environment.systemPackages = with pkgs; [
    google-chrome
    git
    gnumake
    nodejs
    python3
    go
    tmux
    htop
    dbeaver-bin
    #rust
    rustc
    cargo
    rustlings
    rust-analyzer
    gcc
    typst
    marksman
    docker-compose
    kubernetes-helm
    inkscape
  ];

  # Docker and Virtualization
  virtualisation.docker.enable = true;
  users.users.maltina.extraGroups = [ "docker" ];
}
