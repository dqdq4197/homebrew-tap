cask "peeko" do
  version "0.26.0"
  sha256 "1ed7a27a2507d9c57f5b4e746c9f5b81e63d58318dfa7149a7589f9f8782da66"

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
