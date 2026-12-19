cask "herdr" do
  version "0.21.1"
  arch arm: "aarch64", intel: "x86_64"
  sha256 arm: "f46e5075b5fd2298257ccbd2feb21c778aa43b45ffa80ad145d7a131c82c8422", intel: "ea1a22fb89459803fb105383bc551f38b839b8e9519627e4aba60fc1d6a6dd41"

  url "https://github.com/f5-sales-demo/herdr/releases/download/v#{version}/herdr-macos-#{arch}.pkg"
  name "Herdr"
  desc "Agent multiplexer for your terminal (f5-sales-demo fork)"
  homepage "https://github.com/f5-sales-demo/herdr"

  pkg "herdr-macos-#{arch}.pkg"

  uninstall pkgutil: "com.f5.herdr"
end
