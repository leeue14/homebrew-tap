cask "sparkdot" do
  version "1.3.2"
  sha256 "ac70fd3b26000d757f61b62748aa6651b6ec2cb0daa4d56417209ede39c13830"

  url "https://github.com/leeue14/SparkDot/releases/download/v#{version}/SparkDot-v#{version}-universal.dmg"
  name "SparkDot"
  name "闪点"
  desc "Finder right-click, freeze screenshot, OCR, translation and window tiling"
  homepage "https://leeue14.github.io/SparkDot/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SparkDot.app"

  preflight do
    system_command "/usr/bin/pkill",
                   args:         ["-x", "SparkDot"],
                   must_succeed: false,
                   print_stderr: false
    system_command "/usr/bin/pkill",
                   args:         ["-x", "SparkDotFinderSync"],
                   must_succeed: false,
                   print_stderr: false
  end

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/SparkDot.app"],
                   must_succeed: false,
                   print_stderr: false
    system_command "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister",
                   args:         ["-f", "#{appdir}/SparkDot.app"],
                   must_succeed: false,
                   print_stderr: false
    system_command "/usr/bin/pluginkit",
                   args:         ["-a", "#{appdir}/SparkDot.app/Contents/PlugIns/SparkDotFinderSync.appex"],
                   must_succeed: false,
                   print_stderr: false
    system_command "/usr/bin/pluginkit",
                   args:         ["-e", "use", "-i", "io.github.leeue14.SparkDot.FinderSync"],
                   must_succeed: false,
                   print_stderr: false
    system_command "/usr/bin/open",
                   args:         ["-a", "#{appdir}/SparkDot.app"],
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
    SparkDot (闪点) has been installed, launched, and its Finder extension registered automatically.

    If the Finder context menu does not appear immediately, enable SparkDot under:
      System Settings → General → Login Items & Extensions → Finder Extensions
  EOS
end
