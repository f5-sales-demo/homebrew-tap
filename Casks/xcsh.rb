cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "34.0.1"
  sha256 arm:   "a4ef9d89073a6d2d063ded449e014e340e96a88555adea9b4dc65739df004fbb",
         intel: "db1ac4a1cada4988be44c020df7c33c7be03c1db56302c7193efc8201cb9a0a2"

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
