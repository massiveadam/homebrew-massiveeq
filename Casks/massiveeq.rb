cask "massiveeq" do
  version "1.0.0"
  sha256 "a96f380eca3cd714c8539cf432b8891e0fe1562e63628dcdeabf117fb7d71fce"

  url "https://github.com/massiveadam/massiveeq/releases/download/macos-v#{version}/MassiveEQ-macOS-#{version}.zip"
  name "MassiveEQ"
  desc "System-wide parametric playback equalizer"
  homepage "https://massiveeq.org/"

  livecheck do
    url :stable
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

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MassiveEQ.app"]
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
