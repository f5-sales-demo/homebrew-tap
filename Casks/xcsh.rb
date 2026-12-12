cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.12.1"
  sha256 arm:   "9d3b173e4a22976eb56f66972f6061c56f47c034f26f19e9920985c4db6d3b8f",
         intel: "670b7d673bd09e8971de0b68de98d6ecc13b8e8602acdcc19aadd17a2fee4def"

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
