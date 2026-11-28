cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.2.4"
  sha256 arm:   "b067f0f24dd8f059fc3e521f2802d31d074e0405f0b85afe831b211c3701019a",
         intel: "59a6f4282a498354aaf48dfa2e14e925bff7fe934d428bf5d304f293a310d2d3"

  url "https://github.com/f5-sales-demo/xcsh/releases/download/v#{version}/xcsh-darwin-#{arch}.dmg"
  name "xcsh"
  desc "AI coding agent for the terminal"
  homepage "https://github.com/f5-sales-demo/xcsh"

  binary "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}", target: "xcsh"

  postflight_steps do
    run "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}", args: ["chrome", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
    run "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}", args: ["office", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
  end
end
