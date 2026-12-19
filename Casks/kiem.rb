cask "kiem" do
  version "0.4.3"
  sha256 "cd05a70dc4e8d679963818c681dd8ad6251bd50cd7eb313412a7289b7738b050"

  url "https://github.com/tijs/kiem/releases/download/v#{version}/Kiem-#{version}.dmg"
  name "Kiem"
  desc "Peer-to-peer notes app with a portable Rust core"
  homepage "https://github.com/tijs/kiem"

  depends_on macos: :tahoe

  app "Kiem.app"
  binary "#{appdir}/Kiem.app/Contents/Resources/kiem"
end
