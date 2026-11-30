class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261130-142522-b28a3d9/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-darwin-arm64"
      sha256 "67b2cce774bd353c4d402a6ea1710ca3050603feeec60c2ac54ad453514bea62"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261130-142522-b28a3d9/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-darwin-x64"
      sha256 "90ae7c792429986fa153ecaa77549f89585862d27cf33c2feb3f63b0d58a0be6"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261130-142522-b28a3d9/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-linux-arm64"
      sha256 "3a4a9be722fcec4831627c53afa1fc69ab18cbe8f3a98b1f3a8b5122425ddec4"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261130-142522-b28a3d9/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.0/omp-linux-x64"
      sha256 "2f1c455f5c29d349608971fbb0f2b188e94868924fd447ef5107ac43209463f5"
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
