cask "massiveeq" do
  version "1.0.5"
  sha256 "06e0d2721ba11bfabf559407ab2c165ccb95d1752c2c7664009224595b7292a2"

  url "https://github.com/massiveadam/massiveeq/releases/download/macos-v#{version}/MassiveEQ-macOS-#{version}.zip"
  name "MassiveEQ"
  desc "System-wide parametric playback equalizer"
  homepage "https://massiveeq.org/"

  livecheck do
    url :url
    regex(/^(?:macos-)?v(\d+\.\d+\.\d+)$/i)
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"]

        version_match = release["tag_name"]&.match(regex)
        next if version_match.nil?

        version = version_match[1]
        available = release.fetch("assets", []).any? do |asset|
          asset["name"] == "MassiveEQ-macOS-#{version}.zip" && asset["state"] == "uploaded"
        end
        version if available
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MassiveEQ.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MassiveEQ.app"]
  end

  zap trash: [
    "~/Library/Application Support/MassiveEQ",
    "~/Library/Caches/org.massiveeq.MassiveEQ",
    "~/Library/Preferences/org.massiveeq.MassiveEQ.plist",
    "~/Library/Saved Application State/org.massiveeq.MassiveEQ.savedState",
  ]

  caveats <<~EOS
    MassiveEQ requires macOS 14.2 or later and is not notarized.
    This cask removes its quarantine flag so it opens without the Gatekeeper prompt.
  EOS
end
