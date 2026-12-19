cask "herdr" do
  version "0.22.0"
  arch arm: "aarch64", intel: "x86_64"
  sha256 arm: "309cefecdb640502856e8f54486a5d388defb4449338967118b89f8a195ec70c", intel: "7f59bfbfccfa6f3b56ed470f9db9951730cab4c7c9c8b1dd0edf1d4d83a666a0"

  url "https://github.com/f5-sales-demo/herdr/releases/download/v#{version}/herdr-macos-#{arch}.pkg"
  name "Herdr"
  desc "Agent multiplexer for your terminal (f5-sales-demo fork)"
  homepage "https://github.com/f5-sales-demo/herdr"

  pkg "herdr-macos-#{arch}.pkg"

  uninstall pkgutil: "com.f5.herdr"
end
