// Closed schemas validate document structure, required keys, and element types via `cue vet`.
#Invoice: {
	id:    string & !=""
	items: [number, ...number]
}

validInvoice: #Invoice & {
	id:    "INV-1001"
	items: [19.95, 42.0]
}

// Missing id or non-numeric items fail schema validation against #Invoice.
