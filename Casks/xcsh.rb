cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.8.0"
  sha256 arm:   "a0e15f576cb7277248be9a9cd2b1715685af41bbf8b972674daea89ea7fe4c3a",
         intel: "cbf39e0a3baab2a3842eb787650049d686ea98fc01588e34bd44dbb4c9ef271c"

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
