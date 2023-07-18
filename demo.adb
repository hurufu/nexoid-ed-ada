with Ada.Text_IO, Nexoid.Types;
use Ada.Text_IO, Nexoid.Types;

procedure Demo is
    T : Terminal_Transaction_Data := (
        Transaction_Currency_Code => EUR,
        Transaction_Currency_Exponent => 2,
        others => <>
    );

    procedure Put_TTD (TTD : Terminal_Transaction_Data) is
    begin
        Put_Line (TTD'Image);
    end;

begin
    T.Transaction_Amount := 100;
    T.Acquirer_Pre_Selected := True;
    T.Pre_Selected_Acquirer_Number := 34;

    Put_TTD (T);
end;
