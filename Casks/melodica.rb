cask "melodica" do
  arch arm: "AppleSilicon-arm64", intel: "Intel-x86_64"

  version "1.6.0"
  sha256 arm:   "e83eecec62f58b45ac371ed44cdbbf48fceaf1f22ba61ffd9ae35c3f72a76bc0",
         intel: "70054adda324afe823ebfd65acb5ce504e862bd05f425727da2e5c554115c933"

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
