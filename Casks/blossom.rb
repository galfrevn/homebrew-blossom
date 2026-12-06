cask "blossom" do
  version "0.1.0"
  sha256 "05ba1f6f7efe8bf98e8ad8cadddf635687634c1c3dd0fde37f62b06acbdde110"

  url "https://github.com/galfrevn/blossom/releases/download/v#{version}/Blossom-#{version}.zip"
  name "Blossom"
  desc "Control center for AI coding agents in the notch"
  homepage "https://github.com/galfrevn/blossom"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Blossom.app"

  uninstall quit: "dev.blossom.macos"

  zap trash: [
    "~/Library/Application Support/Blossom",
    "~/Library/Caches/dev.blossom.macos",
    "~/Library/HTTPStorages/dev.blossom.macos",
    "~/Library/Preferences/dev.blossom.macos.plist",
  ]

  caveats <<~EOS
    brew uninstall removes only the app. To take out the hooks Blossom wrote into
    the configuration of your agents, its data and its tokens, quit Blossom and run
    this before uninstalling:
      /Applications/Blossom.app/Contents/MacOS/Blossom --uninstall
  EOS
end
