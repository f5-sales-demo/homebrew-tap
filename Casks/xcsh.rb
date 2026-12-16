cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.10.2"
  sha256 arm:   "c109d2e74f2985d0423157dcaf567fe3d689ef35529fdae148033455bfabfb3f",
         intel: "f3b96665ea2b19b96b008d94f233bb52794f54fa0a9356db7dc5a35bff3c792c"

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
