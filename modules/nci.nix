{inputs, ...}: {
  imports = [inputs.nci.flakeModule];

  perSystem = {
    nci = {
      projects.redirector = {
        path = inputs.redirector;
        drvConfig.mkDerivation.meta.mainProgram = "redirector";
      };
    };
  };
}
