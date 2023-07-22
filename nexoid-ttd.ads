with Nexoid.Alt;

package Nexoid.TTD
   with pure
is
   use Nexoid.Alt;

   type Terminal_Transaction_Data is
      record
         Kernel_Id : Kernel_Id_Enum_Nexo;
         -- DF810C
         -- Contains a value that uniquely identifies each Kernel. There is one
         -- occurrence of this data object for each Kernel in the Reader.

      end record;

end;

