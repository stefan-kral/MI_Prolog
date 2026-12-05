[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* [97,74,13,28,39,64,16,34,87,88,78,96,100,23,21,26,60,87,43,81,17,3 ... *)
let k1 : plTerm = (Jit.cons_chain [(plIntTerm 97); (plIntTerm 74); (plIntTerm 13); (plIntTerm 28); (plIntTerm 39); (plIntTerm 64); (plIntTerm 16); (plIntTerm 34); (plIntTerm 87); (plIntTerm 88); (plIntTerm 78); (plIntTerm 96); (plIntTerm 100); (plIntTerm 23); (plIntTerm 21); (plIntTerm 26); (plIntTerm 60); (plIntTerm 87); (plIntTerm 43); (plIntTerm 81); (plIntTerm 17); (plIntTerm 34); (plIntTerm 43); (plIntTerm 48); (plIntTerm 12); (plIntTerm 31); (plIntTerm 35); (plIntTerm 76); (plIntTerm 38); (plIntTerm 31); (plIntTerm 70); (plIntTerm 30); (plIntTerm 13); (plIntTerm 86); (plIntTerm 50); (plIntTerm 38); (plIntTerm 77); (plIntTerm 31); (plIntTerm 57); (plIntTerm 48); (plIntTerm 80); (plIntTerm 9); (plIntTerm 11); (plIntTerm 2); (plIntTerm 32); (plIntTerm 74); (plIntTerm 28); (plIntTerm 83); (plIntTerm 32); (plIntTerm 19); (plIntTerm 60); (plIntTerm 79); (plIntTerm 20); (plIntTerm 36); (plIntTerm 92); (plIntTerm 85); (plIntTerm 62); (plIntTerm 66); (plIntTerm 34); (plIntTerm 29); (plIntTerm 24); (plIntTerm 12); (plIntTerm 27); (plIntTerm 12); (plIntTerm 58); (plIntTerm 47); (plIntTerm 91); (plIntTerm 39); (plIntTerm 87); (plIntTerm 72); (plIntTerm 58); (plIntTerm 91); (plIntTerm 38); (plIntTerm 56); (plIntTerm 17); (plIntTerm 92); (plIntTerm 94); (plIntTerm 34); (plIntTerm 69); (plIntTerm 84); (plIntTerm 76); (plIntTerm 14); (plIntTerm 11); (plIntTerm 5); (plIntTerm 41); (plIntTerm 57); (plIntTerm 19); (plIntTerm 95); (plIntTerm 42); (plIntTerm 77); (plIntTerm 51); (plIntTerm 32); (plIntTerm 15); (plIntTerm 13); (plIntTerm 82); (plIntTerm 32); (plIntTerm 54); (plIntTerm 12); (plIntTerm 56); (plIntTerm 20); (plIntTerm 53); (plIntTerm 4); (plIntTerm 46); (plIntTerm 57); (plIntTerm 2); (plIntTerm 61); (plIntTerm 32); (plIntTerm 98); (plIntTerm 43); (plIntTerm 42); (plIntTerm 83); (plIntTerm 34); (plIntTerm 91); (plIntTerm 43); (plIntTerm 58); (plIntTerm 69); (plIntTerm 74); (plIntTerm 53); (plIntTerm 72); (plIntTerm 23); (plIntTerm 56); (plIntTerm 64); (plIntTerm 63); (plIntTerm 14); (plIntTerm 9); (plIntTerm 77); (plIntTerm 98); (plIntTerm 67); (plIntTerm 70); (plIntTerm 94); (plIntTerm 71); (plIntTerm 45); (plIntTerm 87); (plIntTerm 4); (plIntTerm 79); (plIntTerm 95); (plIntTerm 23); (plIntTerm 30); (plIntTerm 56); (plIntTerm 43); (plIntTerm 19); (plIntTerm 17); (plIntTerm 11); (plIntTerm 45); (plIntTerm 10); (plIntTerm 70); (plIntTerm 77); (plIntTerm 41); (plIntTerm 25); (plIntTerm 43); (plIntTerm 28); (plIntTerm 70); (plIntTerm 10); (plIntTerm 100); (plIntTerm 79); (plIntTerm 55); (plIntTerm 44); (plIntTerm 45); (plIntTerm 73); (plIntTerm 84); (plIntTerm 88); (plIntTerm 3); (plIntTerm 94); (plIntTerm 28); (plIntTerm 58); (plIntTerm 1); (plIntTerm 11); (plIntTerm 36); (plIntTerm 5); (plIntTerm 56); (plIntTerm 49); (plIntTerm 38); (plIntTerm 65); (plIntTerm 29); (plIntTerm 49); (plIntTerm 65); (plIntTerm 96); (plIntTerm 24); (plIntTerm 97); (plIntTerm 30); (plIntTerm 82); (plIntTerm 64); (plIntTerm 81); (plIntTerm 32); (plIntTerm 79); (plIntTerm 4); (plIntTerm 57); (plIntTerm 11); (plIntTerm 97); (plIntTerm 7); (plIntTerm 83); (plIntTerm 26); (plIntTerm 84); (plIntTerm 85); (plIntTerm 48); (plIntTerm 50); (plIntTerm 42); (plIntTerm 58); (plIntTerm 54); (plIntTerm 31); (plIntTerm 35); (plIntTerm 69); (plIntTerm 49); (plIntTerm 5); (plIntTerm 7); (plIntTerm 54); (plIntTerm 33); (plIntTerm 39); (plIntTerm 1); (plIntTerm 68); (plIntTerm 38); (plIntTerm 94); (plIntTerm 33); (plIntTerm 26); (plIntTerm 14); (plIntTerm 99); (plIntTerm 99); (plIntTerm 66); (plIntTerm 92); (plIntTerm 56); (plIntTerm 92); (plIntTerm 37); (plIntTerm 93); (plIntTerm 100); (plIntTerm 82); (plIntTerm 65); (plIntTerm 52); (plIntTerm 1); (plIntTerm 15); (plIntTerm 10); (plIntTerm 68); (plIntTerm 63); (plIntTerm 59); (plIntTerm 73); (plIntTerm 2); (plIntTerm 19); (plIntTerm 81); (plIntTerm 79); (plIntTerm 38); (plIntTerm 9); (plIntTerm 18); (plIntTerm 48); (plIntTerm 26); (plIntTerm 64); (plIntTerm 41); (plIntTerm 34); (plIntTerm 78); (plIntTerm 93); (plIntTerm 30); (plIntTerm 96); (plIntTerm 70); (plIntTerm 60); (plIntTerm 36); (plIntTerm 83); (plIntTerm 88); (plIntTerm 98); (plIntTerm 95); (plIntTerm 68); (plIntTerm 88); (plIntTerm 66); (plIntTerm 87); (plIntTerm 84); (plIntTerm 1); (plIntTerm 96); (plIntTerm 88); (plIntTerm 49); (plIntTerm 22); (plIntTerm 5); (plIntTerm 93); (plIntTerm 13); (plIntTerm 32); (plIntTerm 39); (plIntTerm 46); (plIntTerm 14); (plIntTerm 40); (plIntTerm 94); (plIntTerm 28); (plIntTerm 64); (plIntTerm 15); (plIntTerm 58); (plIntTerm 44); (plIntTerm 5); (plIntTerm 99); (plIntTerm 56); (plIntTerm 60); (plIntTerm 33); (plIntTerm 59); (plIntTerm 14); (plIntTerm 83); (plIntTerm 17); (plIntTerm 7); (plIntTerm 13); (plIntTerm 58); (plIntTerm 85); (plIntTerm 32); (plIntTerm 40); (plIntTerm 87); (plIntTerm 16); (plIntTerm 14); (plIntTerm 8); (plIntTerm 13); (plIntTerm 62); (plIntTerm 62); (plIntTerm 13); (plIntTerm 64); (plIntTerm 97); (plIntTerm 32); (plIntTerm 49); (plIntTerm 25); (plIntTerm 50); (plIntTerm 59); (plIntTerm 77); (plIntTerm 84); (plIntTerm 24); (plIntTerm 56); (plIntTerm 4); (plIntTerm 87); (plIntTerm 50); (plIntTerm 43); (plIntTerm 65); (plIntTerm 22); (plIntTerm 73); (plIntTerm 11); (plIntTerm 78); (plIntTerm 69); (plIntTerm 78); (plIntTerm 62); (plIntTerm 1); (plIntTerm 82); (plIntTerm 72); (plIntTerm 69); (plIntTerm 13); (plIntTerm 66); (plIntTerm 22); (plIntTerm 96); (plIntTerm 100); (plIntTerm 18); (plIntTerm 35); (plIntTerm 12); (plIntTerm 27); (plIntTerm 52); (plIntTerm 17); (plIntTerm 55); (plIntTerm 55); (plIntTerm 36); (plIntTerm 45); (plIntTerm 91); (plIntTerm 32); (plIntTerm 93); (plIntTerm 47); (plIntTerm 47); (plIntTerm 96); (plIntTerm 95); (plIntTerm 71); (plIntTerm 22); (plIntTerm 1); (plIntTerm 33); (plIntTerm 37); (plIntTerm 27); (plIntTerm 60); (plIntTerm 55); (plIntTerm 81); (plIntTerm 57); (plIntTerm 29); (plIntTerm 56); (plIntTerm 78); (plIntTerm 69); (plIntTerm 53); (plIntTerm 60); (plIntTerm 72); (plIntTerm 83); (plIntTerm 59); (plIntTerm 22); (plIntTerm 18); (plIntTerm 55); (plIntTerm 39); (plIntTerm 71); (plIntTerm 55); (plIntTerm 70); (plIntTerm 6); (plIntTerm 56); (plIntTerm 60); (plIntTerm 43); (plIntTerm 45); (plIntTerm 62); (plIntTerm 94); (plIntTerm 84); (plIntTerm 61); (plIntTerm 5); (plIntTerm 18); (plIntTerm 80); (plIntTerm 68); (plIntTerm 13); (plIntTerm 36); (plIntTerm 46); (plIntTerm 33); (plIntTerm 84); (plIntTerm 80); (plIntTerm 25); (plIntTerm 37); (plIntTerm 18); (plIntTerm 79); (plIntTerm 31); (plIntTerm 82); (plIntTerm 28); (plIntTerm 17); (plIntTerm 53); (plIntTerm 82); (plIntTerm 60); (plIntTerm 76); (plIntTerm 50); (plIntTerm 42); (plIntTerm 35); (plIntTerm 74); (plIntTerm 75); (plIntTerm 71); (plIntTerm 2); (plIntTerm 71); (plIntTerm 41); (plIntTerm 10); (plIntTerm 43); (plIntTerm 40); (plIntTerm 34); (plIntTerm 40); (plIntTerm 84); (plIntTerm 20); (plIntTerm 4); (plIntTerm 60); (plIntTerm 81); (plIntTerm 31); (plIntTerm 3); (plIntTerm 11); (plIntTerm 79); (plIntTerm 22); (plIntTerm 54); (plIntTerm 72); (plIntTerm 19); (plIntTerm 11); (plIntTerm 64); (plIntTerm 28); (plIntTerm 6); (plIntTerm 20); (plIntTerm 98); (plIntTerm 7); (plIntTerm 44); (plIntTerm 69); (plIntTerm 59); (plIntTerm 73); (plIntTerm 92); (plIntTerm 84); (plIntTerm 19); (plIntTerm 42); (plIntTerm 11); (plIntTerm 31); (plIntTerm 86); (plIntTerm 32); (plIntTerm 33); (plIntTerm 98); (plIntTerm 40); (plIntTerm 10); (plIntTerm 8); (plIntTerm 29); (plIntTerm 7); (plIntTerm 80); (plIntTerm 88); (plIntTerm 31); (plIntTerm 56); (plIntTerm 93); (plIntTerm 46); (plIntTerm 14); (plIntTerm 40); (plIntTerm 48); (plIntTerm 94); (plIntTerm 59); (plIntTerm 59); (plIntTerm 38); (plIntTerm 72); (plIntTerm 49); (plIntTerm 73); (plIntTerm 19); (plIntTerm 14); (plIntTerm 99); (plIntTerm 51); (plIntTerm 84); (plIntTerm 50); (plIntTerm 89); (plIntTerm 5); (plIntTerm 20); (plIntTerm 10); (plIntTerm 21); (plIntTerm 52); (plIntTerm 59); (plIntTerm 3); (plIntTerm 82); (plIntTerm 8); (plIntTerm 32); (plIntTerm 13); (plIntTerm 19); (plIntTerm 46); (plIntTerm 100); (plIntTerm 64); (plIntTerm 23); (plIntTerm 75); (plIntTerm 33); (plIntTerm 45); (plIntTerm 10); (plIntTerm 77); (plIntTerm 49); (plIntTerm 89); (plIntTerm 11); (plIntTerm 36); (plIntTerm 57); (plIntTerm 84); (plIntTerm 89); (plIntTerm 11); (plIntTerm 43); (plIntTerm 6); (plIntTerm 6); (plIntTerm 3); (plIntTerm 27); (plIntTerm 75); (plIntTerm 8); (plIntTerm 31); (plIntTerm 87); (plIntTerm 11); (plIntTerm 61); (plIntTerm 78); (plIntTerm 42); (plIntTerm 36); (plIntTerm 70); (plIntTerm 32); (plIntTerm 31); (plIntTerm 100); (plIntTerm 71); (plIntTerm 67); (plIntTerm 19); (plIntTerm 77); (plIntTerm 77); (plIntTerm 85); (plIntTerm 41); (plIntTerm 94); (plIntTerm 19); (plIntTerm 35); (plIntTerm 13); (plIntTerm 81); (plIntTerm 89); (plIntTerm 28); (plIntTerm 72); (plIntTerm 10); (plIntTerm 6); (plIntTerm 82); (plIntTerm 98); (plIntTerm 95); (plIntTerm 98); (plIntTerm 61); (plIntTerm 90); (plIntTerm 38); (plIntTerm 11); (plIntTerm 27); (plIntTerm 72); (plIntTerm 33); (plIntTerm 21); (plIntTerm 66); (plIntTerm 56); (plIntTerm 33); (plIntTerm 33); (plIntTerm 35); (plIntTerm 83); (plIntTerm 88); (plIntTerm 30); (plIntTerm 46); (plIntTerm 98); (plIntTerm 66); (plIntTerm 40); (plIntTerm 39); (plIntTerm 64); (plIntTerm 52); (plIntTerm 22); (plIntTerm 95); (plIntTerm 96); (plIntTerm 19); (plIntTerm 44); (plIntTerm 3); (plIntTerm 48); (plIntTerm 2); (plIntTerm 9); (plIntTerm 94); (plIntTerm 22); (plIntTerm 70); (plIntTerm 91); (plIntTerm 1); (plIntTerm 36); (plIntTerm 35); (plIntTerm 84); (plIntTerm 16); (plIntTerm 19); (plIntTerm 62); (plIntTerm 68); (plIntTerm 92); (plIntTerm 100); (plIntTerm 94); (plIntTerm 52); (plIntTerm 24); (plIntTerm 38); (plIntTerm 61); (plIntTerm 35); (plIntTerm 53); (plIntTerm 92); (plIntTerm 88); (plIntTerm 8); (plIntTerm 85); (plIntTerm 33); (plIntTerm 43); (plIntTerm 13); (plIntTerm 20); (plIntTerm 16); (plIntTerm 97); (plIntTerm 65); (plIntTerm 84); (plIntTerm 15); (plIntTerm 50); (plIntTerm 28); (plIntTerm 47); (plIntTerm 86); (plIntTerm 33); (plIntTerm 8); (plIntTerm 45); (plIntTerm 64); (plIntTerm 97); (plIntTerm 49); (plIntTerm 5); (plIntTerm 20); (plIntTerm 2); (plIntTerm 61); (plIntTerm 44); (plIntTerm 71); (plIntTerm 73); (plIntTerm 47); (plIntTerm 7); (plIntTerm 58); (plIntTerm 76); (plIntTerm 91); (plIntTerm 78); (plIntTerm 86); (plIntTerm 55); (plIntTerm 21); (plIntTerm 64); (plIntTerm 78); (plIntTerm 43); (plIntTerm 84); (plIntTerm 42); (plIntTerm 15); (plIntTerm 36); (plIntTerm 53); (plIntTerm 42); (plIntTerm 4); (plIntTerm 58); (plIntTerm 50); (plIntTerm 22); (plIntTerm 89); (plIntTerm 72); (plIntTerm 42); (plIntTerm 25); (plIntTerm 90); (plIntTerm 93); (plIntTerm 93); (plIntTerm 66); (plIntTerm 1); (plIntTerm 69); (plIntTerm 62); (plIntTerm 50); (plIntTerm 53); (plIntTerm 8); (plIntTerm 18); (plIntTerm 33); (plIntTerm 9); (plIntTerm 17); (plIntTerm 2); (plIntTerm 92); (plIntTerm 81); (plIntTerm 91); (plIntTerm 28); (plIntTerm 25); (plIntTerm 55); (plIntTerm 37); (plIntTerm 42); (plIntTerm 92); (plIntTerm 55); (plIntTerm 35); (plIntTerm 68); (plIntTerm 30); (plIntTerm 56); (plIntTerm 95); (plIntTerm 32); (plIntTerm 70); (plIntTerm 80); (plIntTerm 78); (plIntTerm 81); (plIntTerm 50); (plIntTerm 43); (plIntTerm 6); (plIntTerm 92); (plIntTerm 60); (plIntTerm 62); (plIntTerm 85); (plIntTerm 7); (plIntTerm 91); (plIntTerm 7); (plIntTerm 7); (plIntTerm 49); (plIntTerm 99); (plIntTerm 45); (plIntTerm 80); (plIntTerm 19); (plIntTerm 15); (plIntTerm 5); (plIntTerm 91); (plIntTerm 59); (plIntTerm 70); (plIntTerm 44); (plIntTerm 76); (plIntTerm 48); (plIntTerm 92); (plIntTerm 98); (plIntTerm 60); (plIntTerm 87); (plIntTerm 87); (plIntTerm 81); (plIntTerm 75); (plIntTerm 19); (plIntTerm 9); (plIntTerm 46); (plIntTerm 83); (plIntTerm 53); (plIntTerm 90); (plIntTerm 15); (plIntTerm 93); (plIntTerm 68); (plIntTerm 12); (plIntTerm 10); (plIntTerm 68); (plIntTerm 56); (plIntTerm 88); (plIntTerm 25); (plIntTerm 47); (plIntTerm 52); (plIntTerm 19); (plIntTerm 47); (plIntTerm 56); (plIntTerm 33); (plIntTerm 35); (plIntTerm 59); (plIntTerm 47); (plIntTerm 53); (plIntTerm 36); (plIntTerm 40); (plIntTerm 81); (plIntTerm 38); (plIntTerm 25); (plIntTerm 50); (plIntTerm 44); (plIntTerm 27); (plIntTerm 56); (plIntTerm 71); (plIntTerm 65); (plIntTerm 32); (plIntTerm 21); (plIntTerm 14); (plIntTerm 51); (plIntTerm 43); (plIntTerm 35); (plIntTerm 95); (plIntTerm 53); (plIntTerm 42); (plIntTerm 16); (plIntTerm 10); (plIntTerm 61); (plIntTerm 7); (plIntTerm 99); (plIntTerm 40); (plIntTerm 29); (plIntTerm 87); (plIntTerm 41); (plIntTerm 12); (plIntTerm 63); (plIntTerm 67); (plIntTerm 33); (plIntTerm 87); (plIntTerm 50); (plIntTerm 11); (plIntTerm 84); (plIntTerm 35); (plIntTerm 94); (plIntTerm 64); (plIntTerm 82); (plIntTerm 66); (plIntTerm 66); (plIntTerm 27); (plIntTerm 51); (plIntTerm 56); (plIntTerm 62); (plIntTerm 12); (plIntTerm 80); (plIntTerm 36); (plIntTerm 98); (plIntTerm 14); (plIntTerm 46); (plIntTerm 98); (plIntTerm 11); (plIntTerm 48); (plIntTerm 89); (plIntTerm 64); (plIntTerm 9); (plIntTerm 72); (plIntTerm 35); (plIntTerm 90); (plIntTerm 83); (plIntTerm 80); (plIntTerm 84); (plIntTerm 35); (plIntTerm 87); (plIntTerm 97); (plIntTerm 10); (plIntTerm 41); (plIntTerm 64); (plIntTerm 34); (plIntTerm 20); (plIntTerm 95); (plIntTerm 87); (plIntTerm 44); (plIntTerm 7); (plIntTerm 78); (plIntTerm 77); (plIntTerm 94); (plIntTerm 68); (plIntTerm 77); (plIntTerm 17); (plIntTerm 15); (plIntTerm 58); (plIntTerm 29); (plIntTerm 88); (plIntTerm 33); (plIntTerm 17); (plIntTerm 72); (plIntTerm 67); (plIntTerm 88); (plIntTerm 88); (plIntTerm 5); (plIntTerm 94); (plIntTerm 36); (plIntTerm 32); (plIntTerm 38); (plIntTerm 46); (plIntTerm 42); (plIntTerm 26); (plIntTerm 56); (plIntTerm 46); (plIntTerm 73); (plIntTerm 70); (plIntTerm 83); (plIntTerm 56); (plIntTerm 93); (plIntTerm 26); (plIntTerm 98); (plIntTerm 86); (plIntTerm 43); (plIntTerm 52); (plIntTerm 9); (plIntTerm 55); (plIntTerm 81); (plIntTerm 11); (plIntTerm 24); (plIntTerm 21); (plIntTerm 91); (plIntTerm 27); (plIntTerm 82); (plIntTerm 1); (plIntTerm 73); (plIntTerm 52); (plIntTerm 74); (plIntTerm 100); (plIntTerm 68); (plIntTerm 22); (plIntTerm 87); (plIntTerm 14); (plIntTerm 100); (plIntTerm 56); (plIntTerm 25); (plIntTerm 67); (plIntTerm 76); (plIntTerm 81); (plIntTerm 17); (plIntTerm 68); (plIntTerm 90); (plIntTerm 98); (plIntTerm 68); (plIntTerm 53); (plIntTerm 30); (plIntTerm 64); (plIntTerm 39); (plIntTerm 13); (plIntTerm 61); (plIntTerm 40); (plIntTerm 94); (plIntTerm 75); (plIntTerm 87); (plIntTerm 24); (plIntTerm 36); (plIntTerm 24); (plIntTerm 61); (plIntTerm 45); (plIntTerm 57); (plIntTerm 21); (plIntTerm 75); (plIntTerm 16); (plIntTerm 80); (plIntTerm 69); (plIntTerm 83); (plIntTerm 32); (plIntTerm 25); (plIntTerm 50); (plIntTerm 13); (plIntTerm 72); (plIntTerm 89); (plIntTerm 30); (plIntTerm 85); (plIntTerm 42); (plIntTerm 10); (plIntTerm 73); (plIntTerm 12); (plIntTerm 22); (plIntTerm 13); (plIntTerm 79); (plIntTerm 75); (plIntTerm 42); (plIntTerm 84); (plIntTerm 10); (plIntTerm 42); (plIntTerm 13); (plIntTerm 98); (plIntTerm 60); (plIntTerm 9); (plIntTerm 57); (plIntTerm 100); (plIntTerm 72); (plIntTerm 42); (plIntTerm 43); (plIntTerm 88); (plIntTerm 88); (plIntTerm 85); (plIntTerm 41); (plIntTerm 63); (plIntTerm 96); (plIntTerm 12); (plIntTerm 65); (plIntTerm 46); (plIntTerm 76); (plIntTerm 76); (plIntTerm 72); (plIntTerm 56); (plIntTerm 5); (plIntTerm 69); (plIntTerm 66); (plIntTerm 85); (plIntTerm 12); (plIntTerm 60); (plIntTerm 62); (plIntTerm 68); (plIntTerm 100); (plIntTerm 83); (plIntTerm 57); (plIntTerm 96); (plIntTerm 31); (plIntTerm 94); (plIntTerm 73); (plIntTerm 51); (plIntTerm 37); (plIntTerm 61); (plIntTerm 53); (plIntTerm 76); (plIntTerm 73); (plIntTerm 53); (plIntTerm 18); (plIntTerm 35); (plIntTerm 36); (plIntTerm 52); (plIntTerm 22); (plIntTerm 78); (plIntTerm 3); (plIntTerm 92); (plIntTerm 26); (plIntTerm 64); (plIntTerm 89); (plIntTerm 42); (plIntTerm 85); (plIntTerm 57); (plIntTerm 14); (plIntTerm 46); (plIntTerm 23); (plIntTerm 21)] (`Nil () : plTerm))
let m2 = Jit.module_ "user"
let r3 = Jit.find_ref "user" "retractall" 1
(* [14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99 ... *)
let k4 : plTerm = (Jit.cons_chain [(plIntTerm 14); (plIntTerm 89); (plIntTerm 37); (plIntTerm 43); (plIntTerm 33); (plIntTerm 41); (plIntTerm 95); (plIntTerm 98); (plIntTerm 32); (plIntTerm 36); (plIntTerm 86); (plIntTerm 72); (plIntTerm 97); (plIntTerm 18); (plIntTerm 29); (plIntTerm 23); (plIntTerm 40); (plIntTerm 39); (plIntTerm 61); (plIntTerm 80); (plIntTerm 26); (plIntTerm 99); (plIntTerm 15); (plIntTerm 51); (plIntTerm 45); (plIntTerm 1); (plIntTerm 17); (plIntTerm 52); (plIntTerm 46); (plIntTerm 57); (plIntTerm 70); (plIntTerm 81); (plIntTerm 34); (plIntTerm 35); (plIntTerm 87); (plIntTerm 92); (plIntTerm 49); (plIntTerm 21); (plIntTerm 96); (plIntTerm 8); (plIntTerm 56); (plIntTerm 3); (plIntTerm 100); (plIntTerm 9); (plIntTerm 4); (plIntTerm 63); (plIntTerm 11); (plIntTerm 50); (plIntTerm 67); (plIntTerm 42); (plIntTerm 75); (plIntTerm 90); (plIntTerm 38); (plIntTerm 22); (plIntTerm 79); (plIntTerm 24); (plIntTerm 73); (plIntTerm 48); (plIntTerm 10); (plIntTerm 82); (plIntTerm 88); (plIntTerm 6); (plIntTerm 5); (plIntTerm 20); (plIntTerm 93); (plIntTerm 62); (plIntTerm 13); (plIntTerm 60); (plIntTerm 69); (plIntTerm 64); (plIntTerm 31); (plIntTerm 47); (plIntTerm 83); (plIntTerm 27); (plIntTerm 84); (plIntTerm 58); (plIntTerm 19); (plIntTerm 77); (plIntTerm 71); (plIntTerm 30); (plIntTerm 85); (plIntTerm 66); (plIntTerm 44); (plIntTerm 65); (plIntTerm 25); (plIntTerm 76); (plIntTerm 12); (plIntTerm 94); (plIntTerm 28); (plIntTerm 54); (plIntTerm 53); (plIntTerm 68); (plIntTerm 2); (plIntTerm 91); (plIntTerm 7); (plIntTerm 55); (plIntTerm 16); (plIntTerm 78); (plIntTerm 59); (plIntTerm 74)] (`Nil () : plTerm))
(* 'Foo' *)
let k6 : plTerm = (`Atom "Foo" : plTerm)
let r7 = Jit.find_ref "user" "assertz" 1
(* 42 *)
let k8 : plTerm = (plIntTerm 42)
(* 31 *)
let k9 : plTerm = (plIntTerm 31)
let r10 = Jit.find_ref "user" "is" 2
(* 'Foo' *)
let k11 : plTerm = (`Atom "Foo" : plTerm)
let r12 = Jit.find_ref "user" "dynamic_clause" 3



(* ==========================================================================
   user:init_dynamic_clause1/1

   %% clause 0:  init_dynamic_clause1([]).
   %% clause 1:  init_dynamic_clause1([V1|V0]):-V2is(V1+42)mod 31,assertz(dynamic_clause(V1,'Foo',V2)),init_dynamic_clause1(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p2_c0 a0 ctx cc alt
  | #is_CONS -> p2_c1 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  init_dynamic_clause1([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 ctx cc alt | Ok ->
  p2_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> flush_wakeups (fun alt -> p2_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  init_dynamic_clause1([V1|V0]):-V2is(V1+42)mod 31,assertz(dynamic_clause(V1,'Foo',V2)),init_dynamic_clause1(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 ctx cc alt | Ok ->
  p2_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v1 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  !r10 [| v2; ((pl_callable "mod" [| ((pl_callable "+" [| v1; k8 |]) :> plTerm); k9 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| ((pl_callable "dynamic_clause" [| v1; k6; v2 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt


(* ==========================================================================
   user:init_dynamic_clause/1

   %% clause 0:  init_dynamic_clause(V0):-V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99,15,51,45,1,17,52,46,57,70,81,34,35,87,92,49,21,96,8,56,3,100,9,4,63,11,50,67,42,75,90,38,22,79,24,73,48,10,82,88,6,5,20,93,62,13,60,69,64,31,47,83,27,84,58,19,77,71,30,85,66,44,65,25,76,12,94,28,54,53,68,2,91,7,55,16,78,59,74],retractall(dynamic_clause(V2,V3,V4)),init_dynamic_clause1(V1),V0=[97,74,13,28,39,64,16,34,87,88,78,96,100,23,21,26,60,87,43,81,17,34,43,48,12,31,35,76,38,31,70,30,13,86,50,38,77,31,57,48,80,9,11,2,32,74,28,83,32,19,60,79,20,36,92,85,62,66,34,29,24,12,27,12,58,47,91,39,87,72,58,91,38,56,17,92,94,34,69,84,76,14,11,5,41,57,19,95,42,77,51,32,15,13,82,32,54,12,56,20,53,4,46,57,2,61,32,98,43,42,83,34,91,43,58,69,74,53,72,23,56,64,63,14,9,77,98,67,70,94,71,45,87,4,79,95,23,30,56,43,19,17,11,45,10,70,77,41,25,43,28,70,10,100,79,55,44,45,73,84,88,3,94,28,58,1,11,36,5,56,49,38,65,29,49,65,96,24,97,30,82,64,81,32,79,4,57,11,97,7,83,26,84,85,48,50,42,58,54,31,35,69,49,5,7,54,33,39,1,68,38,94,33,26,14,99,99,66,92,56,92,37,93,100,82,65,52,1,15,10,68,63,59,73,2,19,81,79,38,9,18,48,26,64,41,34,78,93,30,96,70,60,36,83,88,98,95,68,88,66,87,84,1,96,88,49,22,5,93,13,32,39,46,14,40,94,28,64,15,58,44,5,99,56,60,33,59,14,83,17,7,13,58,85,32,40,87,16,14,8,13,62,62,13,64,97,32,49,25,50,59,77,84,24,56,4,87,50,43,65,22,73,11,78,69,78,62,1,82,72,69,13,66,22,96,100,18,35,12,27,52,17,55,55,36,45,91,32,93,47,47,96,95,71,22,1,33,37,27,60,55,81,57,29,56,78,69,53,60,72,83,59,22,18,55,39,71,55,70,6,56,60,43,45,62,94,84,61,5,18,80,68,13,36,46,33,84,80,25,37,18,79,31,82,28,17,53,82,60,76,50,42,35,74,75,71,2,71,41,10,43,40,34,40,84,20,4,60,81,31,3,11,79,22,54,72,19,11,64,28,6,20,98,7,44,69,59,73,92,84,19,42,11,31,86,32,33,98,40,10,8,29,7,80,88,31,56,93,46,14,40,48,94,59,59,38,72,49,73,19,14,99,51,84,50,89,5,20,10,21,52,59,3,82,8,32,13,19,46,100,64,23,75,33,45,10,77,49,89,11,36,57,84,89,11,43,6,6,3,27,75,8,31,87,11,61,78,42,36,70,32,31,100,71,67,19,77,77,85,41,94,19,35,13,81,89,28,72,10,6,82,98,95,98,61,90,38,11,27,72,33,21,66,56,33,33,35,83,88,30,46,98,66,40,39,64,52,22,95,96,19,44,3,48,2,9,94,22,70,91,1,36,35,84,16,19,62,68,92,100,94,52,24,38,61,35,53,92,88,8,85,33,43,13,20,16,97,65,84,15,50,28,47,86,33,8,45,64,97,49,5,20,2,61,44,71,73,47,7,58,76,91,78,86,55,21,64,78,43,84,42,15,36,53,42,4,58,50,22,89,72,42,25,90,93,93,66,1,69,62,50,53,8,18,33,9,17,2,92,81,91,28,25,55,37,42,92,55,35,68,30,56,95,32,70,80,78,81,50,43,6,92,60,62,85,7,91,7,7,49,99,45,80,19,15,5,91,59,70,44,76,48,92,98,60,87,87,81,75,19,9,46,83,53,90,15,93,68,12,10,68,56,88,25,47,52,19,47,56,33,35,59,47,53,36,40,81,38,25,50,44,27,56,71,65,32,21,14,51,43,35,95,53,42,16,10,61,7,99,40,29,87,41,12,63,67,33,87,50,11,84,35,94,64,82,66,66,27,51,56,62,12,80,36,98,14,46,98,11,48,89,64,9,72,35,90,83,80,84,35,87,97,10,41,64,34,20,95,87,44,7,78,77,94,68,77,17,15,58,29,88,33,17,72,67,88,88,5,94,36,32,38,46,42,26,56,46,73,70,83,56,93,26,98,86,43,52,9,55,81,11,24,21,91,27,82,1,73,52,74,100,68,22,87,14,100,56,25,67,76,81,17,68,90,98,68,53,30,64,39,13,61,40,94,75,87,24,36,24,61,45,57,21,75,16,80,69,83,32,25,50,13,72,89,30,85,42,10,73,12,22,13,79,75,42,84,10,42,13,98,60,9,57,100,72,42,43,88,88,85,41,63,96,12,65,46,76,76,72,56,5,69,66,85,12,60,62,68,100,83,57,96,31,94,73,51,37,61,53,76,73,53,18,35,36,52,22,78,3,92,26,64,89,42,85,57,14,46,23,21],true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 ctx cc alt

(* clause 0:  init_dynamic_clause(V0):-V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99,15,51,45,1,17,52,46,57,70,81,34,35,87,92,49,21,96,8,56,3,100,9,4,63,11,50,67,42,75,90,38,22,79,24,73,48,10,82,88,6,5,20,93,62,13,60,69,64,31,47,83,27,84,58,19,77,71,30,85,66,44,65,25,76,12,94,28,54,53,68,2,91,7,55,16,78,59,74],retractall(dynamic_clause(V2,V3,V4)),init_dynamic_clause1(V1),V0=[97,74,13,28,39,64,16,34,87,88,78,96,100,23,21,26,60,87,43,81,17,34,43,48,12,31,35,76,38,31,70,30,13,86,50,38,77,31,57,48,80,9,11,2,32,74,28,83,32,19,60,79,20,36,92,85,62,66,34,29,24,12,27,12,58,47,91,39,87,72,58,91,38,56,17,92,94,34,69,84,76,14,11,5,41,57,19,95,42,77,51,32,15,13,82,32,54,12,56,20,53,4,46,57,2,61,32,98,43,42,83,34,91,43,58,69,74,53,72,23,56,64,63,14,9,77,98,67,70,94,71,45,87,4,79,95,23,30,56,43,19,17,11,45,10,70,77,41,25,43,28,70,10,100,79,55,44,45,73,84,88,3,94,28,58,1,11,36,5,56,49,38,65,29,49,65,96,24,97,30,82,64,81,32,79,4,57,11,97,7,83,26,84,85,48,50,42,58,54,31,35,69,49,5,7,54,33,39,1,68,38,94,33,26,14,99,99,66,92,56,92,37,93,100,82,65,52,1,15,10,68,63,59,73,2,19,81,79,38,9,18,48,26,64,41,34,78,93,30,96,70,60,36,83,88,98,95,68,88,66,87,84,1,96,88,49,22,5,93,13,32,39,46,14,40,94,28,64,15,58,44,5,99,56,60,33,59,14,83,17,7,13,58,85,32,40,87,16,14,8,13,62,62,13,64,97,32,49,25,50,59,77,84,24,56,4,87,50,43,65,22,73,11,78,69,78,62,1,82,72,69,13,66,22,96,100,18,35,12,27,52,17,55,55,36,45,91,32,93,47,47,96,95,71,22,1,33,37,27,60,55,81,57,29,56,78,69,53,60,72,83,59,22,18,55,39,71,55,70,6,56,60,43,45,62,94,84,61,5,18,80,68,13,36,46,33,84,80,25,37,18,79,31,82,28,17,53,82,60,76,50,42,35,74,75,71,2,71,41,10,43,40,34,40,84,20,4,60,81,31,3,11,79,22,54,72,19,11,64,28,6,20,98,7,44,69,59,73,92,84,19,42,11,31,86,32,33,98,40,10,8,29,7,80,88,31,56,93,46,14,40,48,94,59,59,38,72,49,73,19,14,99,51,84,50,89,5,20,10,21,52,59,3,82,8,32,13,19,46,100,64,23,75,33,45,10,77,49,89,11,36,57,84,89,11,43,6,6,3,27,75,8,31,87,11,61,78,42,36,70,32,31,100,71,67,19,77,77,85,41,94,19,35,13,81,89,28,72,10,6,82,98,95,98,61,90,38,11,27,72,33,21,66,56,33,33,35,83,88,30,46,98,66,40,39,64,52,22,95,96,19,44,3,48,2,9,94,22,70,91,1,36,35,84,16,19,62,68,92,100,94,52,24,38,61,35,53,92,88,8,85,33,43,13,20,16,97,65,84,15,50,28,47,86,33,8,45,64,97,49,5,20,2,61,44,71,73,47,7,58,76,91,78,86,55,21,64,78,43,84,42,15,36,53,42,4,58,50,22,89,72,42,25,90,93,93,66,1,69,62,50,53,8,18,33,9,17,2,92,81,91,28,25,55,37,42,92,55,35,68,30,56,95,32,70,80,78,81,50,43,6,92,60,62,85,7,91,7,7,49,99,45,80,19,15,5,91,59,70,44,76,48,92,98,60,87,87,81,75,19,9,46,83,53,90,15,93,68,12,10,68,56,88,25,47,52,19,47,56,33,35,59,47,53,36,40,81,38,25,50,44,27,56,71,65,32,21,14,51,43,35,95,53,42,16,10,61,7,99,40,29,87,41,12,63,67,33,87,50,11,84,35,94,64,82,66,66,27,51,56,62,12,80,36,98,14,46,98,11,48,89,64,9,72,35,90,83,80,84,35,87,97,10,41,64,34,20,95,87,44,7,78,77,94,68,77,17,15,58,29,88,33,17,72,67,88,88,5,94,36,32,38,46,42,26,56,46,73,70,83,56,93,26,98,86,43,52,9,55,81,11,24,21,91,27,82,1,73,52,74,100,68,22,87,14,100,56,25,67,76,81,17,68,90,98,68,53,30,64,39,13,61,40,94,75,87,24,36,24,61,45,57,21,75,16,80,69,83,32,25,50,13,72,89,30,85,42,10,73,12,22,13,79,75,42,84,10,42,13,98,60,9,57,100,72,42,43,88,88,85,41,63,96,12,65,46,76,76,72,56,5,69,66,85,12,60,62,68,100,83,57,96,31,94,73,51,37,61,53,76,73,53,18,35,36,52,22,78,3,92,26,64,89,42,85,57,14,46,23,21],true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| ((pl_callable "dynamic_clause" [| v2; v3; v4 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v0 k1 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v1 k4 ctx alt then (match !pending_wakeups with [] -> kk5 alt | _ -> flush_wakeups kk5 alt) else plFail alt))


(* ==========================================================================
   user:dynamic_unit_clause/2

   %% clause 0:  dynamic_unit_clause([],[]).
   %% clause 1:  dynamic_unit_clause([V3|V2],[V1|V0]):-dynamic_clause(V3,'Foo',V1),dynamic_unit_clause(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  dynamic_unit_clause([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 ctx cc alt | Ok ->
  p4_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups (fun alt -> p4_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  dynamic_unit_clause([V3|V2],[V1|V0]):-dynamic_clause(V3,'Foo',V1),dynamic_unit_clause(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 ctx cc alt | Ok ->
  p4_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r12 [| v3; k11; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-dynamic_unit_clause(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-dynamic_unit_clause(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0):-init_dynamic_clause(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 ctx cc alt

(* clause 0:  data(V0):-init_dynamic_clause(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let () = Jit.register "833a1416609aabdaed7e9b7d749608e7" (fun () ->
  let batch = "833a1416609aabdaed7e9b7d749608e7" in
  Jit.install batch "user" "init_dynamic_clause" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "init_dynamic_clause1" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "dynamic_unit_clause" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  ())
