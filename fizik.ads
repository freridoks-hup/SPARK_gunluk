pragma SPARK_Mode (On);

package Fizik is
    subtype Aralik is Integer range 10 .. 5000;
    procedure Yukseklik
        (H : out Aralik;
         G : in Aralik;
         T : in Aralik;
         T_T : in Aralik)
        with Pre => T_T = T * T and then G >= 10 and then T >= 10 and then T_T >= 10 and then G * T_T / 2 >= Aralik'First and then G * T_T <= Aralik'Last,
             Post => H = G * T_T / 2;
end Fizik;
