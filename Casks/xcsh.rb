cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.6.1"
  sha256 arm:   "a2240553fda97a46952c6cba6f730ea03d90c09a05cc13960b7a9c69f169e8de",
         intel: "aa675b45f1b4d7f264354ff866d0d317ecb182f6ba59b1eb401e2dab6b53ace4"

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
