class Mini < Formula
  desc "Keyboard launcher for macOS"
  homepage "https://github.com/kaiole/mini"
  url "https://github.com/kaiole/mini.git",
      tag:      "v0.2.0",
      revision: "2894a3347fe7fd4964d256bf56aac010aa14e1e6"
  license "MIT"

  depends_on macos: :tahoe

  def install
    system "./build-app", "--disable-sandbox"
    libexec.install "build/mini.app"
    (bin/"mini").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/mini.app"
    SH
  end

  test do
    app = libexec/"mini.app"
    assert_path_exists app/"Contents/Library/LaunchAgents/com.kaiole.mini.login.plist"
    assert_path_exists app/"Contents/Resources/mini.icns"
    plist = app/"Contents/Info.plist"
    version_string = shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{plist}")
    assert_equal version.to_s, version_string.strip
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
