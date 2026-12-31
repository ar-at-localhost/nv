{
  lib,
  lazy,
  mkIf,
  mkDefault,
  ...
}: let
  loadDap.__raw = ''function() require("lz.n").trigger_load("nvim-dap") end'';
in {
  extraConfigLuaPre = lib.optionalString lazy ''
    do
      local plugins = { dap = "nvim-dap", dapui = "nvim-dap-ui" }
      table.insert(package.loaders, function(mod)
        local plugin = plugins[mod]
        if not plugin then return end
        plugins[mod] = nil
        require("lz.n").trigger_load(plugin)
        local m = require(mod)
        return function() return m end
      end)
    end
  '';

  plugins = {
    dap = {
      enable = true;

      lazyLoad = mkIf lazy {
        enable = true;

        settings = {
          cmd = mkDefault [
            "DapContinue"
            "DapDisconnect"
            "DapNew"
            "DapToggleBreakpoint"
            "DapClearBreakpoints"
            "DapShowLog"
            "DapStepInto"
            "DapStepOut"
            "DapStepOver"
          ];
        };
      };

      luaConfig.post = lib.optionalString lazy ''
        require("lz.n").trigger_load({ "nvim-dap-virtual-text" })
      '';

      signs = {
        dapBreakpoint = {
          text = "●";
          texthl = "DapBreakpoint";
        };
        dapBreakpointCondition = {
          text = "⊚";
          texthl = "DapBreakpointCondition";
        };
        dapLogPoint = {
          text = "◆";
          texthl = "DapLogPoint";
        };
        dapStopped = {
          text = "▶";
          texthl = "DapStopped";
          linehl = "Visual";
          numhl = "DapStopped";
        };
        dapBreakpointRejected = {
          text = "⊘";
          texthl = "DapBreakpointRejected";
        };
      };
    };

    dap-ui = {
      enable = true;

      lazyLoad = mkIf lazy {
        enable = true;

        settings = {
          before = loadDap;
          lazy = true;
        };
      };
    };

    dap-view = {
      enable = true;

      lazyLoad = mkIf lazy {
        enable = true;

        settings = {
          before = loadDap;
          cmd = mkDefault "DapViewToggle";
        };
      };
    };

    dap-virtual-text = {
      enable = true;

      lazyLoad = mkIf lazy {
        enable = true;

        settings = {
          lazy = true;
        };
      };
    };
  };
}
