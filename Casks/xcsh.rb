cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.0.1"
  sha256 arm:   "605234c77f52e7e250af232d3ba4549b731bf623035113fffd86acb1c231c5ec",
         intel: "2108b9f85c6c36f68a69dcf3a98589f42db13f46cc9602563bda06015321b28e"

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
