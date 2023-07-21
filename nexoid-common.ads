package Nexoid.Common
   with pure
is
   type Byte is mod 2**8 with size => 8;

   type U32 is mod 4 * 2**8 with size => 4 * 8;

end;
