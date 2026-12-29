class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261229-222950-b07ddb6/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.0/omp-darwin-arm64"
      sha256 "6e0f56d78081aedd269e9fe80fa2e21b8729c9a175b21eba3071db4ff8c451eb"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261229-222950-b07ddb6/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.0/omp-darwin-x64"
      sha256 "08ec2dd629020529fc50014edf8bd663bd8c37272c1a91986c1b8a5cec4bea01"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261229-222950-b07ddb6/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.0/omp-linux-arm64"
      sha256 "7fddf0afd244832e5320b4007c00464dd5648f1b217579058163006ec5548524"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261229-222950-b07ddb6/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.0/omp-linux-x64"
      sha256 "567e8faef49761125e8ac6e0e6c02b299c2ca38d9d696f151d130da4d577d142"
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
