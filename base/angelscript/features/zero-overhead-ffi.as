// Host binds the native C math function directly using asCALL_CDECL:
// engine->RegisterGlobalFunction("double hypot(double, double)",
//     asFUNCTIONPR(std::hypot, (double, double), double), asCALL_CDECL);

void main() {
    double length = hypot(3.0, 4.0);
    print(length + "\n");
}
