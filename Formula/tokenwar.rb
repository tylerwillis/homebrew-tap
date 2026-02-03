class Tokenwar < Formula
  desc "Compare LLM responses side-by-side with TUI display and AI judge scoring"
  homepage "https://github.com/tylerwillis/tokenwar"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/tylerwillis/tokenwar/releases/download/v#{version}/tokenwar-macos-x86_64.tar.gz"
      # sha256 will be updated after first release
      sha256 "PLACEHOLDER"
    end
    on_arm do
      url "https://github.com/tylerwillis/tokenwar/releases/download/v#{version}/tokenwar-macos-aarch64.tar.gz"
      # sha256 will be updated after first release
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tylerwillis/tokenwar/releases/download/v#{version}/tokenwar-linux-x86_64.tar.gz"
      # sha256 will be updated after first release
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "tokenwar"
    # Create 'tw' alias
    bin.install_symlink "tokenwar" => "tw"
  end

  def caveats
    <<~EOS
      TokenWar requires a configuration file. Create one at:
        ~/.config/tokenwar/tokenwar.toml

      Example config:
        base_url = "https://openrouter.ai/api/v1"
        api_key = "your-api-key"
        judge_model = "anthropic/claude-3.5-sonnet"

        [[models]]
        name = "claude-3.5-sonnet"
        model = "anthropic/claude-3.5-sonnet"

        [[models]]
        name = "gpt-4o"
        model = "openai/gpt-4o"
    EOS
  end

  test do
    assert_match "tokenwar", shell_output("#{bin}/tokenwar --version")
  end
end
