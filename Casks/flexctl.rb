cask "flexctl" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:          "e7eb150eb218fd9591ccaa7a729fe27ff097d57d3d40c4df37bb2baa1e15383d",
         intel:        "e7eb150eb218fd9591ccaa7a729fe27ff097d57d3d40c4df37bb2baa1e15383d",
         arm64_linux:  "d849fef76f6a48e4b62e25a636d769fb63c2cee7f74692d3d3c20852c046ea87",
         x86_64_linux: "6a5fe0488fcb26bf4f285f71e51488d3432e4799fa8ae581d181f3f16f70a9fd"

  on_macos do
    url "https://github.com/narrowstacks/flexdrum/releases/download/v#{version}/flexctl-#{version}-macos.zip"

    # Flexdrum.app carries flexctl too and links it.
    conflicts_with cask: "flexdrum"

    zap trash: "~/Library/Application Support/Flexdrum"
  end
  on_linux do
    url "https://github.com/narrowstacks/flexdrum/releases/download/v#{version}/flexctl-#{version}-linux-#{arch}.zip"

    zap trash: "~/.config/Flexdrum"

    caveats <<~EOS
      To reach a scanner on this computer without root, install the udev rule:
        sudo curl -fsSL -o /etc/udev/rules.d/60-flexdrum.rules \\
          https://raw.githubusercontent.com/narrowstacks/flexdrum/v#{version}/packaging/linux/60-flexdrum.rules
        sudo udevadm control --reload && sudo udevadm trigger
    EOS
  end

  name "flexctl"
  desc "Command-line scanning and conversion for Flextight scanners"
  homepage "https://github.com/narrowstacks/flexdrum"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "flexctl"
end
