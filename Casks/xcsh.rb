cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.3.3"
  sha256 arm:   "576bc0f4d8036ede7ea75f91008f0135754ae8ba1b903958260de4c7fda5fec4",
         intel: "67bcc943cdbe97261e0fe36bd005621387aea22957248e0fed25ac515a316d0b"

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
