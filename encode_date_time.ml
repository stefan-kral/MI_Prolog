
open Unix;;

let tm = Unix.(localtime (time ()));;

let month_codes = "FGHJKMNQUVXZ";;
assert (String.length month_codes = 12);;

print_int  (tm.tm_year - 120);;
print_char month_codes.[tm.tm_mon];;

if tm.tm_mday < 10 then print_int  tm.tm_mday
else                    print_char (char_of_int ((int_of_char 'a') + (tm.tm_mday - 10)));;

exit 0;;        
