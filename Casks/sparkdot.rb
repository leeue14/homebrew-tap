cask "sparkdot" do
  version "1.3.0"
  sha256 "3b8a85056c8a15ebde774f6601358e15ab88b7d37a1c72d066923dacbe2d3ee4"

  url "https://github.com/leeue14/SparkDot/releases/download/v#{version}/SparkDot-v#{version}-universal.dmg"
  name "SparkDot"
  name "闪点"
  desc "Pure native Swift macOS Finder right-click, freeze screenshot/OCR/translate, window tiling & optional AI companion"
  homepage "https://leeue14.github.io/SparkDot/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SparkDot.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-cr", "{{appdir}}/SparkDot.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "io.github.leeue14.SparkDot"

  zap trash: [
    "~/Library/Application Support/SparkDot",
    "~/Library/Application Support/SparkDotPrivate",
    "~/Library/LaunchAgents/io.github.leeue14.SparkDot.plist",
    "~/Library/Preferences/io.github.leeue14.SparkDot.plist",
  ]

  caveats <<~EOS
    SparkDot (闪点) has been installed and its quarantine attribute cleared automatically.
    Launch it from Applications or run:
      open -a SparkDot

    If the Finder context menu does not appear immediately, enable SparkDot under:
      System Settings → General → Login Items & Extensions → Finder Extensions
  EOS
end
