cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.4.0"
  sha256 arm:   "dcd5000dbc2a4b0b0c05bff4cd59087c363e61618c903d24501446d5f61e1d65",
         intel: "fc63851f717dedae7d9f13c6915490cea36ffa5f1ad560c2d11f302aa87dfe6d"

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
