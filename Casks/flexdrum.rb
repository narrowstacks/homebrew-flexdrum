cask "flexdrum" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:          "e35c8c58901cc6241321bbceaa236beb8fcaeefa8f5379d75554c76bb67553df",
         intel:        "e35c8c58901cc6241321bbceaa236beb8fcaeefa8f5379d75554c76bb67553df",
         arm64_linux:  "9fc3f1f8aea1cbbcfdb4f4af9bc06096fcd69491638e7a2129589bc756f0adfa",
         x86_64_linux: "711fc376430980d64e7d8695f4d33aa25029e11294c2697be3c3faa9a711aacf"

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
