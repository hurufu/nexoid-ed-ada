package Nexoid.Common
   with pure
is
   type Byte is mod 2**8 with size => 8;

   type U32 is mod 4 * 2**8 with size => 4 * 8;
   type U16 is mod 2 * 2**8 with size => 2 * 8;
   type U8  is mod 1 * 2**8 with size => 1 * 8;

   type D32 is range 0 .. 2**32 - 1 with size => 32;
   type D16 is range 0 .. 2**16 - 1 with size => 16;
   type D8  is range 0 .. 2**8  - 1 with size => 8;

   generic
      type T is private;
   package Type_Utils is

      type Optional (Exist : Boolean := False) is
         record
            case Exist is
               when True =>
                  V : T;
               when False =>
                  null;
            end case;
         end record;

   end;

end;
