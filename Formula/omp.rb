class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261223-015835-6259f67/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.11/omp-darwin-arm64"
      sha256 "f45be173800c2532ede4e2a087c231743b40756c1541b226c3621aac34f8a649"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261223-015835-6259f67/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.11/omp-darwin-x64"
      sha256 "da6f2afbcc654a9e5a1452d375295122110245aa344beddf1f6288ed403cc988"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261223-015835-6259f67/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.11/omp-linux-arm64"
      sha256 "43be50d7614ed50e2cd9f8f8056d26980ec02d0e6836a4aadcf23fa6d7d7b03f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261223-015835-6259f67/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.11/omp-linux-x64"
      sha256 "9cd33b371410ebbffb362b85fe7243161371a7c3810ce663a2216bc57e8e1936"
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
