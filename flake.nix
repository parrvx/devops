{
  description = "Development Environment for Cloud, DevOps, IaC, and Kubernetes";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
    in {
      devShells.${system} = {
        default = pkgs.mkShell {
          name = "devops-cloud-shell";
          
          buildInputs = with pkgs; [
            # --- AWS & Cloud CLI ---
            awscli2
            localstack
            
            # --- Kubernetes & Orchestration ---
            kubectl
            k9s
            kubernetes-helm
            k3d
            kind
            kubectx
            
            # --- Infrastructure as Code & GitOps ---
            terraform
            opentofu
            argocd
          ];

          shellHook = ''
            echo "========================================================="
            echo "   DevOps & Cloud-Native Environment Active (Nix)"
            echo "---------------------------------------------------------"
            echo "  AWS CLI:    $(aws --version | awk '{print $1}')"
            echo "  Kubectl:    $(kubectl version --client --short 2>/dev/null || kubectl version --client | head -n1)"
            echo "  Terraform:  $(terraform --version | head -n1)"
            echo "  Helm:       $(helm version --template '{{.Version}}')"
            echo "========================================================="
          '';
        };
      };
    };
}
