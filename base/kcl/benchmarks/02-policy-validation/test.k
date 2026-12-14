import .code

validDev = code.ServicePolicy {
    environment = "dev"
    port = 8080
    replicas = 1
    runAsNonRoot = True
    runAsUser = 10001
    imageTag = "v1.4.2"
}

validProd = code.ServicePolicy {
    environment = "prod"
    port = 8443
    replicas = 3
    runAsNonRoot = True
    runAsUser = 10001
    imageTag = "v1.4.2"
}

baseProd = {
    environment = "prod"
    port = 8080
    replicas = 3
    runAsNonRoot = True
    runAsUser = 10001
    imageTag = "v1.4.2"
}

rDev = code.validateService(baseProd | {environment = "dev", replicas = 1})
rProd = code.validateService(baseProd)
rPortLow = code.validateService(baseProd | {port = 0})
rPortHigh = code.validateService(baseProd | {port = 70000})
rProdReplicas = code.validateService(baseProd | {replicas = 1})
rRootUid = code.validateService(baseProd | {runAsUser = 0})
rRootFlag = code.validateService(baseProd | {runAsNonRoot = False})
rEmptyTag = code.validateService(baseProd | {imageTag = ""})

assert validDev.replicas == 1
assert validProd.replicas == 3
assert rDev.valid == True and rDev.violations == []
assert rProd.valid == True and rProd.violations == []
assert rPortLow.valid == False and rPortLow.violations == ["port_out_of_range"]
assert rPortHigh.valid == False and rPortHigh.violations == ["port_out_of_range"]
assert rProdReplicas.valid == False and rProdReplicas.violations == ["prod_replicas_below_minimum"]
assert rRootUid.valid == False and rRootUid.violations == ["root_user_disallowed"]
assert rRootFlag.valid == False and rRootFlag.violations == ["root_user_disallowed"]
assert rEmptyTag.valid == False and rEmptyTag.violations == ["empty_image_tag"]

status = "pass"
checkedCases = 8
