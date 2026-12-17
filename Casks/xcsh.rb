cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.16.0"
  sha256 arm:   "74cd3d715b0a06e06a8fdbb8e1344d1df7862e5563ef52f5955c90bd4cd15972",
         intel: "860a59211b5551c56141174403f9cca1d776275b0a8a5a297ad6f8fb0c4879d7"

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
