cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.0.2"
  sha256 arm:   "116b1eb41ffdd4dd05be9ebf0679e9f22dcfda23fe3fc5b77a9b7a6f23995d65",
         intel: "eb42f654b69ab88d3e4361fdc58f7824fd9eb8a962d41bcce59801334d36e2df"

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
