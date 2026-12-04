{ config, lib, pkgs, ... }:
{
  config = {
      home.packages = with pkgs;[
        haskellPackages.hoogle
        haskellPackages.fast-tags
        haskellPackages.ghci-dap
        haskellPackages.haskell-debug-adapter
        stack
        haskell-language-server
        ghc
      ];
   };
}
