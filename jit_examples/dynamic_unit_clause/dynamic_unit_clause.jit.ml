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
let o9 = Jit.op2 "mod"
let k10 : is_number = (Jit.num_const (plIntTerm 31))
let o11 = Jit.op2 "+"
let k12 : is_number = (Jit.num_const (plIntTerm 42))
(* 'Foo' *)
let k13 : plTerm = (`Atom "Foo" : plTerm)
let r14 = Jit.find_ref "user" "dynamic_clause" 3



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
  (let kk8 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| ((pl_callable "dynamic_clause" [| v1; k6; v2 |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k12 in o11 ~me:Jit.me_is n1 n2) in let n2 = k10 in o9 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt))


(* ==========================================================================
   user:init_dynamic_clause/1

   %% clause 0:  init_dynamic_clause(V0):-V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99,15,51,45,1,17,52,46,57,70,81,34,35,87,92,49,21,96,8,56,3,100,9,4,63,11,50,67,42,75,90,38,22,79,24,73,48,10,82,88,6,5,20,93,62,13,60,69,64,31,47,83,27,84,58,19,77,71,30,85,66,44,65,25,76,12,94,28,54,53,68,2,91,7,55,16,78,59,74],retractall(dynamic_clause(V2,V3,V4)),init_dynamic_clause1(V1),V0=[97,74,13 ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 ctx cc alt

(* clause 0:  init_dynamic_clause(V0):-V1=[14,89,37,43,33,41,95,98,32,36,86,72,97,18,29,23,40,39,61,80,26,99,15,51,45,1,17,52,46,57,70,81,34,35,87,92,49,21,96,8,56,3,100,9,4,63,11,50,67,42,75,90,38,22,79,24,73,48,10,82,88,6,5,20,93,62,13,60,69,64,31,47,83,27,84,58,19,77,71,30,85,66,44,65,25,76,12,94,28,54,53,68,2,91,7,55,16,78,59,74],retractall(dynamic_clause(V2,V3,V4)),init_dynamic_clause1(V1),V0=[97,74,13 ... *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r14 [| v3; k13; v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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

let () = Jit.register "f98dc61963e2d2f9f569bb9ca68861d9" (fun () ->
  let batch = "f98dc61963e2d2f9f569bb9ca68861d9" in
  Jit.install batch "user" "init_dynamic_clause" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "init_dynamic_clause1" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "dynamic_unit_clause" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  ())
