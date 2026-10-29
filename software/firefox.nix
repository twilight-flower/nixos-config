{pkgs, ...}:
# TODO: figure out script-definition-in-Nix for {Stylus, Tampermonkey}
{
    programs.firefox = {
        enable = true;
        nativeMessagingHosts.packages = [ pkgs.kdePackages.plasma-browser-integration ];
        policies = {
            # The "plausibly not doing anything but refraining from disabling things" cluster

            AllowFileSelectionDialogs = true;
            BlockAboutAddons = false;
            BlockAboutConfig = false;
            BlockAboutProfiles = false;
            BlockAboutSupport = false;
            CaptivePortal = true;
            DisableBuiltinPDFViewer = false;
            DisableDeveloperTools = false;
            DisableFeedbackCommands = false;
            DisableEncryptedClientHello = false;
            DisableFirefoxAccounts = false;
            DisableFirefoxScreenshots = false;
            DisableFirefoxStudies = false;
            DisableForgetButton = false;
            DisableFormHistory = false;
            DisableMasterPasswordCreation = false;
            DisablePasswordReveal = false;
            DisablePrivateBrowsing = false;
            DisableProfileImport = false;
            DisableSafeMode = false;
            DisableSecurityBypass = false;
            DisableTelemetry = false; # This might be a mistake
            DisableThirdPartyModuleBlocking = false;
            # EnableTrackingProtection.Value = true # I don't understand the subkey dynamics here so I'm leaving this untouched
            # EnableTrackingProtection.Enabled = true # I don't understand the subkey dynamics here so I'm leaving this untouched

            # The main cluster which is more actively doing things

            # 3rdparty = {}; # Configure extensions
            AutofillAddressEnabled = false;
            AutofillCreditCardEnabled = false;
            # AutoLaunchProtocolsFromOrigins = {}; # Let URIs open in software without asking for confirmation
            # Bookmarks = []; # Can be set here, but I think probably more sensible to keep doing via normal places.sqlite
            BrowserDataBackup = {
                AllowBackup = true;
                AllowRestore = true;
            };
            Containers.Default = [
                {
                    name = "Alts";
                    icon = "fingerprint";
                    color = "pink";
                }
                {
                    name = "Work";
                    icon = "dollar";
                    color = "yellow";
                }
            ];
            DefaultDownloadDirectory = "\${home}/Downloads";
            DisableAppUpdate = true;
            DisableDefaultBrowserAgent = true;
            DisableProfileRefresh = true;
            DisableSetDesktopBackground = true;
            DisableSystemAddonUpdate = true; # Remove if this causes problems
            DisplayBookmarksToolbar = "never";
            DisplayMenuBar = "default-off";
            DNSOverHTTPS = {
                Enabled = true;
                Locked = true;
            };
            DontCheckDefaultBrowser = true;
            ExtensionSettings = {
                # AO3 Enhancements
                "ao3-enhancements@jsmnbom" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4578591/ao3_enhancements-0.6.2.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Awesome RSS
                "{97d566da-42c5-4ef4-a03b-5a2e5f7cbcb2}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4272927/awesome_rss-1.3.6resigned1.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Bitwarden Password Manager
                "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/5182191/bitwarden_password_manager-2026.10.1.xpi";
                    installation_mode = "force_installed";
                    default_area = "navbar";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Bypass Paywalls Clean
                "magnolia@12.34" = {
                    install_url = "https://gitflic.ru/project/magnolia1234/bypass-paywalls-firefox-clean/release/0facfab5-936b-43ab-8b88-be067ee6a81a/2fae6220-7ce7-4ac8-b4d8-b4529d9013f6/download";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Cookie-Editor
                "{c3c10168-4186-445c-9c5b-63f12b8e2c87}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4241002/cookie_editor-1.13.0.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # cookies.txt
                "{12cf650b-1822-40aa-bff0-996df6948878}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4624727/cookies_txt-1.0.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Conex
                "{ec9d70ea-0229-49c0-bbf7-0df9bbccde35}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4272819/conex-0.9.8resigned1.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Dark Reader
                "addon@darkreader.org" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4665768/darkreader-4.9.119.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Feedbro? Might be hard to coordinate between browser profiles; look into alternate feed-reading tech
                # Firefox Multi-Account Containers
                "@testpilot-containers" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4627302/multi_account_containers-8.3.6.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Image Search Options
                "{4a313247-8330-4a81-948e-b79936516f78}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/3059971/image_search_options-3.0.12.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Indie Wiki Buddy
                "{cb31ec5d-c49a-4e5a-b240-16c767444f62}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4585291/indie_wiki_buddy-3.13.8.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Jiten Reader
                "reader@jiten.moe" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/5122350/jiten_reader-1.4.1.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Kagi Search
                "search@kagi.com" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4429158/kagi_search_for_firefox-0.7.6.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Kagi Translate
                "https://addons.mozilla.org/firefox/downloads/file/5022926/kagi_translate-0.1.10.xpi" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4635166/kagi_translate-0.1.6.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Outbox for Tumblr
                "{ff20bd71-d65d-439f-b48a-c12627f3f2a3}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4638609/outbox_for_tumblr-2.2.0.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Plasma Integration
                "plasma-browser-integration@kde.org" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4614817/plasma_integration-2.1.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Progressive Web Apps for Firefox omitted until such a time as there's a specific PWA I want
                # Rotate and Zoom Image
                "rotate-and-zoom-image@mikk.cz" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/3929880/rotate_and_zoom_image-2.0.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # SingleFile
                "{531906d3-e22f-4a6c-a102-8057b88a1a63}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4644494/single_file-1.22.96.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Stylus
                "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4661054/styl_us-2.3.19_qtD9vir.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # Tampermonkey
                "firefox@tampermonkey.net" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4624137/tampermonkey-5.4.1.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = true;
                };
                # uBlock Origin
                "uBlock0@raymondhill.net" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4629131/ublock_origin-1.68.0.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                    updates_disabled = false; # Needs updates to keep up with ad networks
                };
                # Video DownloadHelper
                "{b9db16a4-6edc-47ec-a1f4-b86292ed211d}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4666829/video_downloadhelper-10.1.37.2.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # Wayback Machine
                "wayback_machine@mozilla.org" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4047136/wayback_machine_new-3.2.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # WishList
                "{0f50e9bc-7601-4d76-9adb-6aa11dd23c0e}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4385108/wishlist_com-2.9.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
                # XKit Rewritten
                "{6e710c58-36cc-49d6-b772-bfc3030fa56e}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4637725/xkit_rewritten-1.1.6.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true; # Consider setting to false if keeping up with tumblr updates manually is too annoying
                };
                # Yomitan
                "{6b733b82-9261-47ee-a595-2dda294a4d08}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/file/4662129/yomitan-25.12.31.0.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                    updates_disabled = true;
                };
            };
            FirefoxHome = {
                # Disable spam
                Highlights = false;
                Pocket = false;
                Snippets = false;
                SponsoredPocket = false;
                Stories = false;
                SponsoredStories = false;
                TopSites = false;
                SponsoredTopSites = false;
                # Also disable nonspam; blank pages are nice
                Search = false;
                Locked = true;
            };
            FirefoxSuggest = {
                WebSuggestions = false;
                SponsoredSuggestions = false;
                # ImproveSuggest = false; # Seems related to not disabling telemetry
                Locked = true;
            };
            # GenerativeAI = {}; # Not currently relevant, but exists in case relevant later
            # GoToIntranetSiteForSingleWordEntryInAddressBar = true; # Might allow easier access to local domains that are otherwise hard to make Firefox target
            # Handlers = {}; Default response on encountering a given link-type / file-format
            HardwareAcceleration = true;
            Homepage = {
                URL = "https://kagi.com/";
                StartPage = "previous-session";
                Locked = true;
            };
            HttpsOnlyMode = "allowed";
            NewTabPage = false; # Makes new tabs blank in the traditional comfy way
            NoDefaultBookmarks = true;
            # OfferToSaveLogins = false; # This might be unnecessary given disabling the password manager? Test.
            OverrideFirstRunPage = "";
            PasswordManagerEnabled = false;
            PDFjs = { # This might already just be the defaults?
                Enabled = true;
                EnablePermissions = false;
            };
            Permissions = {
                # Can set camera/microphone/location/notification/autoplay/VR/screenshare permissions per site here
                Autoplay = {
                    Default = "block-audio-video";
                };
            };
            PictureInPicture = {
                Enabled = true;
                Locked = true;
            };
            PopupBlocking.Default = false; # Revise if this prevents me from manually approving popups from places where they're useful
            # PostQuantumKeyAgreementEnabled = true; # Hypothetically seems good, but I don't understand its security implications so I'm not going to touch it
            PrintingEnabled = true;
            PrivateBrowsingModeAvailability = 0;
            PromptForDownloadLocation = false;
            SearchBar = "unified";
            SearchEngines = {
                Default = "Kagi"; # Not sure if this works; see what happens when I set up a new system. (Possibly close and reopen once after setup, in case there's a stepwise thing where extensions load after SearchEngines config but the config hits once the extensions are in place..)
                Remove = [
                    "Amazon.com"
                    "Bing"
                    "eBay"
                    "Perplexity"
                ];
            };
            ShowHomeButton = true;
            SkipTermsOfUse = true;
            StartDownloadsInTempDirectory = true; # Test out, see if this causes problems, my prior is it'll be good
            UserMessaging = {
                ExtensionRecommendations = false;
                FeatureRecommendations = false;
                UrlbarInterventions = false;
                SkipOnboarding = false;
                MoreFromMozilla = false;
                Locked = true;
            };
            VisualSearchEnabled = true; # Early feature, unclear how it'll compare with Image Search Options, but might as well
        };
        preferences = {
            # Very likely there's lots more to set here
            "browser.aboutConfig.showWarning" = false;
            "browser.tabs.closeWindowWithLastTab" = false;
            "browser.translations.automaticallyPopup" = false;
            "extensions.activeThemeID" = "firefox-alpenglow@mozilla.org";
            "general.autoScroll" = true;
            "places.history.expiration.max_pages" = 2147483647;
            "widget.use-xdg-desktop-portal.file-picker" = 1;
        };
    };
}
