{
module PacketStateMachine where
import Data.Word (Word16)
}
%name parsePacket
%tokentype { Token }
%error { happyError }
%token
  eth      { TokEth $$ }
  ipv4Type { TokEtherIpv4 }
  other    { TokEtherOther $$ }
  ipv4Hdr  { TokIpv4 $$ }
%%
Start :: { Packet }
Start : eth ipv4Type ipv4Hdr { Ipv4Packet $1 $3 }
      | eth other            { RawPacket $1 $2 }
{
data Token = TokEth String | TokEtherIpv4 | TokEtherOther Word16 | TokIpv4 String
data Packet = Ipv4Packet String String | RawPacket String Word16 deriving (Show)

happyError :: [Token] -> a
happyError _ = error "parse error"
}
