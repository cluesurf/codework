// CUE integers grow dynamically beyond 64 bits with exact decimal representation.
import "list"

_p2:  2 * 2
_p4:  _p2 * _p2
_p8:  _p4 * _p4
_p16: _p8 * _p8
_p32: _p16 * _p16
_p64: _p32 * _p32

twoTo100:    _p64 * _p32 * _p4                  // 1267650600228229401496703205376
factorial30: list.Product(list.Range(1, 31, 1)) // 265252859812191058636308480000000
