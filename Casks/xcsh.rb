cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "34.1.0"
  sha256 arm:   "cc8fd0072a4bd1a08942a65790a8893af8c2af45b48950764e2e89a1134223b4",
         intel: "47f3646494a6a9b56c9b286bb1035115d8dd85d9a6864692acb7e9af13e559ad"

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
