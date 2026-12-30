cask "t3-code-fork" do
  version "0.1.19-burak.8"
  sha256 "b0b17f4b9827961121467239d6e10ba7e02f4a144cfa847534102a1dd2948bb6"

  url "https://github.com/BUR4KBEY/t3code/releases/download/v#{version}/T3-Code-#{version}-arm64.dmg"
  name "T3 Code (BUR4KBEY fork)"
  desc "Unofficial fork of the T3 Code GUI for coding agents"
  homepage "https://github.com/BUR4KBEY/t3code"

  conflicts_with cask: "t3-code"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "T3 Code (Beta).app"

  # The app is not notarized, so Gatekeeper blocks it while it is quarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/T3 Code (Beta).app"]
  end
end
