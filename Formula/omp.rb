class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261209-204219-ef465a6/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.10/omp-darwin-arm64"
      sha256 "d958bb3fa8719de2a32f58a62eb5403ac5a05fd77f90eb9dc14cb6d17bfd3539"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261209-204219-ef465a6/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.10/omp-darwin-x64"
      sha256 "1f290e3e1e8193a0ff2abd4f66722a8a6ed5ff11c9e8526a9b3b59680caae17e"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261209-204219-ef465a6/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.10/omp-linux-arm64"
      sha256 "87facb00affa126b7e357272223ad080c835178f7ecdcd5bdd992b379d115bf2"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261209-204219-ef465a6/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.10/omp-linux-x64"
      sha256 "1c96e9e542a88e4aa71af4b4c2c74066956b96b348a951199bbb437f94c41c18"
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
