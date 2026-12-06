class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261206-202622-b9b6b55/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.7/omp-darwin-arm64"
      sha256 "66e1c2ce221826f0b684eb4e4e1c412eac119de7da5b6541c296450d63b18fa9"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261206-202622-b9b6b55/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.7/omp-darwin-x64"
      sha256 "ee18f7a2b37424d59efc1092eed14e2fdefe03197cb20df277ea0082f3c4684c"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261206-202622-b9b6b55/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.7/omp-linux-arm64"
      sha256 "494bce0722a53ebf7e48e16c6adc0c86740b598cafb3a7e90fd1898e4b11af14"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261206-202622-b9b6b55/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.7/omp-linux-x64"
      sha256 "74587bb885e02a175dd1b1764673ec3b7b4ae3eaefd157fdfb1caed672d57276"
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
