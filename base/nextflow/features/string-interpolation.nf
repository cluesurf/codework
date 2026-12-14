nextflow.enable.dsl = 2

def formatStatus(name, unreadCount) {
    return "Hello, ${name} (${unreadCount} unread)"
}

workflow {
    println formatStatus("Ada", 3)
}
