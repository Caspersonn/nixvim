{lib, ...}: {
  plugins.img-clip = {
    enable = true;
    settings = {
      default = {
        dir_path = lib.nixvim.mkRaw ''
          function()
            for dir in vim.fs.parents(vim.fn.expand("%:p:h")) do
              if vim.fn.isdirectory(dir .. "/static") == 1 then
                return dir .. "/static/media/evidence"
              end
            end
            return vim.fn.getcwd() .. "/static/media/evidence"
          end
        '';
        prompt_for_file_name = false;
        copy_images = true;
        drag_and_drop = {
          enabled = true;
          insert_mode = true;
        };
      };
      filetypes.markdown = {
        template = "![$CURSOR](/media/evidence/$FILE_NAME)";
      };
    };
  };
}
