pragma SPARK_Mode (On);

package Tren is
    subtype Aralik is Integer range 2 .. 10000;
    procedure Tren_Fren
        (Tren_Paydasi : in Aralik;
         Yavaslama : in Aralik;
         Hiz : in Aralik;
         Hiz_Karesi : in Aralik;
         Mesafe : out Aralik)
        with Pre => Hiz_Karesi = Hiz * Hiz and then Tren_Paydasi = 2 * Yavaslama and then Hiz >= 2 and then Hiz_Karesi >= 2 and then Tren_Paydasi >= 2 and then Yavaslama >= 2 and then Hiz_Karesi / Tren_Paydasi >= Aralik'First and then Hiz_Karesi / Tren_Paydasi <= Aralik'Last,
             Post => Mesafe = Hiz_Karesi / Tren_Paydasi;
end Tren;
