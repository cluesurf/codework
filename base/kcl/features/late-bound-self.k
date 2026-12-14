# Sibling schema attributes bind lazily against the final overridden schema instance.
schema BaseTemplate:
    host: str = "dev.local"
    url: str = "https://${host}"

schema ProdTemplate(BaseTemplate):
    host: str = "prod.example"

composedConfig = ProdTemplate {}
assert composedConfig.url == "https://prod.example"
