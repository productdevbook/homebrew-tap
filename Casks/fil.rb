cask "fil" do
  version "0.7.1"
  sha256 "91e467f3ccaf266d66e622be1aa29dfa67cd92e0a407eace5d149f33eeb8dff9"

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
