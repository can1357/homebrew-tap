class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261224-045838-b5d5c07/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.14/omp-darwin-arm64"
      sha256 "47c2af460568b8cab892eae098e7580044b381178ff5e7bf6176e1ae2679dc8d"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261224-045838-b5d5c07/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.14/omp-darwin-x64"
      sha256 "0c148e2de214f04cf3396e202ef3ba41c83b348796ce976ac96d07899d71c385"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261224-045838-b5d5c07/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.14/omp-linux-arm64"
      sha256 "443d295404a20375635343310c8d74aa1edb95f807e10b70ff26416da48a2432"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261224-045838-b5d5c07/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.14/omp-linux-x64"
      sha256 "91383cac9bee60ff5c4c8434a4121766828c4b1e2639c5ef4e0a85637c6a725a"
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
