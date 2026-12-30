{ _, ... }:
{
  home = {
    username = "ozen_work";
    homeDirectory = "/home/ozen_work";
  };

  programs = {
    fish = {
      interactiveShellInit = ''
        				 set -x KUBECONFIG $HOME/.kube/config
        				 alias k="kubectl"

        				export BWS_ACCESS_TOKEN="$(cat ~/.config/secretspec/bws_token)"
        			'';
    };
  };
}
