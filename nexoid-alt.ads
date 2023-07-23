with Nexoid.Common;

package Nexoid.Alt is

   use Nexoid.Common;

   type Currency is (
      CZK,
      DKK,
      HUF,
      ISK,
      NOK,
      SEK,
      CHF,
      GBP,
      RON,
      BGN,
      EUR,
      PLN
   );
   for Currency use (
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

   type Kernel_Id_Enum is (
      Default,  -- The kernel is associated with the corresponding ADF Name
      C1,       -- Visa Asia/Pacific (?)
      C2,       -- PayPass (MasterCard, maestro, ...)
      C3,       -- payWave (Visa, Visa electron, V-PAY, ...)
      C4,       -- Expresspay (American Express)
      C5,       -- JCB
      C6,       -- Discover
      C7,       -- Union Pay (CUP, UnionPay International)
      IK,       -- Interac (Canada)
      EK,       -- EPAL (Australia)
      RK,       -- RuPay (India)
      GK,       -- Gemalto PURE
      PB,       -- PagoBANCOMAT (Italy)
      WK,       -- Reserved for WISE
      BK,       -- Reserved for CPACE
      GiroCard, -- Girocard Scheme (represented by Euro Kartensysteme GmbH) <sabine.sieberling@eurokartensysteme.de>
      TROY,     -- TROY <sozen@bkm.com.tr>
      RuPay,    -- National Payment Corporation of India <rupay@npci.org.in>
      SAMA,     -- Saudi Arabian Monetary Authority <aalrasheed@sama.gov.sa>
      CPACE,    -- European Card Payment Cooperation AV <carmencarnero@sistemapay.es>
      TRANS,    -- Trans Commerce, Inc. <davedenney@comcast.net>
      PURE,     -- PURE (by Thales DIS) <pure-contact@thalesgroup.com>
      WLA,      -- White Label Alliance (by IDEMIA) <mario.oura@idemia.com>
      E,        -- EMV Contact kernel
      M,        -- Magnetic stripe and manual entry kernel
      SK,       -- SIBS (Portugal) Deprecated in favor of SB
      DOM,      -- Domestic kernel
      SB        -- SIBS MB (MULTIBANCO, Portugal)
   );

   subtype Kernel_Id_Enum_Nexo is Kernel_Id_Enum
      with dynamic_predicate =>
            Kernel_Id_Enum_Nexo in C1 .. C7 | E | M | GiroCard | CPACE;
   -- Kernel Id's specified by Nexo, default value none (16#00#) is ommitted,
   -- because it is never correct to use it.

   type Short_Kernel_Id_Type    is range 0 .. 2**6  - 1;

   type Kernel_Id_Length is range 1 .. 3; -- Larger sizes aren't supported
   type Kernel_Id_Bytes is array (Kernel_Id_Length range <>) of Byte;

   type Kernel_Usage_Region is (Domestic, International);
   type Kernel_Coding is (Proprietary, EMV);
   type Kernel_Id_Record (Region : Kernel_Usage_Region;
                          Coding : Kernel_Coding;
                          Size   : Kernel_Id_Length) is
      record
         Short_Kernel_Id : Short_Kernel_Id_Type;
         case Region is
            when Domestic =>
               case Coding is
                  when Proprietary =>
                     Extended_Kernel_Id : Kernel_Id_Bytes (2 .. Size);
                  when EMV =>
                     Currency_Code : Currency;
               end case;
            when International =>
               null;
         end case;
      end record;

   function Convert (C : Kernel_Id_Bytes)  return Kernel_Id_Record;
   function Convert (C : Kernel_Id_Bytes)  return Kernel_Id_Enum;

end;
