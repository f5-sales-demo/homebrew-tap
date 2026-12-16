cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.12.0"
  sha256 arm:   "ed2c407824226ac83ec8af2a32d7b3ee24e43c836f1cd73ea0fcaa67ac8c649b",
         intel: "7ceb0b492bbecc7dbd08eb702f8083463d3417030de701e906946a355ad5bbc4"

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
