cask "menuspark" do
  version "1.2.0"
  sha256 "1587d4828aabe69f4d57ca2bc41e5d65acd8b17eff702b600b0f91d9e4a6f374"

  url "https://github.com/leeue14/MenuSpark/releases/download/v#{version}/MenuSpark-v#{version}-universal.dmg"
  name "MenuSpark"
  name "闪点"
  desc "Pure native Swift macOS Finder right-click, freeze screenshot/OCR/translate, window tiling & optional AI companion"
  homepage "https://github.com/leeue14/MenuSpark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "MenuSpark.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/MenuSpark.app"],
                   sudo: false,
                   must_succeed: false
    appex = "#{appdir}/MenuSpark.app/Contents/PlugIns/MenuSparkFinderSync.appex"
    if File.exist?(appex)
      system_command "/usr/bin/pluginkit",
                     args: ["-a", appex],
                     sudo: false,
                     must_succeed: false
      system_command "/usr/bin/pluginkit",
                     args: ["-e", "use", "-i", "io.github.menuspark.MenuSpark.FinderSync"],
                     sudo: false,
                     must_succeed: false
    end
  end

  uninstall quit: "io.github.menuspark.MenuSpark"

  zap trash: [
    "~/Library/Application Support/MenuSpark",
    "~/Library/Application Support/MenuSparkPrivate",
    "~/Library/LaunchAgents/io.github.menuspark.MenuSpark.plist",
    "~/Library/Preferences/io.github.menuspark.MenuSpark.plist",
  ]

  caveats <<~EOS
    MenuSpark (闪点) has been installed and its quarantine attribute cleared automatically.
    Launch it from Applications or run:
      open -a MenuSpark

    If the Finder context menu does not appear immediately, enable MenuSpark under:
      System Settings → General → Login Items & Extensions → Finder Extensions
  EOS
end
