class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261214-071403-5ab17fa/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.1/omp-darwin-arm64"
      sha256 "3c29857a594fd5ebbc56520ca95e6d3ee6f2265733b3d557706e7f19e047a190"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261214-071403-5ab17fa/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.1/omp-darwin-x64"
      sha256 "208a6abe1962e86157afaf136c40056ae4053bbe8b7231c316eee1552c3c6f3e"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261214-071403-5ab17fa/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.1/omp-linux-arm64"
      sha256 "c0c5c4c24bbfb9134e600f4514e52ed91bd5e86d2f45cb225aeac5272dc544a7"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261214-071403-5ab17fa/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.1/omp-linux-x64"
      sha256 "ce184ced5af38482d20be7ae5dabe8080ef175e30c1befe7cd6667887bd255a3"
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
