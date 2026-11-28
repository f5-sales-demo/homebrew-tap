cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.2.5"
  sha256 arm:   "911a3109ee9c6c0dab758619aa4e4c71ca6563b2940071e1e55737bfe567facc",
         intel: "13e9e7b61d7da2070f17f1e1a71d63c0458e5c397628a45925aed4e7df4eaa1d"

  url "https://github.com/f5-sales-demo/xcsh/releases/download/v#{version}/xcsh-darwin-#{arch}.dmg"
  name "xcsh"
  desc "AI coding agent for the terminal"
  homepage "https://github.com/f5-sales-demo/xcsh"

  executable_path = "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}"

  binary executable_path, target: "xcsh"

  postflight_steps do
    run executable_path, args: ["chrome", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
    run executable_path, args: ["office", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
  end
end
