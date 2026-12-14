module Main

import csv;
import tsv;

// csv::format and tsv::format coexist via module-qualified namespaces
tuple[str, str] demoNamespaces() {
    return <csv::format("ada"), tsv::format("ada")>;
}
