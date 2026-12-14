module Store {
  server function int lookupPrice(string sku) {
    match (sku) {
      case "book": 15
      case "pen": 3
      default: 0
    }
  }

  // Opa generates the typed RPC boundary between client and server automatically.
  client function int displayTotal(string sku, int quantity) {
    lookupPrice(sku) * quantity
  }
}

function xhtml page() {
  <div>
    <button onclick={function(_) {
      total = Store.displayTotal("book", 2);
      #output = <span>{total}</span>;
    }}>Compute Total</button>
    <div id="output"></div>
  </div>
}
