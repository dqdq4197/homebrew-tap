cask "peeko" do
  version "0.16.0"
  sha256 "99505aa4890c5eef0ed08811afe51cf354bedc76acbec6051de98d9596133702"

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
