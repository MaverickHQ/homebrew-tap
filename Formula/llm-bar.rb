# llm-bar's Homebrew formula, for the tap MaverickHQ/homebrew-tap:
#   brew install maverickhq/tap/llm-bar
#   llm-bar setup
#
# The release workflow writes it from contrib/homebrew/llm-bar.rb.tmpl in
# github.com/MaverickHQ/llm-bar (`tools/release/formula`), pinned to the
# archive and the bottle that release built and published; the owner copies it
# to the tap. Edit the template there, not this file.
class LlmBar < Formula
  desc "LLM pager kit for a 640x172 ESP32-S3 bar, with travel-bar, a bus pager"
  homepage "https://github.com/MaverickHQ/llm-bar"
  url "https://github.com/MaverickHQ/llm-bar/releases/download/v1.0.0-rc.2/llm-bar-1.0.0-rc.2-darwin-arm64.tar.gz"
  sha256 "2f606e2af9a3dd1f95c52d5f7e8d2e5530f656be759fe95035b46343913a4300"
  version "1.0.0-rc.2"
  # llm-bar's own licence. The archive's licenses/ and THIRD_PARTY.md hold the
  # third-party software's, libssh's LGPL-2.1 among them; the release carries
  # libssh's source.
  license "Apache-2.0"

  # Built by the release workflow on macOS 15 (Sequoia), Apple Silicon, and
  # published with the release, so brew install needs no Command Line Tools.
  bottle do
    root_url "https://github.com/MaverickHQ/llm-bar/releases/download/v1.0.0-rc.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "79e0f694725ad600d3ede1ccc289e356274381c7c3320510719c8b3d182d9586"
  end

  # llm-bar is built for macOS on Apple Silicon only.
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/llm-bar"
    # The app, its tested models, and the firmware's images with ESP Web
    # Tools' manifest, which the setup page flashes: llm-bar finds them at
    # ../share/llm-bar from its own executable.
    share.install "share/llm-bar"
    doc.install "THIRD_PARTY.md", "licenses"
  end

  def caveats
    <<~EOS
      Set up the bar with its setup page, in Chrome or Edge:
        llm-bar setup
      It flashes the bar over USB, joins it to your Wi-Fi, pairs it, and saves
      your stops. To run llm-bar serve at login, use Homebrew's service:
        brew services start llm-bar
      (the setup page's Run at login says the same for a Homebrew install).
    EOS
  end

  # brew services start llm-bar: llm-bar serve at login, restarted if it
  # fails, left stopped when it exits cleanly.
  service do
    run [opt_bin/"llm-bar", "serve"]
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/llm-bar.log"
    error_log_path var/"log/llm-bar.log"
  end

  # llm-bar says its release's version: a release candidate's firmware can't
  # carry the -rc suffix, so neither does llm-bar --version.
  test do
    assert_match "llm-bar 1.0.0", shell_output("#{bin}/llm-bar --version")
  end
end
