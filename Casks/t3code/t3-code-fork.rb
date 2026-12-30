cask "t3-code-fork" do
  version "0.1.19-burak.9"
  sha256 "0e3faeee9a2e81ec4eb534a72d0ee3f0c056cba9b8c4e889b3679db0f444af26"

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
