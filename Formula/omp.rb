class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261217-053214-e79d8af/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.1/omp-darwin-arm64"
      sha256 "76f34ddc48efe4e11a209a64fab5ee81e74e7307fe3391da0694637fa9d7d507"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261217-053214-e79d8af/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.1/omp-darwin-x64"
      sha256 "4c4dc1eeacd2513633b47d16b3e56f35b03f645bfc3f0f20cbaf40d1c8015714"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261217-053214-e79d8af/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.1/omp-linux-arm64"
      sha256 "b0a48fe3b18b61249f063d5a53c2fd82c148028a2fd681250c9cef7efaacb942"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261217-053214-e79d8af/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.1/omp-linux-x64"
      sha256 "1089af270361ddbd299e1a0720dc5c428cf237529cc991af968eb3c83f930f1d"
    end
  end

  def install
    bin.install Dir["omp-*"].first => "omp"
    (bin/"omp").chmod 0555
    with_env(HOME: buildpath) do
      generate_completions_from_executable(bin/"omp", "completions", shells: [:bash, :zsh, :fish])
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omp --version")
  end
end
