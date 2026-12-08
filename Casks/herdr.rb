cask "herdr" do
  version "0.21.0"
  arch arm: "aarch64", intel: "x86_64"
  sha256 arm: "889bf104956f808a701e7dd668ffbf18a13dce3ed6f0c2d85452bb412129528f", intel: "b2e67ffc8c767f12687e8c525876af38d2bff4c886f18d9e5a63d205882a8df1"

  url "https://github.com/f5-sales-demo/herdr/releases/download/v#{version}/herdr-macos-#{arch}.pkg"
  name "Herdr"
  desc "Agent multiplexer for your terminal (f5-sales-demo fork)"
  homepage "https://github.com/f5-sales-demo/herdr"

  pkg "herdr-macos-#{arch}.pkg"

  uninstall pkgutil: "com.f5.herdr"
end
