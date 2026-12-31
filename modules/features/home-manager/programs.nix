{ _, ... }:
{
  flake.modules.homeManager.programs = {

    programs = {
      alacritty = {
        enable = true;
        settings = {
          general = {
            import = [ "~/.config/alacritty/themes/noctalia.toml" ];
          };
          window = {
            # opacity = 0.8;
            # blur = true;
            decorations = "none";
            padding = {
              x = 6;
              y = 6;
            };
          };
        };
      };
      zoxide = {
        enable = true;
      };

      zellij = {
        settings = {
          # theme_dark= "garnet";
          theme_dark = "catppuccin-latte";
          theme_light = "catppuccin-latte";
          show_startup_tips = false;
        };
        enable = true;
        enableFishIntegration = false;
        exitShellOnExit = false;
        attachExistingSession = false;
      };
      starship = {
        enable = true;
        settings = {
          add_newline = false;
          aws.disabled = true;
          gcloud.disabled = true;
          line_break.disabled = true;
        };
      };

      secretspec = {
        enable = true;
      };

      fish = {
        enable = true;
        interactiveShellInit = ''
          				set fish_greeting # Disable greeting
          				alias nswitch="rm ~/.gtkrc-2.0 && nh os switch"
          				alias dofus="appimage-run ~/Games/DOFUS/Ankama\ Launcher-Setup-x86_64.AppImage"
          				alias zed="zeditor ."
          				alias niri-test="~/Projects/Rust/niri/result/bin/niri"

          				alias g="git"
          				alias ga="git add"
          				alias gc="git commit"
          				alias gl="git pull"
          				alias gs="git switch"
          				alias gp="git push"

          				function nvimfiles
          				nvim ~/.dotfiles
          				end

          				bind alt-] nvimfiles
          				direnv hook fish | source 
          		'';
      };
    };
  };
}
