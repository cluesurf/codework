class Rectangle {
public:
   int width;
   int height;
   int area;
   bool valid;
   Rectangle(int w, int h) : width(0), height(0), area(0), valid(false) {
      if (w > 0 && h > 0) {
         width = w;
         height = h;
         area = w * h;
         valid = true;
      }
   }
};

void OnStart() {
   Rectangle ok(3, 6);
   Rectangle bad(-1, 4);
   Print("ok=", ok.valid, " area=", ok.area, " bad=", bad.valid);
}
