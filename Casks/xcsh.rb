cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.0.1"
  sha256 arm:   "cda4c606879e5b39e41aa5408a047adc9e36ea42bc854d95dc8f1668b1e3b796",
         intel: "7f2d94f04c91f2dcb28054b65b25718b5cd2f2ab25486dbc7aaf789b51eb7f82"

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
