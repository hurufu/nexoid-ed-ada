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
   -- Kernel Id's specified by Nexo

   type Short_Kernel_Id_Type is range 0 .. 63;

   type Extended_Kernel_Id_Bytes is array (1 .. 2) of Byte;

   type Kernel_Id_Record_Variant is (Short, Extended);
   type Kernel_Id_Record (Variant               : Kernel_Id_Record_Variant;
                          Domestic, Proprietary : Boolean) is
      record
         Short_Kernel_Id : Short_Kernel_Id_Type;
         case Variant is
            when Short =>
               null;
            when Extended =>
               case Domestic is
                  when True =>
                     case Proprietary is
                        when True =>
                           Bytes         : Extended_Kernel_Id_Bytes;
                        when False =>
                           Currency_Code : Currency;
                     end case;
                  when False =>
                     null;
               end case;
         end case;
      end record;

   type Kernel_Id_Length is range 1 .. 8;
   type Kernel_Id_Bytes is array (Kernel_Id_Length range <>) of Byte;

   function Convert (E : Kernel_Id_Enum) return Kernel_Id_Record;
   function Convert (E : Kernel_Id_Enum) return Kernel_Id_Bytes;
   function Convert (R : Kernel_Id_Record) return Kernel_Id_Enum;

end;
