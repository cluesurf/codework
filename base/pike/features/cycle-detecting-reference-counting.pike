int reclaimed_count = 0;

class Node {
    Node|zero next;

    protected void destroy(int reason) {
        reclaimed_count += 1;
    }
}

int main() {
    Node|zero first = Node();
    Node|zero second = Node();
    first->next = second;
    second->next = first;
    first = 0;
    second = 0;
    gc();
    write("reclaimed=%d\n", reclaimed_count);
    return 0;
}
