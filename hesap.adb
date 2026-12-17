pragma SPARK_Mode (On);

package body Hesap is   
    procedure Topla
        (Sayi_Bir : in  Sinir;
         Sayi_Iki : in  Sinir;
         Sonuc    : out Integer)
    is
    begin
        Sonuc := Sayi_Bir + Sayi_Iki;
    end Topla;
end Hesap;
