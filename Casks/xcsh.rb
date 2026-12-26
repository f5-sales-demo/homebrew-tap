cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "29.0.0"
  sha256 arm:   "2f0bf368ef67a49df52756f67566d9cfeaecb34ef0bc78e7a16f7b24775f46e3",
         intel: "436246f9eac3efac941d1165e344afd64008b8f024ed2269c41888ec147b11df"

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
