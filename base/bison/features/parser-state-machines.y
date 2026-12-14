%define api.push-pull push
%token ETH_HDR ETHER_IPV4 ETHER_OTHER IPV4_HDR
%%
/* LALR(1) state transitions: start -> eth -> ipv4 -> accept */
packet     : ETH_HDR payload ;
payload    : ETHER_IPV4 parse_ipv4
           | ETHER_OTHER
           ;
parse_ipv4 : IPV4_HDR ;
%%
