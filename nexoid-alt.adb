with Ada.Unchecked_Conversion;

package body Nexoid.Alt is

   type Currency_Binary is new Currency;
   for Currency_Binary use (
      CZK => 203,
      DKK => 208,
      HUF => 348,
      ISK => 352,
      NOK => 578,
      SEK => 752,
      CHF => 756,
      GBP => 826,
      RON => 946,
      BGN => 975,
      EUR => 978,
      PLN => 985
   );
   -- TODO: Define BCD format for Currency codes

   type Kernel_Id_Enum_Packed is new Kernel_Id_Enum;
   for Kernel_Id_Enum_Packed use (
      Default  => 16#00#,

      -- 16#01# .. 16#0F# Reserved for EMV L2 kernel
      C1       => 16#01#,
      C2       => 16#02#,
      C3       => 16#03#,
      C4       => 16#04#,
      C5       => 16#05#,
      C6       => 16#06#,
      C7       => 16#07#,

      -- 16#10# .. 16#1F# Reserved for international non EMVCo kernels
      IK       => 16#10#,
      EK       => 16#11#,
      RK       => 16#12#,
      GK       => 16#13#,
      PB       => 16#14#,
      WK       => 16#16#,
      BK       => 16#17#,

      -- 16#2a# .. 16#31# Registered in public EMVCo database
      GiroCard => 16#2a#,
      TROY     => 16#2b#,
      RuPay    => 16#2c#,
      SAMA     => 16#2d#,
      CPACE    => 16#2e#,
      TRANS    => 16#2f#,
      PURE     => 16#30#,
      WLA      => 16#31#,

      E        => 16#3e#,
      M        => 16#3f#,

      SK       => 16#c1#,

      -- 16#f0# .. 16#ff# Reserved for domestic application kernels
      DOM      => 16#f0#,

      SB       => 16#424DC1# -- WARNING: Bytes reversed due to endianness
   );
   for Kernel_Id_Enum_Packed'Size use Kernel_Id_Length'Last * 8;

   function Convert (C : Kernel_Id_Bytes) return Kernel_Id_Enum is
      function Conv is new Ada.Unchecked_Conversion (Source => Kernel_Id_Bytes, Target => Kernel_Id_Enum_Packed);
   begin
      return Kernel_Id_Enum (Conv (C));
   end;

   function Convert (C : Kernel_Id_Bytes) return Kernel_Id_Record is
      Region : constant Kernel_Usage_Region  := (if (C (1) and 16#80#) > 0 then Domestic else International);
      Coding : constant Kernel_Coding        := (if (C (1) and 16#40#) > 0 then Proprietary else EMV);
      Short  : constant Short_Kernel_Id_Type := Short_Kernel_Id_Type (C (1) and 16#3f#);

      function Bytes_to_Currency (B : Kernel_Id_Bytes) return Currency is
      begin
         -- TODO: Currency conversion isn't implemented, because exact coding
         -- isn't specified (BCD?) and this format is hardly ever used if at all.
         return PLN;
      end;

   begin
      case Region is
         when Domestic =>
            case Coding is
               when Proprietary =>
                  return Kernel_Id_Record'(Domestic, Proprietary, C'Length, Short, C (2 .. 3));
               when EMV =>
                  return Kernel_Id_Record'(Domestic, EMV, C'Length, Short, Bytes_to_Currency (C (2 .. 3)));
            end case;
         when International =>
            return Kernel_Id_Record'(International, Coding, C'Length, Short);
      end case;
   end;

end;
