{
    description = "Ambiente de desenvolvimento Evo";
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
        flake-utils.url = "github:numtide/flake-utils";
        forge-pkgs.url = "github:Menezess42/forge-pkgs";
    };
    outputs = { self, nixpkgs, flake-utils, forge-pkgs }:
        flake-utils.lib.eachDefaultSystem (system:
            let
                pkgs = import nixpkgs { inherit system; };
                python-bcb = forge-pkgs.packages.${system}.python.python-bcb;
                pythonEnv = pkgs.python313.withPackages (ps: with ps; [
                    python-bcb
                    pandas
                    requests
                    beautifulsoup4
                    pdfplumber
                    black
                    flake8
                    pyflakes
                    isort
                    debugpy
                    jedi
                    jedi-language-server
                    python-lsp-server
                    sentinel
                    pip
                ]);
            in {
                devShell = pkgs.mkShell {
                    name = "evo-dev-env";
                    buildInputs = [
                        pythonEnv
                        pkgs.pyright
                    ];
                };
            }
        );
}
# {
#     description = "Ambiente de desenvolvimento Evo";
#
#     inputs = {
#         nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
#         flake-utils.url = "github:numtide/flake-utils";
#     };
#     outputs = { self, nixpkgs, flake-utils }:
#         flake-utils.lib.eachDefaultSystem (system:
#             let
#                 pkgs = import nixpkgs { inherit system; };
#                 python-bcb = import ./nix/python-bcb.nix { inherit pkgs; };
#                 pythonEnv = pkgs.python313.withPackages (ps: with ps; [
#                     python-bcb
#                     pandas
#                     requests
#                     beautifulsoup4
#                     pdfplumber
#                     black
#                     flake8
#                     pyflakes
#                     isort
#                     debugpy
#                     jedi
#                     jedi-language-server
#                     python-lsp-server
#                     sentinel
#                     pip
#                 ]);
#             in {
#                 devShell = pkgs.mkShell {
#                     name = "evo-dev-env";
#                     buildInputs = [
#                         pythonEnv
#                         pkgs.pyright
#                     ];
#                 };
#             }
#         );
# }
