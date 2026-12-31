cask "lazycoffee" do
  arch arm: "arm64", intel: "x64"

  version "3.9.2"
  sha256 arm:   "8e93ecac8c7882d5e30b2bb92803b853ad241ea9f5ab2bb76f16380fc45dc8f0",
         intel: "46d23e2c0410ecf2f2cafc28393a823c6ac24f1c3583d3afe153de0cf8b9352c"

  url "https://cdn.lazycoffee.com/releases/v#{version}/LazyCoffee-macOS-#{arch}.dmg"
  name "LazyCoffee"
  desc "Password, passkey and 2FA code manager"
  homepage "https://www.lazycoffee.com/en"

  livecheck do
    url "https://www.lazycoffee.com/download/info.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :monterey

  app "LazyCoffee.app"

  zap trash: [
    "~/Library/Application Support/com.lazycoffee.totp",
    "~/Library/Caches/com.lazycoffee.totp",
    "~/Library/Preferences/com.lazycoffee.totp.plist",
    "~/Library/Saved Application State/com.lazycoffee.totp.savedState",
  ]
end
