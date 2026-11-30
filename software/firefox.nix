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
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/ao3_enhancements/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Awesome RSS
                "{97d566da-42c5-4ef4-a03b-5a2e5f7cbcb2}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/awesome_rss/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Bitwarden Password Manager
                "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden_password_manager/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "navbar";
                    private_browsing = true;
                };
                # Bypass Paywalls Clean
                "magnolia@12.34" = {
                    install_url = "https://gitflic.ru/project/magnolia1234/bypass-paywalls-firefox-clean/release/0facfab5-936b-43ab-8b88-be067ee6a81a/2fae6220-7ce7-4ac8-b4d8-b4529d9013f6/download";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Cookie-Editor
                "{c3c10168-4186-445c-9c5b-63f12b8e2c87}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/cookie_editor/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # cookies.txt
                "{12cf650b-1822-40aa-bff0-996df6948878}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/cookies_txt/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Conex
                "{ec9d70ea-0229-49c0-bbf7-0df9bbccde35}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/conex/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Dark Reader
                "addon@darkreader.org" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Feedbro? Might be hard to coordinate between browser profiles; look into alternate feed-reading tech
                # Firefox Multi-Account Containers
                "@testpilot-containers" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/multi_account_containers/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Image Search Options
                "{4a313247-8330-4a81-948e-b79936516f78}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/image_search_options/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Indie Wiki Buddy
                "{cb31ec5d-c49a-4e5a-b240-16c767444f62}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/indie_wiki_buddy/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Jiten Reader
                "reader@jiten.moe" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/jiten_reader/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Kagi Search
                "search@kagi.com" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/kagi_search_for_firefox/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Kagi Translate
                "https://addons.mozilla.org/firefox/downloads/file/5022926/kagi_translate-0.1.10.xpi" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/kagi_translate/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Outbox for Tumblr
                "{ff20bd71-d65d-439f-b48a-c12627f3f2a3}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/outbox_for_tumblr/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Plasma Integration
                "plasma-browser-integration@kde.org" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/plasma_integration/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Progressive Web Apps for Firefox omitted until such a time as there's a specific PWA I want
                # Rotate and Zoom Image
                "rotate-and-zoom-image@mikk.cz" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/rotate_and_zoom_image/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # SingleFile
                "{531906d3-e22f-4a6c-a102-8057b88a1a63}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/single_file/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Stylus
                "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/styl_us/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Tampermonkey
                "firefox@tampermonkey.net" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/tampermonkey/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # uBlock Origin
                "uBlock0@raymondhill.net" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock_origin/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = true;
                };
                # Video DownloadHelper
                "{b9db16a4-6edc-47ec-a1f4-b86292ed211d}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/video_downloadhelper/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Wayback Machine
                "wayback_machine@mozilla.org" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/wayback_machine_new/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # WishList
                "{0f50e9bc-7601-4d76-9adb-6aa11dd23c0e}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/wishlist_com/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # XKit Rewritten
                "{6e710c58-36cc-49d6-b772-bfc3030fa56e}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/xkit_rewritten/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
                };
                # Yomitan
                "{6b733b82-9261-47ee-a595-2dda294a4d08}" = {
                    install_url = "https://addons.mozilla.org/firefox/downloads/latest/yomitan/latest.xpi";
                    installation_mode = "force_installed";
                    default_area = "menupanel";
                    private_browsing = false;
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
