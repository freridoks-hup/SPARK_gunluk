pragma SPARK_Mode (On);
package body Tren is
    procedure Tren_Fren
        (Tren_Paydasi : in Aralik;
         Yavaslama : in Aralik;
         Hiz : in Aralik;
         Hiz_Karesi : in Aralik;
         Mesafe : out Aralik)
    is
    begin
        Mesafe := Hiz_Karesi / Tren_Paydasi;
    end Tren_Fren;
end Tren;
