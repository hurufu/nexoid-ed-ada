package Nexoid.Common
   with pure
is
   type Byte is mod 2**8 with size => 8;
   type U32 is mod 4 * 2**8 with size => 4 * 8;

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
