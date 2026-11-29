class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261129-003145-828ffec/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.3.0/omp-darwin-arm64"
      sha256 "4272ebfb50198999c5dce3789f431d680d7be53ca782abe3d08da8e186366d83"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261129-003145-828ffec/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.3.0/omp-darwin-x64"
      sha256 "5ff95f2bda3798c1c2e341f2b201ca9d5a87a9a7b4085adfdad1c9a3b959301d"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261129-003145-828ffec/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.3.0/omp-linux-arm64"
      sha256 "4cd48a025a55673ea93d9d041697eed52d8805822a856b50b8e7d0261ed8a7a5"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261129-003145-828ffec/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.3.0/omp-linux-x64"
      sha256 "426c08121237d300912ae86359bc3d5c56feb52e0b8b2159d7ec782468faed96"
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
