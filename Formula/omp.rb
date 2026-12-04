class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261204-015056-95ebe3e/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.3/omp-darwin-arm64"
      sha256 "a2ed6dedfee33a6d35e56218eeca05f23c226658d6f6da0356ee13a56eaae7be"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261204-015056-95ebe3e/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.3/omp-darwin-x64"
      sha256 "de65650ec0e09dac9d0f5ec048da5a5f3e87ce9fb1f3883f50cc8ae7cb73b9d6"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261204-015056-95ebe3e/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.3/omp-linux-arm64"
      sha256 "dde2d414abe6c126945ad2d8fe7c453563f672eeef2b6c837d8af0f8655a4a5c"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261204-015056-95ebe3e/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.3/omp-linux-x64"
      sha256 "ea713a087e5627cc4aecfba4385e6a47c8f428df85cf1ba61a8ec103e2f7388d"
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
