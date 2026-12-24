cask "peeko" do
  version "0.19.0"
  sha256 "6c5e0f12cde71bff2915b6637ff0d8bb91a0f6c4b78b23e32c67e7884a33e899"

  url "https://github.com/dqdq4197/homebrew-tap/releases/download/peeko-#{version}/Peeko-#{version}.zip"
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
