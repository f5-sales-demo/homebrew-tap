cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "32.0.3"
  sha256 arm:   "af167f01cb91ca9881c8ca0fa21d50778a9791acced5cdeb7650272dfb19c1f6",
         intel: "0b78a99fe2c93d55f8cd9c501106c2aa5fd2474ba89bce027196291456752ae0"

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
