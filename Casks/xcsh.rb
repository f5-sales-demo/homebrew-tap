cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.23.1"
  sha256 arm:   "3511218d1369542cb79863ec2886ff3d3cc6c85c6a1dda146f6edc9ded00d27c",
         intel: "00c5eb28ee81242109f40e1fc942b1f87927bee6b34d74f327049ee585864386"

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
