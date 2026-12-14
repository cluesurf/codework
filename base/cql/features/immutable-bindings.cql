typeside PortTy = literal {
  imports sql
  constants port nextPort : Integer
  equations
    port = 8080
    nextPort = plus(port, 1)
  // Rebinding port = 9090 violates immutability and consistency
}

schema Net = literal : PortTy {
  entities Server
  attributes listenPort : Server -> Integer
}
