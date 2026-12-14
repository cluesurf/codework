$ifI %system.filesys% == MSNT $set platformSep \
$else                         $set platformSep /
File stdout / '' /;
put stdout '%platformSep%' /;
