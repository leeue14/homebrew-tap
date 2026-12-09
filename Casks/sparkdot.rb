cask "sparkdot" do
  version "1.3.7"
  sha256 "6d33a6fe7ed7abb12f2a542670e604d8a9bcbc6c0e434707b8767a49917ffff6"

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

  # 装之前先退出旧的闪点，免得覆盖正在运行的程序
  preflight_steps do
    run "/usr/bin/pkill",
        args:         ["-x", "SparkDot"],
        must_succeed: false,
        print_stderr: false
    run "/usr/bin/pkill",
        args:         ["-x", "SparkDotFinderSync"],
        must_succeed: false,
        print_stderr: false
  end

  # postflight_steps 在 Homebrew 7.0+ 的 Seatbelt 沙箱中受 (deny lsopen) 限制，
  # 无法自动拉起应用或登记访达扩展；此处保留 postflight，确保 install / reinstall / upgrade
  # 装完后自动清除隔离属性、登记并启用访达扩展，并自动启动闪点。
  postflight do
    lsregister = "/System/Library/Frameworks/CoreServices.framework" \
                 "/Frameworks/LaunchServices.framework/Support/lsregister"
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/SparkDot.app"],
                   must_succeed: false,
                   print_stderr: false
    system_command lsregister,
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
                   args:         ["-g", "-a", "#{appdir}/SparkDot.app"],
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
    SparkDot (闪点) has been launched and its Finder extension has been registered automatically.

    If the Finder context menu still does not appear, enable SparkDot under:
      System Settings → General → Login Items & Extensions → Finder Extensions
  EOS
end
