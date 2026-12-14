let
  policy = import ./code.nix;

  validDev = {
    environment = "dev";
    port = 8080;
    replicas = 1;
    runAsNonRoot = true;
    runAsUser = 10001;
    imageTag = "v1.4.2";
  };

  validProd = validDev // {
    environment = "prod";
    replicas = 3;
  };

  invalidPortLow = validProd // { port = 0; };
  invalidPortHigh = validProd // { port = 70000; };
  invalidProdReplicas = validProd // { replicas = 1; };
  invalidRootUid = validProd // { runAsUser = 0; };
  invalidRootFlag = validProd // { runAsNonRoot = false; };
  invalidEmptyTag = validProd // { imageTag = ""; };

  resDev = policy.validateService validDev;
  resProd = policy.validateService validProd;
  resPortLow = policy.validateService invalidPortLow;
  resPortHigh = policy.validateService invalidPortHigh;
  resReplicas = policy.validateService invalidProdReplicas;
  resRootUid = policy.validateService invalidRootUid;
  resRootFlag = policy.validateService invalidRootFlag;
  resEmptyTag = policy.validateService invalidEmptyTag;
in
assert resDev.valid == true && resDev.violations == [ ];
assert resProd.valid == true && resProd.violations == [ ];
assert resPortLow.valid == false && resPortLow.violations == [ "port_out_of_range" ];
assert resPortHigh.valid == false && resPortHigh.violations == [ "port_out_of_range" ];
assert resReplicas.valid == false && resReplicas.violations == [ "prod_replicas_below_minimum" ];
assert resRootUid.valid == false && resRootUid.violations == [ "root_user_disallowed" ];
assert resRootFlag.valid == false && resRootFlag.violations == [ "root_user_disallowed" ];
assert resEmptyTag.valid == false && resEmptyTag.violations == [ "empty_image_tag" ];

{
  status = "pass";
  checkedCases = 8;
}
