import QtQuick
import "csv.mjs" as Csv
import "tsv.mjs" as Tsv

QtObject {
    readonly property string csvRow: Csv.format("item")
    readonly property string tsvRow: Tsv.format("item")
}
