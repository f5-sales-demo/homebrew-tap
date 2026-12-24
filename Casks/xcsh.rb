cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "27.1.0"
  sha256 arm:   "3622594293680aacf93db79936b86a8d0f53141dae34143e2cd2927eae269a8c",
         intel: "d1ee186f4a5120e5144a72d2d04664e4092a4f2c95462add4a3964e80302d475"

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
