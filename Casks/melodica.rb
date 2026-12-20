cask "melodica" do
  arch arm: "AppleSilicon-arm64", intel: "Intel-x86_64"

  version "1.6.1"
  sha256 arm:   "08fb3ab89199e083fe324f6fa6ff9de58dfd644ee5c3d4e2c287a14c0c65b808",
         intel: "6bef2d5bd88a55ff77ce0bad442e9c5406b323f6d67704f933b77cb34836119a"

  url "https://github.com/Yi0027/Melodica/releases/download/v#{version}/Melodica-#{version}-#{arch}.dmg"
  name "Melodica"
  desc "Audio player for macOS with two themes and advanced LRC support"
  homepage "https://github.com/Yi0027/Melodica"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Melodica.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Melodica.app"],
                   must_succeed: false
  end
end
