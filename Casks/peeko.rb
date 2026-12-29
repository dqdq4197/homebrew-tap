cask "peeko" do
  version "0.27.0"
  sha256 "40f2095f47b327c4ad2a48eb73b51068ffa664eeec05b7e0d91a32fb9520a3d0"

  url "https://github.com/dqdq4197/peeko/releases/download/v#{version}/Peeko-#{version}.zip"
  name "Peeko"
  desc "Menu bar screen capture, recording and annotation app"
  homepage "https://github.com/dqdq4197/peeko"

  depends_on macos: :sonoma

  app "Peeko.app"

  uninstall quit: "io.github.dqdq4197.peeko"

  # The capture library stays in ~/Library/Application Support/Peeko on purpose.
  zap trash: "~/Library/Preferences/io.github.dqdq4197.peeko.plist"

  caveats <<~EOS
    Allow Peeko in System Settings > Privacy & Security > Screen Recording,
    then reopen it.
  EOS
end
