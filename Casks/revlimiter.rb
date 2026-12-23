cask "revlimiter" do
  version "1.0.0"
  sha256 "11c67b61d9bf6d29e6f911af3498e4338aa4a7e2b9046c10a9410343e1566d8b"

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
