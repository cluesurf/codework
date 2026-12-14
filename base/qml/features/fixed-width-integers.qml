import QtQuick

QtObject {
    function reportWidths(): var {
        const small = new Int8Array([127])
        const port = new Uint16Array([65535])
        const counter = new BigInt64Array([1000000000000n])
        return {
            int8Bytes: small.BYTES_PER_ELEMENT,
            uint16Bytes: port.BYTES_PER_ELEMENT,
            int64Bytes: counter.BYTES_PER_ELEMENT
        }
    }
}
