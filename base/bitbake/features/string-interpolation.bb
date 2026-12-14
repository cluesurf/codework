# BitBake interpolates ${VAR} directly inside quoted recipe strings
STATUS_NAME = "Ada"
STATUS_UNREAD = "3"
STATUS_MESSAGE = "Hello, ${STATUS_NAME} (${STATUS_UNREAD} unread)"

def formatStatus(name, unreadCount, d):
    localdata = bb.data.createCopy(d)
    localdata.setVar("STATUS_NAME", str(name))
    localdata.setVar("STATUS_UNREAD", str(unreadCount))
    return localdata.expand("Hello, ${STATUS_NAME} (${STATUS_UNREAD} unread)")

python do_check_status() {
    assert d.getVar("STATUS_MESSAGE") == "Hello, Ada (3 unread)"
    assert formatStatus("Ada", 3, d) == "Hello, Ada (3 unread)"
}
addtask check_status
