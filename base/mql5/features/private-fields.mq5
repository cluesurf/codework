class SecretCounter {
private:
   int count;
public:
   SecretCounter() : count(0) {}
   int Next() {
      count++;
      return count;
   }
};

void OnStart() {
   SecretCounter counter;
   Print(counter.Next(), " ", counter.Next());
}
