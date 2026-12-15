cask "flexdrum" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:          "a8bd0b07111c22437bf8616bc43c25853c2f000145d8726ad7522f6383189425",
         intel:        "a8bd0b07111c22437bf8616bc43c25853c2f000145d8726ad7522f6383189425",
         arm64_linux:  "40fd872ec61dcc0f570759c603811c7aef3b1ffe4357fb2ff67ea15dd4c26afe",
         x86_64_linux: "405f792fe622398e7a67f1b7038a54d71e0cea82eea104fa9c78596f9f48d402"

  on_macos do
    url "https://github.com/narrowstacks/flexdrum/releases/download/v#{version}/Flexdrum-#{version}-macos.dmg"

    livecheck do
      url "https://github.com/narrowstacks/flexdrum/releases/latest/download/appcast.xml"
      strategy :sparkle, &:short_version
    end

    # Sparkle updates the app in place, so brew upgrade leaves it alone (unless --greedy).
    auto_updates true
    conflicts_with cask: "flexctl"

    app "Flexdrum.app"
    binary "#{appdir}/Flexdrum.app/Contents/MacOS/flexctl"

    zap trash: [
      "~/Library/Application Support/Flexdrum",
      "~/Library/Caches/Flexdrum",
      "~/Library/Preferences/org.flexdrum.app.plist",
    ]
  end
  on_linux do
    # The AppImage has no updater of its own (the app only says when a release is out), so
    # brew upgrade updates it. flexctl comes from its own cask, as the AppImage cannot link it;
    # that cask's caveats give the udev rule.
    url "https://github.com/narrowstacks/flexdrum/releases/download/v#{version}/Flexdrum-#{version}-linux-#{arch}.AppImage"

    livecheck do
      url :url
      strategy :github_latest
    end

    depends_on cask: "narrowstacks/flexdrum/flexctl"

    app_image "Flexdrum-#{version}-linux-#{arch}.AppImage", target: "Flexdrum.AppImage"

    zap trash: [
      "~/.cache/Flexdrum",
      "~/.config/Flexdrum",
    ]
  end

  name "Flexdrum"
  desc "Scanning and film conversion for Flextight scanners"
  homepage "https://github.com/narrowstacks/flexdrum"
end
