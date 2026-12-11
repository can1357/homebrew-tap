class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261211-180140-1260b67/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.1/omp-darwin-arm64"
      sha256 "1aed978fbff8fe8e735f0be59574be14ed9731037dfce09c16c9470ca974401f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261211-180140-1260b67/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.1/omp-darwin-x64"
      sha256 "8e1867dadaf86c2249ef1cf42455726f505d9208ca051396da17418013ac4298"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261211-180140-1260b67/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.1/omp-linux-arm64"
      sha256 "0ef2dd64f3e450be8bd8afaec574779296d7c38abff2cb43c393d434d6332dda"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261211-180140-1260b67/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.1/omp-linux-x64"
      sha256 "c87d455208e2bb0787f5ede29384272aff0b1be833fe303cc53c0d494a893148"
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
