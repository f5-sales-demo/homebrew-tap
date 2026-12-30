cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.1.0"
  sha256 arm:   "71c39f55ff40e7811ee076d80121588482516b903e74c9d7481f0cfea563a2fc",
         intel: "af7c3c707ad1dcfa5d56e5bac1e0efa71b42d4d865d5d8265b31732f8d5c2b11"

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
