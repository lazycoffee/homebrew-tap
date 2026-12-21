cask "lazycoffee" do
  arch arm: "arm64", intel: "x64"

  version "3.6.0"
  sha256 arm:   "c1421a4ef07c0ea7238df94f3cd531afed70ab3f05a27f678d0dc4184d0be68e",
         intel: "93017c06142a719f737d56645c6e52847662776f5e083d0111cadfb00826c65f"

  url "https://cdn.lazycoffee.com/releases/v#{version}/LazyCoffee-TOTP-macOS-#{arch}.dmg"
  name "LazyCoffee TOTP"
  desc "Zero-knowledge 2FA authenticator, password vault, and AI Agent credential broker"
  homepage "https://www.lazycoffee.com/en"

  livecheck do
    url "https://www.lazycoffee.com/download/info.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :monterey

  app "LazyCoffee TOTP.app"

  zap trash: [
    "~/Library/Application Support/com.lazycoffee.totp",
    "~/Library/Caches/com.lazycoffee.totp",
    "~/Library/Preferences/com.lazycoffee.totp.plist",
    "~/Library/Saved Application State/com.lazycoffee.totp.savedState",
  ]
end
