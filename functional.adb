with Ada.Text_IO, Nexoid.Alt;
use Ada.Text_IO, Nexoid.Alt;

procedure Functional is
   K : constant Kernel_Id_Enum := SB;
begin
   Put_Line ("Enum:   " & K'Image);
   Put_Line ("Record: " & Convert (K)'Image);
   Put_Line ("Array: "  & Convert_A(K)'Image);
end;
