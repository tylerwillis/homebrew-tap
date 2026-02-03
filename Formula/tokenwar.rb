class Tokenwar < Formula
  desc "Compare LLM responses side-by-side with TUI display and AI judge scoring"
  homepage "https://github.com/tylerwillis/tokenwar"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/tylerwillis/tokenwar/releases/download/v#{version}/tokenwar-macos-x86_64.tar.gz"
      sha256 "29549845f0777ae432515b02d7cfdda1a498b90d13bac2252b044d3b2affefb2"
    end
    on_arm do
      url "https://github.com/tylerwillis/tokenwar/releases/download/v#{version}/tokenwar-macos-aarch64.tar.gz"
      sha256 "af326ec21fe264f1728a42f6126f55adbde99908d49245ed5821b594813f61ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/tylerwillis/tokenwar/releases/download/v#{version}/tokenwar-linux-x86_64.tar.gz"
      sha256 "7076537121ce69f96c388b65c1302517f7126f6d097a9ac71e37b4a92b6f6321"
    end
  end

  def install
    bin.install "tokenwar"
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
