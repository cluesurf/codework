/* Quoted string literal with escaped quotes and newline */
BEGIN
{
    this->greeting = "Hello, \"world\"\n";
    printf("%s", this->greeting);
    printf("length = %d\n", strlen(this->greeting));
    exit(0);
}
