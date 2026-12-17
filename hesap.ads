pragma SPARK_Mode (On);
package Hesap is
    subtype Sinir is Integer range 0 .. 100;
    procedure Topla
        (Sayi_Bir : in Sinir;
         Sayi_Iki : in Sinir;
         Sonuc : out Integer)
    with Pre => Sayi_Bir + Sayi_Iki <= 200,
         Post => Sonuc = Sayi_Bir + Sayi_Iki;
end Hesap;
