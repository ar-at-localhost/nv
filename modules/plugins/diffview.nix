{
  lazy,
  mkIf,
  mkDefault,
  ...
}: {
  plugins.diffview = {
    enable = true;

    lazyLoad = mkIf lazy {
      enable = true;

      settings = {
        cmd = mkDefault [
          "DiffviewClose"
          "DiffviewFileHistory"
          "DiffviewOpen"
        ];
      };
    };

    settings = {
      keymaps = let
        dva = ''require("diffview")'';
        dvac = ''require("diffview").conflict_choose'';
      in {
        view = [
          {
            action = "${dva}.next_conflict";
            description = "Git: Next Conflict";
            key = "gc]";
            mode = "n";
          }
          {
            action = "${dva}.prev_conflict";
            description = "Git: Previous Conflict";
            key = "gc[";
            mode = "n";
          }
          {
            action = "${dvac}('all')";
            description = "Git Conflict: Choose ALL versions";
            key = "gca";
            mode = "n";
          }
          {
            action = "${dvac}('base')";
            description = "Git Conflict: Choose BASE versions";
            key = "gcb";
            mode = "n";
          }
          {
            action = "${dvac}('ours')";
            description = "Git Conflict: Choose OURS versions";
            key = "gco";
            mode = "n";
          }
          {
            action = "${dvac}('theirs')";
            description = "Git Conflict: Choose THEIRS versions";
            key = "gct";
            mode = "n";
          }
        ];
      };
    };
  };
}
