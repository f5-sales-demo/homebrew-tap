cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.11.0"
  sha256 arm:   "ce4b4206cfd484db04742725b38f44dc9a9f9685f82bcfa6ba21fe75acc99e5a",
         intel: "d3954bcf462b9325a226ad13b7c43884a01759711f7332d587dcd4418f255cbf"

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
