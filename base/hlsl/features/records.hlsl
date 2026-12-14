struct Book {
    uint titleId;
    uint pages;
};

uint2 summarizeBook(Book book) {
    return uint2(book.titleId, book.pages);
}

RWStructuredBuffer<uint2> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    const Book sicp = { 1u, 657u };
    results[0] = summarizeBook(sicp);
}
