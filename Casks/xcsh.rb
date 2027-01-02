cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "36.0.1"
  sha256 arm:   "448a8aa81e70657ec21684798952deb28418b4b8c6271e802805de239c60ab3f",
         intel: "531eaf2eeb86a633c4bc8ea01637c60a5c281567ca9373757b06fa9d90cd0fbb"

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
