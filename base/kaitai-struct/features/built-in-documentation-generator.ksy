# Generate HTML docs: kaitai-struct-compiler -t html tax_calc.ksy
meta:
  id: tax_calc
  title: Tax Calculator
  endian: le
doc: Computes a tax-inclusive price from base price and tax rate.
params:
  - id: price
    type: f8
    doc: Pre-tax unit price.
  - id: rate
    type: f8
    doc: Fractional tax rate such as 0.08.
instances:
  add_tax:
    value: price + price * rate
    doc: Returns the total price including tax.
