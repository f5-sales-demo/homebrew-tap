cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.2.6"
  sha256 arm:   "248fa00f337810b489d31ffdb77f08f5493c59fc8d1d5864070cf5deebfaaf21",
         intel: "563a1177bcfc29ad8f5d05ea6960f31478785aa157642faca8c00468f8185e35"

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
