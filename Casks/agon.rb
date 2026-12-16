cask "agon" do
  version "0.1.0"
  sha256 "9449458848d6e0563b27716232785f9326451bcbc250b6f6028725a440a004cf"

  url "https://github.com/sagistiki/agon/releases/download/v#{version}/Agon-#{version}-macos-arm64.zip"
  name "Agon"
  desc "14 native games, co-op Visual Novels, and Bring-Your-Own Flash with an embedded MCP server"
  homepage "https://sagistiki.github.io/agon/"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Agon.app"
  binary "#{appdir}/Agon.app/Contents/MacOS/agon-stdio"

  zap trash: [
    "~/Library/Application Support/agon",
    "~/Library/Preferences/io.github.sagistiki.agon.plist",
  ]
end
