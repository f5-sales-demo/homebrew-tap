cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "34.2.0"
  sha256 arm:   "61e1459c63c677362a1436a1e20a871b0bd5e0d8f2a0a2ac69226fae4e45ace1",
         intel: "e7c4f72153f598c64fbee01455bf329e0a72855311728d75cd8e662e9231c8f9"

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
