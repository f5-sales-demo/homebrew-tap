cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.0.4"
  sha256 arm:   "f18168fc637916b8a3c96b0628beab449dcb9491a208615e95f73664acc8ec60",
         intel: "4a36f2834069f9f965280efeacfd94d42d506f4e1c5de58a647e9f21f61dd0a6"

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
