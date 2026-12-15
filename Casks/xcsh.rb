cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.10.1"
  sha256 arm:   "69bc5e6b15104107bd4052b2b19c4ce3152f1226c81210c48186db7efde3022c",
         intel: "c38042be881b05acbba19488f36545ea05b65d476d33e1b62f6eb8568c34e41d"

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
