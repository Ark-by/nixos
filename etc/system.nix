# ─────────────────────────────────────────────────────────────────────────────
#  Системный слой. Собран из configuration.nix, который ты прислал: сохранено
#  всё, что относится к железу/пользователю/сети, убраны только конфликты.
#
#  Что убрано и почему:
#    services.displayManager.ly  → вход теперь greetd + HyprLogin (hypr-stack.nix),
#                                  два DM дерутся за tty1
#    services.xserver.enable     → чистый Wayland; драйвер подключается в hypr-stack
#    programs.hyprland           → уже включён в hypr-stack.nix (дубль = конфликт)
#    xdg.portal                  → тоже в hypr-stack.nix
#    programs.yazi.enable        → yazi управляется home-manager
#    programs.fish.enable        → включается в hypr-stack.nix
# ─────────────────────────────────────────────────────────────────────────────
{
  config,
  lib,
  pkgs,
  ...
}:
let
  username = "ark";
in
{
  imports = [ ./hardware-configuration.nix ];

  # ── загрузчик ───────────────────────────────────────────────────────────────
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
    grub.enable = lib.mkForce false;
  };

  # ── сеть и время ────────────────────────────────────────────────────────────
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Samara";

  # ── звук ────────────────────────────────────────────────────────────────────
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.pulseaudio.enable = false;

  # ── программы, которые ты ставил сам ────────────────────────────────────────
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    git
    kitty
    zed-editor
    quickshell
    wl-clipboard
  ];

  # ── пользователь ────────────────────────────────────────────────────────────
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
    ];
    shell = pkgs.fish;
  };

  # Не менять после установки системы.
  system.stateVersion = "26.05";
}
