%{
type packet = EthernetOnly of int | EthernetIpv4 of int * int
%}

%token <int> ETHERTYPE IPV4_HDR
%token ETH_FRAME EOF
%start <packet> start
%%

start:
  | p = ethernet_header; EOF { p }

ethernet_header:
  | ETH_FRAME; ether_type = ETHERTYPE; rest = parse_ipv4 {
      if ether_type = 0x0800 then EthernetIpv4 (ether_type, rest)
      else EthernetOnly ether_type
    }
  | ETH_FRAME; ether_type = ETHERTYPE { EthernetOnly ether_type }

parse_ipv4:
  | hdr = IPV4_HDR { hdr }
