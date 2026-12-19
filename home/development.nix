{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Languages for the study plan: Rust, Python, Java, C++, Nix
    cargo
    rustc
    clippy
    rustfmt
    rust-analyzer

    # rich draws the neetcode-250 dashboard
    (python3.withPackages (ps: with ps; [ pytest ipython rich ]))
    pyright
    ruff
    black

    jdk21
    gradle
    maven
    jdt-language-server

    # C++: gcc is the default compiler; clang-tools brings clangd and
    # clang-format. gdb for stepping through crashes.
    gcc
    clang-tools
    cmake
    gdb

    nixd
    nixfmt

    nodejs
    typescript
    typescript-language-server
    vscode-langservers-extracted
    prettier
    lua-language-server

    # Tools
    curl
    wget
    unzip
    gzip
    fd
    ripgrep
    gh
    jq
    yq
    lazygit
  ];
}
