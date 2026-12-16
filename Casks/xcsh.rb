cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.13.1"
  sha256 arm:   "fc611b50c467756a2d54b4c50830afa4aaad162a08a7c779069acdc415712ff3",
         intel: "6abeb67fd5e29bcaa27e8bf23adc0031a082a263bedb9ab5a939954459d569ef"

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
