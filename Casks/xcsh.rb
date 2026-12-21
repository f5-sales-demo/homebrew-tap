cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.27.0"
  sha256 arm:   "4bf34e05f0b663f8aede70085e638e3348b147b709ee1840ec55a2afacd0d8f5",
         intel: "bc524452f917628306da13ae60b2a1039c79819646c5e760a1e03e37a7f4dc68"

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
