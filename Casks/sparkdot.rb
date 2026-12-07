cask "sparkdot" do
  version "1.3.5"
  sha256 "16550bdcda1de410cd1bf48440dc5ae7090f8c7ab2bb30e7f9c0fc6b93af6bbe"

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
    terminate_process "SparkDot"
    terminate_process "SparkDotFinderSync"
  end

  # 装完清掉下载隔离标记，再把闪点打开。
  # 访达扩展的登记（lsregister、pluginkit）由闪点启动时自己完成，
  # 这两步在 Homebrew 的沙箱里会被拦住，所以不放在这里。
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-cr", "{{appdir}}/SparkDot.app"],
        must_succeed: false,
        print_stderr: false
    run "/usr/bin/open",
        args:         ["-a", "{{appdir}}/SparkDot.app"],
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
    Open SparkDot (闪点) once after installing or upgrading.
    It registers its Finder extension on launch, then the right-click menu comes back.

    If the Finder context menu still does not appear, enable SparkDot under:
      System Settings → General → Login Items & Extensions → Finder Extensions
  EOS
end
