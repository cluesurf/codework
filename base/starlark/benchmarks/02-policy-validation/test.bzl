load(":code.bzl", "validate_service")

def assert_eq(label, actual, expected):
    if actual != expected:
        fail(label + ": expected " + repr(expected) + ", got " + repr(actual))

def with_overrides(base, patch):
    merged = dict(base)
    merged.update(patch)
    return merged

VALID_DEV = {
    "environment": "dev",
    "port": 8080,
    "replicas": 1,
    "run_as_non_root": True,
    "run_as_user": 10001,
    "image_tag": "v1.4.2",
}

VALID_PROD = with_overrides(VALID_DEV, {"environment": "prod", "replicas": 3})

assert_eq("valid_dev", validate_service(VALID_DEV), {"valid": True, "violations": []})
assert_eq("valid_prod", validate_service(VALID_PROD), {"valid": True, "violations": []})
assert_eq("port_zero", validate_service(with_overrides(VALID_PROD, {"port": 0})), {"valid": False, "violations": ["port_out_of_range"]})
assert_eq("port_high", validate_service(with_overrides(VALID_PROD, {"port": 70000})), {"valid": False, "violations": ["port_out_of_range"]})
assert_eq("prod_replicas", validate_service(with_overrides(VALID_PROD, {"replicas": 1})), {"valid": False, "violations": ["prod_replicas_below_minimum"]})
assert_eq("root_uid", validate_service(with_overrides(VALID_PROD, {"run_as_user": 0})), {"valid": False, "violations": ["root_user_disallowed"]})
assert_eq("root_flag", validate_service(with_overrides(VALID_PROD, {"run_as_non_root": False})), {"valid": False, "violations": ["root_user_disallowed"]})
assert_eq("empty_tag", validate_service(with_overrides(VALID_PROD, {"image_tag": ""})), {"valid": False, "violations": ["empty_image_tag"]})

print("pass")
