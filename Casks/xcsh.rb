cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "34.0.0"
  sha256 arm:   "c980149da316916ef0834ca7361d38da60988181b829be4f6d12e5a8b5c1251f",
         intel: "b31ea44b0e67ff74db3d2313e4d8a7556308b9196b34294ba707c106f75c599f"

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
