cask "fil" do
  version "0.7.0"
  sha256 "703d02c4643f1be19b5f492327b1131b568bdcd5f118250a2ae0c0ba29f7afd6"

  url "https://github.com/productdevbook/fil/releases/download/v#{version}/Fil-#{version}-arm64.zip"
  name "Fil"
  desc "Fast disk scanner and cleaner"
  homepage "https://github.com/productdevbook/fil"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Fil.app"
  binary "#{appdir}/Fil.app/Contents/Helpers/fil"
  manpage "#{appdir}/Fil.app/Contents/Resources/man/fil.1"
  bash_completion "#{appdir}/Fil.app/Contents/Resources/completions/fil.bash"
  zsh_completion "#{appdir}/Fil.app/Contents/Resources/completions/_fil"
  fish_completion "#{appdir}/Fil.app/Contents/Resources/completions/fil.fish"

  zap trash: [
    "~/Library/Caches/com.vucod.Fil/snapshots",
    "~/Library/Preferences/com.productdevbook.fil.plist",
    "~/Library/Saved Application State/com.productdevbook.fil.savedState",
  ]
end
