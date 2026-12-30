{pkgs, ...}: {
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      name = "linny";
      src = pkgs.fetchFromGitHub {
        owner = "linden-project";
        repo = "linny.vim";
        rev = "ff78fbee5e956f3e4dd19dbc6b77d1d511c571cb";
        hash = "sha256-ADU3NRghoTBqn3jBDNR0GqGc4PYUjGP3TYINMsDzWso=";
      };
      patches = [ ./linny-newdoc.patch ];
    })
  ];

  extraConfigLua =
    # lua
    ''
      local f=io.open( os.getenv( "HOME" ) .. "/git/gh.caspersonn/lkasper-linny","r")

      if f~=nil then
        io.close(f)

        vim.g.linny_open_notebook_path = vim.env.HOME .. '/git/gh.caspersonn/lkasper-linny'

        vim.g.linny_menu_display_docs_count = 1
        vim.g.linny_menu_display_taxo_count = 1
        vim.g.linnycfg_setup_autocommands = 1

        vim.cmd [[
          let g:linny_wikitags_register = {}
        ]]
        vim.fn['linny#Init']()
      end
    '';
}
