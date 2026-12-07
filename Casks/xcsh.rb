cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.5.0"
  sha256 arm:   "115825f81a2a59261822c732fda39ebaa0f281ed29c13288b9f3cc69a7284287",
         intel: "0bc436e4c8bfb11d14b3ff307e178221fa01e27a8717b5e370ada178465b7c57"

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
