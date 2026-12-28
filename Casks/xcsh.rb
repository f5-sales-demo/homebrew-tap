cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "31.2.0"
  sha256 arm:   "af495d0f44249c1165dd2f0f0b9100600ae43e5a6bd3a69835c8702710d22eff",
         intel: "8875d11dbbd2baa8437e51454f367123e3e4c76ba7cb035498484872a294e9e7"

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
