cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "27.0.0"
  sha256 arm:   "b54e0690f196ccd561e3fa6c41b038fdb23f8dd9dad9b97be94dab58f41ef743",
         intel: "fcc89367d9343ee770e6692c79f11bb2288606ddcbf2e696888e2f1ffbef9ad7"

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
