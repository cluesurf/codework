union FloatBits {
   float f;
   uint bits;
};

void OnStart() {
   FloatBits value;
   value.f = 1.0f;
   PrintFormat("0x%08X", value.bits);
}
