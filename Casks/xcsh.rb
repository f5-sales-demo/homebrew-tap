cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.24.1"
  sha256 arm:   "3023c764089166b37ddc4a685fe79f194f8e16cc8f03877010c0e9536c9e88cd",
         intel: "5ebc515c7cb56b90dbb46d13142a9615f2ac23bac74c0903851d60c907dd1166"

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
