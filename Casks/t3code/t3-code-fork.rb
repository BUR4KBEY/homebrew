cask "t3-code-fork" do
  version "0.1.19-burak.11"
  sha256 "9bcd56a33b9acd6b738ff1f7cebbe0a3648ad76106080c42cad4d88cdc5b11dc"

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
