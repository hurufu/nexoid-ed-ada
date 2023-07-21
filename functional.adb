with Ada.Text_IO, Nexoid.Alt;
use Ada.Text_IO, Nexoid.Alt;

procedure Functional is
   K : constant Kernel_Id_Type := (View => Enum, Enum => CPACE);
begin
   Put_Line ("Enum: " & K.Enum'Image & Kernel_Id_Enum'Enum_Rep (K.Enum)'Image);
   Put_Line ("Short: " & K.Rec.Kind'Image & K.Rec.Short_Kernel_Id'Image);
   Put_Line ("Array: " & K.Arr'Image);
end;
