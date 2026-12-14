def addressLens: .address;
def zipLens: .zipCode;
def companyAddressZip: addressLens | zipLens;

{ name: "Acme", address: { city: "Berkeley", zipCode: "94704" } } as $company
| ($company | companyAddressZip) as $before
| ($company | companyAddressZip = "94720") as $updated
| {
    before: $before,
    after: ($updated | companyAddressZip),
    original: ($company | companyAddressZip)
  }
