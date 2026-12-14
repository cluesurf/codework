% Double-bracket range indexing extracts contiguous sub-ranges inclusively
variable items = [10, 20, 30, 40, 50];
variable middle = items[[1:3]];
variable total = sum(middle);

vmessage("middle sum = %d", total);
