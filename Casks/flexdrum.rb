cask "flexdrum" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:          "94bbd63da59ac65374dd4d3e62535a660ae5e3410a812e4525550b34a0563fb4",
         intel:        "94bbd63da59ac65374dd4d3e62535a660ae5e3410a812e4525550b34a0563fb4",
         arm64_linux:  "f185465e0a182520746a8c2d3769502a41a477379409f20ae0d00c982b1aef57",
         x86_64_linux: "b1131dbe0996c6b9948615d73b843beefdf006a62cab2fa1b5d0e645dd47ba65"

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
