%token ETH_HDR ETH_IPV4 ETH_OTHER IPV4_HDR PAYLOAD
%%
/* LALR(1) states transition from Ethernet to IPv4 only on 0x0800 */
packet : ETH_HDR ETH_IPV4 IPV4_HDR PAYLOAD { $$ = 1; }
       | ETH_HDR ETH_OTHER PAYLOAD         { $$ = 0; }
       ;
%%
