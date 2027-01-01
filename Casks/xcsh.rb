cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.6.1"
  sha256 arm:   "77a1cce447ed23c1beaa3a03b5f439fc453fc0b72e5f5bff1dc9ba12602451be",
         intel: "1060c2d1b5247cf8f5bdeb0cba3031dec8ce3648039f85f1a1966491094379e7"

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
