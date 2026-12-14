class Invoice {
  id: string @assert(non_empty, {{ this|length > 0 }})
  items: float[] @assert(has_items, {{ this|length >= 1 }})
}

function ExtractInvoice(raw: string) -> Invoice {
  client: "openai/gpt-4o-mini"
  prompt: `Extract invoice schema from: ${raw}. ${ctx.output_format()}`
}

test ValidInvoice {
  functions [ExtractInvoice]
  args { raw "<invoice id=\"inv-1\"><item>12.5</item></invoice>" }
  @@assert({{ this.id == "inv-1" and this.items|length == 1 }})
}

test MissingIdInvoice {
  functions [ExtractInvoice]
  args { raw "<invoice><item>12.5</item></invoice>" }
  @@check(fails_missing_id, {{ this.id|length == 0 }})
}
