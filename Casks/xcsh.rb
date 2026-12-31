cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.3.1"
  sha256 arm:   "955a9913a8800a488f43e85f64e56d789e82d294a1345d4f3b5e34b0de1154f4",
         intel: "03a3f6a88b620157f9118389e0d08a7ef420f4a4f7ab77d0215d19cec863029a"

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
