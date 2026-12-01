class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261201-184127-4d358eb/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.1/omp-darwin-arm64"
      sha256 "c8539978d3e7d82889252b170f1605b2ad1003315690a8c3568d1337958a1413"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261201-184127-4d358eb/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.1/omp-darwin-x64"
      sha256 "b65c683a646088b3697905fd65ebc0175b4ec662b6e35b88518a45bfe2177e92"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261201-184127-4d358eb/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.1/omp-linux-arm64"
      sha256 "6bedfa2586156e7afdea5885c994b4f46e9b60369cb044c67d7bdca8e36af320"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261201-184127-4d358eb/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.1/omp-linux-x64"
      sha256 "475506912c5973958ceafb8ccfb1a52ef0208a46eb37daf74b726d7faad0a9cc"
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
