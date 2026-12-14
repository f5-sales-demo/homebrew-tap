cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.6.1"
  sha256 arm:   "0dde4e08b6b4f087b0e7e2c9efac0a3efc4b5019e1732212e1bd6c2428c1d5b0",
         intel: "6d20f3b655eb5efeb613a9d3c00149dedd2e4619856723a549b84bf46342a508"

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
