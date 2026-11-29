{ ... }:

let
  prefs = {
    "browser.startup.page" = 3;
    "browser.sessionstore.resume_from_crash" = true;

    "privacy.clearOnShutdown.history" = false;    
    "privacy.clearOnShutdown.openWindows" = false;
    "privacy.clearOnShutdown.sessions" = false;
    "privacy.clearOnShutdown.cookies" = false;
    "privacy.clearOnShutdown.offlineApps" = false;
    "privacy.sanitize.sanitizeOnShutdown" = false;

    "network.trr.mode" = 2;
    "network.trr.uri" = "https://dns.quad9.net/dns-query";
  };

  css = ''
    :root {
      --ui-font: monospace !important;
    }
    
    * {
      font-family: var(--ui-font) !important;
    }
    
    *,
    *::before,
    *::after {
      border-radius: 0 !important;
    }
    
    .tabbrowser-tab,
    .tab-background,
    .tab-content,
    .tab-stack,
    .tab-label,
    .tab-icon-stack {
      border-radius: 0 !important;
    }
    
    .tabbrowser-tab[selected="true"] .tab-background {
      border-radius: 0 !important;
    }
    
    #urlbar,
    #urlbar-background,
    #urlbar-input-container,
    #searchbar,
    .searchbar-textbox {
      border-radius: 0 !important;
    }
    
    menupopup,
    panel,
    .panel-arrowcontent,
    .popup-internal-box,
    #appMenu-popup,
    #unified-extensions-panel,
    toolbarbutton,
    .menuitem,
    .subviewbutton {
      border-radius: 0 !important;
    }
    
    menupopup > menu,
    menupopup > menuitem {
      border-radius: 0 !important;
    }
    
    button,
    toolbarbutton,
    #nav-bar toolbarbutton {
      border-radius: 0 !important;
    }
    
    findbar,
    .findbar-container,
    .findbar-textbox {
      border-radius: 0 !important;
    }
    
    #sidebar-box,
    #sidebar-header,
    #sidebar-search-container,
    .sidebar-panel {
      border-radius: 0 !important;
    }
    
    #downloadsPanel,
    #downloadsPanel-mainView,
    .download-state,
    .downloadButton {
      border-radius: 0 !important;
    }
    
    #nav-bar {
      --toolbarbutton-inner-padding: 6px !important;
    }
    
    #TabsToolbar {
      --toolbarbutton-inner-padding: 6px !important;
    }
    
    .tabbrowser-tab {
      border-left: 1px solid color-mix(
        in srgb,
        currentColor 15%,
        transparent
      ) !important;
    }
    
    .tabbrowser-tab:first-child {
      border-left: none !important;
    }
    
    .tabbrowser-tab[selected="true"] .tab-background {
      box-shadow: inset 0 -2px 0 Highlight !important;
    }

  '';
in
{
  programs.librewolf = {
    enable = true;
    configPath = ".config/librewolf/librewolf";
    profiles = {
      default = {
        id = 0;
        isDefault = true;
        settings = prefs;
        userChrome = css;
      };

      work = {
        id = 1;
        name = "Work";
        settings = prefs;
        userChrome = css;
      };
    };
  };
}


