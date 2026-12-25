cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.0.3"
  sha256 arm:   "a4c3b88ead82d2e1512f3e26545e0240f772905f146851f9c69741a657d98de4",
         intel: "2d90fe51c52796c327346546749b4d17ee2c1938c0fd4597fd504e675108f347"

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
