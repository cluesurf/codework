#property script_show_inputs

// Exposed in the MetaTrader 5 Inputs dialog (valid range 0.0 to 20.0)
input double MoveSpeed = 5.0;

void OnStart() {
   double effective = MathMax(0.0, MathMin(20.0, MoveSpeed));
   Print("MoveSpeed=", effective);
}
