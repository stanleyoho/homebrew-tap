cask "revlimiter" do
  version "1.3.0"
  sha256 "80e50d8fe898fdfb926e0713954029f58106b59eae0fb4ff2beb97d8dd0e7fc7"

  url "https://github.com/stanleyoho/revlimiter/releases/download/v#{version}/Revlimiter-#{version}.dmg"
  name "Revlimiter"
  desc "Menu bar usage tracker for AI coding assistants"
  homepage "https://github.com/stanleyoho/revlimiter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Revlimiter.app"

  uninstall quit: "io.github.stanleyoho.revlimiter"

  zap trash: [
    "~/Library/Application Support/Revlimiter",
    "~/Library/Preferences/io.github.stanleyoho.revlimiter.plist",
  ]

  caveats <<~EOS
    Revlimiter is not notarized. Follow the first launch instructions:
      https://github.com/stanleyoho/revlimiter#first-launch
  EOS
end
