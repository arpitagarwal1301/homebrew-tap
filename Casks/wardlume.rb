cask "wardlume" do
  version "2.0.0"
  sha256 "4ac1d565af41e18fe9b9f0d1355ca184c4feecc01ef0de89c9eaf902aae5fe90"

  url "https://github.com/arpitagarwal1301/wardlume/releases/download/v#{version}/Wardlume-#{version}.pkg"
  name "Wardlume"
  desc "Lock input behind a glass shield while your AI agents keep working"
  homepage "https://github.com/arpitagarwal1301/wardlume"

  # Homebrew is no longer supported: Wardlume installs from its website and updates itself.
  disable! date: "2026-12-12", because: "is now installed from https://wardlume.shipronin.com/download and updates itself"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe
  depends_on arch: :arm64

  pkg "Wardlume-#{version}.pkg"

  uninstall pkgutil: "com.agarwal.wardlume.Wardlume"

  zap trash: [
    "~/Library/Application Support/Wardlume",
    "~/Library/Containers/com.agarwal.wardlume.Wardlume",
  ]
end
