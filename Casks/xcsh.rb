cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.3.0"
  sha256 arm:   "d774b7d87a18c5594ea5c402720966dcdf9cb5c2212a63d73eb6f3f0b249f59a",
         intel: "8c20e8771df2b4e9fbc69e1768661833fba9ae2c91cbaaf7ed5885eed80f0994"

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
