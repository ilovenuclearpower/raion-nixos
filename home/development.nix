{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Languages for the study plan: Rust, Python, Java, Nix
    cargo
    rustc
    clippy
    rustfmt
    rust-analyzer

    (python3.withPackages (ps: with ps; [ pytest ipython ]))
    pyright
    ruff
    black

    jdk21
    gradle
    maven
    jdt-language-server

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
