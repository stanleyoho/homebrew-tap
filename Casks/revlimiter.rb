cask "revlimiter" do
  version "1.2.0"
  sha256 "d06cd04201f7f07cf0b504dd78c45c157d68c9d3db31f98fbf9a4158ac17beea"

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
