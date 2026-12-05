class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261205-200942-0c82983/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.5/omp-darwin-arm64"
      sha256 "4b3d1e655a218a5463fcb8f3edefb4a68b3373caac4882bae3798fce4503ac6d"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261205-200942-0c82983/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.5/omp-darwin-x64"
      sha256 "b5d969d704fcb4864db8847020110031bd07c1989452a7d9f99b7ffdbe6549c1"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261205-200942-0c82983/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.5/omp-linux-arm64"
      sha256 "36a160d63a9409cc2d255355d66e120918f33db7246183e7d302312260db85dd"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261205-200942-0c82983/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.5/omp-linux-x64"
      sha256 "2c43c6c31b363462bd03127f29a9ae6a855d9ebb678680f076b34dfd253bb7f0"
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
