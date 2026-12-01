{ config, pkgs, ... }:
{

  home.username = "nixandrew";
  home.homeDirectory = "/home/nixandrew";

imports = [
    inputs.zen-browser.homeModules.beta
    # or inputs.zen-browser.homeModules.twilight
    # or inputs.zen-browser.homeModules.twilight-official
  ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };

  home.packages = with pkgs; [

    #dependencies
    fd
    ripgrep
    #semgrep
    cmake
    gcc
    llvm
    fzf
    age
    sops
    gnumake
    openvpn
    gh
    openssl
    nh
    pv
    direnv
    rustc
    cargo
    rustfmt
    rust-analyzer
    openssl
    clippy
    libxkbcommon


    #fonts and icons
    bibata-cursors
    hicolor-icon-theme
    adwaita-icon-theme
    adwaita-qt
    adwaita-fonts
    nerd-fonts.fira-code
    nerdfix


    #social
    telegram-desktop
    discord
    (element-desktop.override {
      commandLineArgs = "--password-store=gnome-libsecret";})

    #zsh-related
    starship
    fastfetch
    killall



    #hyprland stuff
    rofi
    rofi-network-manager
    rofi-file-browser
    libnma-gtk4
    wttrbar
    wlogout
    swaylock
    swayidle
    nwg-look
    hyprshot
    wl-clipboard
    cliphist
    waypaper
    thunar
    kdePackages.dolphin
    btop
    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default # beta



    obsidian
    obs-studio
    qbittorrent
    tauon
    plexamp
    bottles
    protonup-qt
    onlyoffice-desktopeditors
    photocraft
   # filmcraft
   # soundcraft
    lilypond
    frescobaldi

    floorp-bin

    #video plugins
    mpv
    ffmpeg
    yt-dlp
    syncplay
    positron-bin

(pkgs.rWrapper.override {
    packages = with pkgs.rPackages; [
      ggplot2
      plotly
      tidyverse
      languageserver
      lintr
      roxygen2
      collections
      rmarkdown
      shiny
      shinydashboard
      shinythemes
      stringi
      stringr
      xml2
      dplyr
      xts
      DT
      packrat
      rsconnect
      PKI
      openssl
      golem
      enviPat
    ];
  })
 #   (pkgs.rstudioWrapper.override {
 #   packages = with pkgs.rPackages; [
 #     ggplot2
 #     plotly
 #     tidyverse
 #     languageserver
 #     lintr
 #     roxygen2
 #     collections
 #     rmarkdown
 #     shiny
 #     shinydashboard
 #     shinythemes
 #     stringi
 #     stringr
 #     xml2
 #     dplyr
 #     xts
 #     DT
 #     packrat
 #     rsconnect
 #     PKI
 #     openssl
 #     golem
 #     enviPat
 #   ];
 # })
    #python
    #(python314.withPackages (ppkgs: [
    #ppkgs.numpy
    #ppkgs.requests
    #ppkgs.pandas
    #ppkgs.polars
    #]))

    ];

qt = {
  enable = true;
  platformTheme.name = "qt6ct";
};

gtk = {
  enable = true;
  cursorTheme = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };
  iconTheme = {
    name = "Adwaita-dark";
  };
};

home.sessionVariables = {
    EDITOR = "emacs";
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };

home.pointerCursor = {
  enable = true;
  package = pkgs.bibata-cursors;
  name = "Bibata-Modern-Ice";
  size = 24;
  gtk.enable = true;
  x11.enable = true;
};

dconf.settings."org/gnome/desktop/interface" = {
  cursor-theme = "Bibata-Modern-Ice";
  cursor-size = 24;
};

   programs.emacs.extraPackages = epkgs: with epkgs; [
    vterm
  ];


   programs.vesktop= {
    enable = true;
    vencord.settings = {
  autoUpdate = true;
  autoUpdateNotification = false;
  disableMinSize = true;
  notifyAboutUpdates = false;
  plugins = {
    FakeNitro = {
      enabled = true;
    };
    MessageLogger = {
      enabled = true;
      ignoreSelf = true;
    };
  };
  useQuickCss = true;
    };
   };

  # Let Home Manager install and manage itself.
   programs.home-manager.enable = true;

home.stateVersion = "26.11"; # Please read the comment before changing.

} #end of home.nix!
