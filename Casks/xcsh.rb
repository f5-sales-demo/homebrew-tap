cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.29.0"
  sha256 arm:   "69b14611df49b9ea28a215a25281c61a55801b49ebd4572223f886f3b6e8de3a",
         intel: "5d7f6d7b73ecc3561a2fcd4d2d1fd4c70d4310088782b5ebd2d7600160e719ef"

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
