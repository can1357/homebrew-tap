class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261208-032528-67e3ac1/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.9/omp-darwin-arm64"
      sha256 "ed141c10212420d54b5648db8aa6464c6e45784be8e773cace2f6db6299a2682"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261208-032528-67e3ac1/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.9/omp-darwin-x64"
      sha256 "52d2b2e6d6783ab2e68f829068b47ea60c428c17bd551c698ea3ae67924d5f82"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261208-032528-67e3ac1/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.9/omp-linux-arm64"
      sha256 "3a7e970e4e258cf9cf2e8e0dcef7551aa1bda78525cbdbd6b04600dc8597af2a"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261208-032528-67e3ac1/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.9/omp-linux-x64"
      sha256 "c75620e4733fb5d49cb2d0690c50758c2594bce64e6c30604b7adc3e9cb5c156"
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
