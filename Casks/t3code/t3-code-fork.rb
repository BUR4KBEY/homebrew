cask "t3-code-fork" do
  version "0.1.19-burak.7"
  sha256 "46b33a2c01ffc78c79fb72c2803bec633f9a7afb811f77c02aea90013c749192"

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
