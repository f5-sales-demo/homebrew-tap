cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.7.1"
  sha256 arm:   "63a36cc5fd265c60caf5fe157417808101c7884e9088ae0b76724420123a60b8",
         intel: "da9c41b5cb7ffde39d1ec8627672ff40aa75db566ac0e975bae5fa492a3dd4bd"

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
