pragma SPARK_Mode (On);

package body Fizik is
    procedure Yukseklik
        (H : out Aralik;
         G : in Aralik;
         T : in Aralik;
         T_T : in Aralik)
    is
    begin
        H := G * T_T / 2;
    end Yukseklik;  
end Fizik;
