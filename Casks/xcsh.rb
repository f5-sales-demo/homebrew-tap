cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "34.0.2"
  sha256 arm:   "cda8350aa54d66618077d4f1fd875c28ca620deb16211c25ef783ac8fe344daf",
         intel: "ee9ab0db92a28dd37b70188c0be62369989905bb8ff2b35295ccbc19a6b3048a"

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
