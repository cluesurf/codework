grammar PacketParser;

start
    : ethernetHeader
      ( { $ethernetHeader.etherType == 0x0800 }? parseIpv4 | )
      EOF
    ;

ethernetHeader returns [int etherType]
    : dst=HEX src=HEX et=HEX { $etherType = Integer.decode($et.text); }
    ;

parseIpv4 : srcIp=HEX dstIp=HEX ;

HEX : '0x' [0-9a-fA-F]+ ;
WS  : [ \t\r\n]+ -> skip ;
