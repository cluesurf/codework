import QtQuick

QtObject {
    property var head: null

    Component.onCompleted: {
        const tail = { name: "tail", next: null }
        const middle = { name: "middle", next: tail }
        head = { name: "head", next: middle }
        let orphanA = { name: "a", peer: null }
        let orphanB = { name: "b", peer: orphanA }
        orphanA.peer = orphanB
        orphanA = null
        orphanB = null
        gc()
        console.log(head.next.next.name) // "tail" survives
    }
}
