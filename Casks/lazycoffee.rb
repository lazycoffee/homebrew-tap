cask "lazycoffee" do
  arch arm: "arm64", intel: "x64"

  version "3.7.0"
  sha256 arm:   "1a1eb2c98f88495236d497ab3f203b22a2f1e4eb91299887afd2aeb36a5ad480",
         intel: "659dc8785c44091932c642291aa6246f4ebd2444de0d18ad1e7db71cc4a4fc2e"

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
