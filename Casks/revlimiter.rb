cask "revlimiter" do
  version "1.1.0"
  sha256 "b33967f42650e0c5fbd18cf51a5762ddc2b6a9086a1d6a725dd9fc61ec76fbdc"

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
