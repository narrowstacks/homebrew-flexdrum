cask "flexctl" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:          "bb4119e6fe78913b2179ddc5a8820e1a4e6d1574dcf3a7a1316569e212a08d94",
         intel:        "bb4119e6fe78913b2179ddc5a8820e1a4e6d1574dcf3a7a1316569e212a08d94",
         arm64_linux:  "b58a4404fc341b74e38547a4ec349484c248154201db105fc4d5eca45818708a",
         x86_64_linux: "e584fb08cb366728c43852d467dfa2d8d110927c1c411dbda89714e89651d397"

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
