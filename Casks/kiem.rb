cask "kiem" do
  version "0.4.4"
  sha256 "28293b7e5314a8e08a28baf698faafb70506a3c9699f45a0fdcbdf076a17bdda"

  url "https://github.com/tijs/kiem/releases/download/v#{version}/Kiem-#{version}.dmg"
  name "Kiem"
  desc "Peer-to-peer notes app with a portable Rust core"
  homepage "https://github.com/tijs/kiem"

  depends_on macos: :tahoe

  app "Kiem.app"
  binary "#{appdir}/Kiem.app/Contents/Resources/kiem"
end
