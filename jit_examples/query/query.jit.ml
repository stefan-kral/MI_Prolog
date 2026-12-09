[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o1 = Jit.op2 "//"
let o2 = Jit.op2 "*"
let m3 = Jit.module_ "user"



(* ==========================================================================
   user:area/2

   %% clause 0:  area(china,3380).
   %% clause 1:  area(india,1139).
   %% clause 2:  area(ussr,8708).
   %% clause 3:  area(usa,3609).
   %% clause 4:  area(indonesia,570).
   %% clause 5:  area(japan,148).
   %% clause 6:  area(brazil,3288).
   %% clause 7:  area(bangladesh,55).
   %% clause 8:  area(pakistan,311).
   %% clause 9:  area(w_germany,96).
   %% clause 10:  area(nigeria,373).
   %% clause 11:  area(mexico,764).
   %% clause 12:  area(uk,86).
   %% clause 13:  area(italy,116).
   %% clause 14:  area(france,213).
   %% clause 15:  area(philippines,90).
   %% clause 16:  area(thailand,200).
   %% clause 17:  area(turkey,296).
   %% clause 18:  area(egypt,386).
   %% clause 19:  area(spain,190).
   %% clause 20:  area(poland,121).
   %% clause 21:  area(s_korea,37).
   %% clause 22:  area(iran,628).
   %% clause 23:  area(ethiopia,350).
   %% clause 24:  area(argentina,1080).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c24 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "argentina" -> p2_c24_k a0 a1 ctx cc alt | "bangladesh" -> p2_c7_k a0 a1 ctx cc alt | "brazil" -> p2_c6_k a0 a1 ctx cc alt | "china" -> p2_c0_k a0 a1 ctx cc alt | "egypt" -> p2_c18_k a0 a1 ctx cc alt | "ethiopia" -> p2_c23_k a0 a1 ctx cc alt | "france" -> p2_c14_k a0 a1 ctx cc alt | "india" -> p2_c1_k a0 a1 ctx cc alt | "indonesia" -> p2_c4_k a0 a1 ctx cc alt | "iran" -> p2_c22_k a0 a1 ctx cc alt | "italy" -> p2_c13_k a0 a1 ctx cc alt | "japan" -> p2_c5_k a0 a1 ctx cc alt | "mexico" -> p2_c11_k a0 a1 ctx cc alt | "nigeria" -> p2_c10_k a0 a1 ctx cc alt | "pakistan" -> p2_c8_k a0 a1 ctx cc alt | "philippines" -> p2_c15_k a0 a1 ctx cc alt | "poland" -> p2_c20_k a0 a1 ctx cc alt | "s_korea" -> p2_c21_k a0 a1 ctx cc alt | "spain" -> p2_c19_k a0 a1 ctx cc alt | "thailand" -> p2_c16_k a0 a1 ctx cc alt | "turkey" -> p2_c17_k a0 a1 ctx cc alt | "uk" -> p2_c12_k a0 a1 ctx cc alt | "usa" -> p2_c3_k a0 a1 ctx cc alt | "ussr" -> p2_c2_k a0 a1 ctx cc alt | "w_germany" -> p2_c9_k a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  area(china,3380). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: china *)
  match Jit.match_atom a0 (`Atom "china" : plTerm) "china" with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3380 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (3380)) : plTerm) (Z.of_int (3380)) with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: china *)
and p2_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 3380 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (3380)) : plTerm) (Z.of_int (3380)) with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "china" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (3380)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  area(india,1139). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: india *)
  match Jit.match_atom a0 (`Atom "india" : plTerm) "india" with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1139 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1139)) : plTerm) (Z.of_int (1139)) with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: india *)
and p2_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 1139 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1139)) : plTerm) (Z.of_int (1139)) with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "india" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1139)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  area(ussr,8708). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ussr *)
  match Jit.match_atom a0 (`Atom "ussr" : plTerm) "ussr" with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 8708 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (8708)) : plTerm) (Z.of_int (8708)) with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: ussr *)
and p2_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 8708 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (8708)) : plTerm) (Z.of_int (8708)) with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ussr" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (8708)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  area(usa,3609). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: usa *)
  match Jit.match_atom a0 (`Atom "usa" : plTerm) "usa" with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3609 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (3609)) : plTerm) (Z.of_int (3609)) with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: usa *)
and p2_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 3609 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (3609)) : plTerm) (Z.of_int (3609)) with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "usa" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (3609)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  area(indonesia,570). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: indonesia *)
  match Jit.match_atom a0 (`Atom "indonesia" : plTerm) "indonesia" with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 570 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (570)) : plTerm) (Z.of_int (570)) with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: indonesia *)
and p2_c4_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 570 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (570)) : plTerm) (Z.of_int (570)) with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "indonesia" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (570)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  area(japan,148). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: japan *)
  match Jit.match_atom a0 (`Atom "japan" : plTerm) "japan" with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 148 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (148)) : plTerm) (Z.of_int (148)) with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: japan *)
and p2_c5_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 148 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (148)) : plTerm) (Z.of_int (148)) with
  | Fail -> plFail alt | Slow -> p2_c5_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "japan" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (148)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 6:  area(brazil,3288). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: brazil *)
  match Jit.match_atom a0 (`Atom "brazil" : plTerm) "brazil" with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 3288 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (3288)) : plTerm) (Z.of_int (3288)) with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: brazil *)
and p2_c6_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 3288 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (3288)) : plTerm) (Z.of_int (3288)) with
  | Fail -> plFail alt | Slow -> p2_c6_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "brazil" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (3288)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 7:  area(bangladesh,55). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: bangladesh *)
  match Jit.match_atom a0 (`Atom "bangladesh" : plTerm) "bangladesh" with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 55 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (55)) : plTerm) (Z.of_int (55)) with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: bangladesh *)
and p2_c7_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 55 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (55)) : plTerm) (Z.of_int (55)) with
  | Fail -> plFail alt | Slow -> p2_c7_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "bangladesh" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (55)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 8:  area(pakistan,311). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: pakistan *)
  match Jit.match_atom a0 (`Atom "pakistan" : plTerm) "pakistan" with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 311 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (311)) : plTerm) (Z.of_int (311)) with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: pakistan *)
and p2_c8_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 311 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (311)) : plTerm) (Z.of_int (311)) with
  | Fail -> plFail alt | Slow -> p2_c8_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "pakistan" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (311)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 9:  area(w_germany,96). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: w_germany *)
  match Jit.match_atom a0 (`Atom "w_germany" : plTerm) "w_germany" with
  | Fail -> plFail alt | Slow -> p2_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 96 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (96)) : plTerm) (Z.of_int (96)) with
  | Fail -> plFail alt | Slow -> p2_c9_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: w_germany *)
and p2_c9_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 96 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (96)) : plTerm) (Z.of_int (96)) with
  | Fail -> plFail alt | Slow -> p2_c9_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "w_germany" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (96)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 10:  area(nigeria,373). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nigeria *)
  match Jit.match_atom a0 (`Atom "nigeria" : plTerm) "nigeria" with
  | Fail -> plFail alt | Slow -> p2_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 373 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (373)) : plTerm) (Z.of_int (373)) with
  | Fail -> plFail alt | Slow -> p2_c10_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: nigeria *)
and p2_c10_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 373 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (373)) : plTerm) (Z.of_int (373)) with
  | Fail -> plFail alt | Slow -> p2_c10_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "nigeria" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (373)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 11:  area(mexico,764). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mexico *)
  match Jit.match_atom a0 (`Atom "mexico" : plTerm) "mexico" with
  | Fail -> plFail alt | Slow -> p2_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 764 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (764)) : plTerm) (Z.of_int (764)) with
  | Fail -> plFail alt | Slow -> p2_c11_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: mexico *)
and p2_c11_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 764 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (764)) : plTerm) (Z.of_int (764)) with
  | Fail -> plFail alt | Slow -> p2_c11_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c11_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "mexico" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (764)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 12:  area(uk,86). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: uk *)
  match Jit.match_atom a0 (`Atom "uk" : plTerm) "uk" with
  | Fail -> plFail alt | Slow -> p2_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 86 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (86)) : plTerm) (Z.of_int (86)) with
  | Fail -> plFail alt | Slow -> p2_c12_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: uk *)
and p2_c12_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 86 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (86)) : plTerm) (Z.of_int (86)) with
  | Fail -> plFail alt | Slow -> p2_c12_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c12_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "uk" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (86)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 13:  area(italy,116). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: italy *)
  match Jit.match_atom a0 (`Atom "italy" : plTerm) "italy" with
  | Fail -> plFail alt | Slow -> p2_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 116 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (116)) : plTerm) (Z.of_int (116)) with
  | Fail -> plFail alt | Slow -> p2_c13_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: italy *)
and p2_c13_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 116 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (116)) : plTerm) (Z.of_int (116)) with
  | Fail -> plFail alt | Slow -> p2_c13_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c13_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "italy" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (116)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 14:  area(france,213). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: france *)
  match Jit.match_atom a0 (`Atom "france" : plTerm) "france" with
  | Fail -> plFail alt | Slow -> p2_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 213 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (213)) : plTerm) (Z.of_int (213)) with
  | Fail -> plFail alt | Slow -> p2_c14_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: france *)
and p2_c14_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 213 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (213)) : plTerm) (Z.of_int (213)) with
  | Fail -> plFail alt | Slow -> p2_c14_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c14_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "france" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (213)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 15:  area(philippines,90). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: philippines *)
  match Jit.match_atom a0 (`Atom "philippines" : plTerm) "philippines" with
  | Fail -> plFail alt | Slow -> p2_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 90 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (90)) : plTerm) (Z.of_int (90)) with
  | Fail -> plFail alt | Slow -> p2_c15_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: philippines *)
and p2_c15_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 90 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (90)) : plTerm) (Z.of_int (90)) with
  | Fail -> plFail alt | Slow -> p2_c15_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c15_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "philippines" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (90)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 16:  area(thailand,200). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: thailand *)
  match Jit.match_atom a0 (`Atom "thailand" : plTerm) "thailand" with
  | Fail -> plFail alt | Slow -> p2_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 200 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (200)) : plTerm) (Z.of_int (200)) with
  | Fail -> plFail alt | Slow -> p2_c16_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: thailand *)
and p2_c16_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 200 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (200)) : plTerm) (Z.of_int (200)) with
  | Fail -> plFail alt | Slow -> p2_c16_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c16_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "thailand" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (200)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 17:  area(turkey,296). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: turkey *)
  match Jit.match_atom a0 (`Atom "turkey" : plTerm) "turkey" with
  | Fail -> plFail alt | Slow -> p2_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 296 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (296)) : plTerm) (Z.of_int (296)) with
  | Fail -> plFail alt | Slow -> p2_c17_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: turkey *)
and p2_c17_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 296 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (296)) : plTerm) (Z.of_int (296)) with
  | Fail -> plFail alt | Slow -> p2_c17_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c17_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "turkey" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (296)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 18:  area(egypt,386). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: egypt *)
  match Jit.match_atom a0 (`Atom "egypt" : plTerm) "egypt" with
  | Fail -> plFail alt | Slow -> p2_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 386 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (386)) : plTerm) (Z.of_int (386)) with
  | Fail -> plFail alt | Slow -> p2_c18_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: egypt *)
and p2_c18_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 386 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (386)) : plTerm) (Z.of_int (386)) with
  | Fail -> plFail alt | Slow -> p2_c18_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c18_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "egypt" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (386)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 19:  area(spain,190). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: spain *)
  match Jit.match_atom a0 (`Atom "spain" : plTerm) "spain" with
  | Fail -> plFail alt | Slow -> p2_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 190 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (190)) : plTerm) (Z.of_int (190)) with
  | Fail -> plFail alt | Slow -> p2_c19_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: spain *)
and p2_c19_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 190 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (190)) : plTerm) (Z.of_int (190)) with
  | Fail -> plFail alt | Slow -> p2_c19_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c19_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "spain" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (190)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 20:  area(poland,121). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: poland *)
  match Jit.match_atom a0 (`Atom "poland" : plTerm) "poland" with
  | Fail -> plFail alt | Slow -> p2_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 121 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (121)) : plTerm) (Z.of_int (121)) with
  | Fail -> plFail alt | Slow -> p2_c20_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: poland *)
and p2_c20_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 121 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (121)) : plTerm) (Z.of_int (121)) with
  | Fail -> plFail alt | Slow -> p2_c20_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c20_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "poland" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (121)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 21:  area(s_korea,37). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: s_korea *)
  match Jit.match_atom a0 (`Atom "s_korea" : plTerm) "s_korea" with
  | Fail -> plFail alt | Slow -> p2_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 37 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (37)) : plTerm) (Z.of_int (37)) with
  | Fail -> plFail alt | Slow -> p2_c21_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: s_korea *)
and p2_c21_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 37 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (37)) : plTerm) (Z.of_int (37)) with
  | Fail -> plFail alt | Slow -> p2_c21_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c21_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "s_korea" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (37)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 22:  area(iran,628). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iran *)
  match Jit.match_atom a0 (`Atom "iran" : plTerm) "iran" with
  | Fail -> plFail alt | Slow -> p2_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 628 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (628)) : plTerm) (Z.of_int (628)) with
  | Fail -> plFail alt | Slow -> p2_c22_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: iran *)
and p2_c22_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 628 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (628)) : plTerm) (Z.of_int (628)) with
  | Fail -> plFail alt | Slow -> p2_c22_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c22_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "iran" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (628)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 23:  area(ethiopia,350). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ethiopia *)
  match Jit.match_atom a0 (`Atom "ethiopia" : plTerm) "ethiopia" with
  | Fail -> plFail alt | Slow -> p2_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 350 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (350)) : plTerm) (Z.of_int (350)) with
  | Fail -> plFail alt | Slow -> p2_c23_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: ethiopia *)
and p2_c23_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 350 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (350)) : plTerm) (Z.of_int (350)) with
  | Fail -> plFail alt | Slow -> p2_c23_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c23_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ethiopia" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (350)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 24:  area(argentina,1080). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: argentina *)
  match Jit.match_atom a0 (`Atom "argentina" : plTerm) "argentina" with
  | Fail -> plFail alt | Slow -> p2_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1080 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1080)) : plTerm) (Z.of_int (1080)) with
  | Fail -> plFail alt | Slow -> p2_c24_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: argentina *)
and p2_c24_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p2_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 1080 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1080)) : plTerm) (Z.of_int (1080)) with
  | Fail -> plFail alt | Slow -> p2_c24_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c24_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "argentina" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1080)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:pop/2

   %% clause 0:  pop(china,8250).
   %% clause 1:  pop(india,5863).
   %% clause 2:  pop(ussr,2521).
   %% clause 3:  pop(usa,2119).
   %% clause 4:  pop(indonesia,1276).
   %% clause 5:  pop(japan,1097).
   %% clause 6:  pop(brazil,1042).
   %% clause 7:  pop(bangladesh,750).
   %% clause 8:  pop(pakistan,682).
   %% clause 9:  pop(w_germany,620).
   %% clause 10:  pop(nigeria,613).
   %% clause 11:  pop(mexico,581).
   %% clause 12:  pop(uk,559).
   %% clause 13:  pop(italy,554).
   %% clause 14:  pop(france,525).
   %% clause 15:  pop(philippines,415).
   %% clause 16:  pop(thailand,410).
   %% clause 17:  pop(turkey,383).
   %% clause 18:  pop(egypt,364).
   %% clause 19:  pop(spain,352).
   %% clause 20:  pop(poland,337).
   %% clause 21:  pop(s_korea,335).
   %% clause 22:  pop(iran,320).
   %% clause 23:  pop(ethiopia,272).
   %% clause 24:  pop(argentina,251).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c24 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "argentina" -> p3_c24_k a0 a1 ctx cc alt | "bangladesh" -> p3_c7_k a0 a1 ctx cc alt | "brazil" -> p3_c6_k a0 a1 ctx cc alt | "china" -> p3_c0_k a0 a1 ctx cc alt | "egypt" -> p3_c18_k a0 a1 ctx cc alt | "ethiopia" -> p3_c23_k a0 a1 ctx cc alt | "france" -> p3_c14_k a0 a1 ctx cc alt | "india" -> p3_c1_k a0 a1 ctx cc alt | "indonesia" -> p3_c4_k a0 a1 ctx cc alt | "iran" -> p3_c22_k a0 a1 ctx cc alt | "italy" -> p3_c13_k a0 a1 ctx cc alt | "japan" -> p3_c5_k a0 a1 ctx cc alt | "mexico" -> p3_c11_k a0 a1 ctx cc alt | "nigeria" -> p3_c10_k a0 a1 ctx cc alt | "pakistan" -> p3_c8_k a0 a1 ctx cc alt | "philippines" -> p3_c15_k a0 a1 ctx cc alt | "poland" -> p3_c20_k a0 a1 ctx cc alt | "s_korea" -> p3_c21_k a0 a1 ctx cc alt | "spain" -> p3_c19_k a0 a1 ctx cc alt | "thailand" -> p3_c16_k a0 a1 ctx cc alt | "turkey" -> p3_c17_k a0 a1 ctx cc alt | "uk" -> p3_c12_k a0 a1 ctx cc alt | "usa" -> p3_c3_k a0 a1 ctx cc alt | "ussr" -> p3_c2_k a0 a1 ctx cc alt | "w_germany" -> p3_c9_k a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  pop(china,8250). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: china *)
  match Jit.match_atom a0 (`Atom "china" : plTerm) "china" with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 8250 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (8250)) : plTerm) (Z.of_int (8250)) with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: china *)
and p3_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 8250 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (8250)) : plTerm) (Z.of_int (8250)) with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "china" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (8250)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  pop(india,5863). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: india *)
  match Jit.match_atom a0 (`Atom "india" : plTerm) "india" with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 5863 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (5863)) : plTerm) (Z.of_int (5863)) with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: india *)
and p3_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 5863 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (5863)) : plTerm) (Z.of_int (5863)) with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "india" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (5863)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  pop(ussr,2521). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ussr *)
  match Jit.match_atom a0 (`Atom "ussr" : plTerm) "ussr" with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 2521 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (2521)) : plTerm) (Z.of_int (2521)) with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: ussr *)
and p3_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 2521 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (2521)) : plTerm) (Z.of_int (2521)) with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ussr" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (2521)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  pop(usa,2119). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: usa *)
  match Jit.match_atom a0 (`Atom "usa" : plTerm) "usa" with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 2119 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (2119)) : plTerm) (Z.of_int (2119)) with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: usa *)
and p3_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 2119 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (2119)) : plTerm) (Z.of_int (2119)) with
  | Fail -> plFail alt | Slow -> p3_c3_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "usa" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (2119)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  pop(indonesia,1276). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: indonesia *)
  match Jit.match_atom a0 (`Atom "indonesia" : plTerm) "indonesia" with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1276 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1276)) : plTerm) (Z.of_int (1276)) with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: indonesia *)
and p3_c4_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 1276 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1276)) : plTerm) (Z.of_int (1276)) with
  | Fail -> plFail alt | Slow -> p3_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "indonesia" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1276)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 5:  pop(japan,1097). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: japan *)
  match Jit.match_atom a0 (`Atom "japan" : plTerm) "japan" with
  | Fail -> plFail alt | Slow -> p3_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1097 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1097)) : plTerm) (Z.of_int (1097)) with
  | Fail -> plFail alt | Slow -> p3_c5_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: japan *)
and p3_c5_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 1097 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1097)) : plTerm) (Z.of_int (1097)) with
  | Fail -> plFail alt | Slow -> p3_c5_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c5_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "japan" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1097)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 6:  pop(brazil,1042). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: brazil *)
  match Jit.match_atom a0 (`Atom "brazil" : plTerm) "brazil" with
  | Fail -> plFail alt | Slow -> p3_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 1042 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1042)) : plTerm) (Z.of_int (1042)) with
  | Fail -> plFail alt | Slow -> p3_c6_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: brazil *)
and p3_c6_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 1042 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (1042)) : plTerm) (Z.of_int (1042)) with
  | Fail -> plFail alt | Slow -> p3_c6_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c6_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "brazil" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (1042)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 7:  pop(bangladesh,750). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: bangladesh *)
  match Jit.match_atom a0 (`Atom "bangladesh" : plTerm) "bangladesh" with
  | Fail -> plFail alt | Slow -> p3_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 750 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (750)) : plTerm) (Z.of_int (750)) with
  | Fail -> plFail alt | Slow -> p3_c7_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: bangladesh *)
and p3_c7_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 750 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (750)) : plTerm) (Z.of_int (750)) with
  | Fail -> plFail alt | Slow -> p3_c7_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c7_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "bangladesh" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (750)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 8:  pop(pakistan,682). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: pakistan *)
  match Jit.match_atom a0 (`Atom "pakistan" : plTerm) "pakistan" with
  | Fail -> plFail alt | Slow -> p3_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 682 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (682)) : plTerm) (Z.of_int (682)) with
  | Fail -> plFail alt | Slow -> p3_c8_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: pakistan *)
and p3_c8_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 682 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (682)) : plTerm) (Z.of_int (682)) with
  | Fail -> plFail alt | Slow -> p3_c8_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c8_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "pakistan" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (682)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 9:  pop(w_germany,620). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: w_germany *)
  match Jit.match_atom a0 (`Atom "w_germany" : plTerm) "w_germany" with
  | Fail -> plFail alt | Slow -> p3_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 620 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (620)) : plTerm) (Z.of_int (620)) with
  | Fail -> plFail alt | Slow -> p3_c9_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: w_germany *)
and p3_c9_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 620 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (620)) : plTerm) (Z.of_int (620)) with
  | Fail -> plFail alt | Slow -> p3_c9_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c9_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "w_germany" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (620)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 10:  pop(nigeria,613). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nigeria *)
  match Jit.match_atom a0 (`Atom "nigeria" : plTerm) "nigeria" with
  | Fail -> plFail alt | Slow -> p3_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 613 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (613)) : plTerm) (Z.of_int (613)) with
  | Fail -> plFail alt | Slow -> p3_c10_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: nigeria *)
and p3_c10_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 613 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (613)) : plTerm) (Z.of_int (613)) with
  | Fail -> plFail alt | Slow -> p3_c10_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c10_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "nigeria" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (613)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 11:  pop(mexico,581). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mexico *)
  match Jit.match_atom a0 (`Atom "mexico" : plTerm) "mexico" with
  | Fail -> plFail alt | Slow -> p3_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 581 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (581)) : plTerm) (Z.of_int (581)) with
  | Fail -> plFail alt | Slow -> p3_c11_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: mexico *)
and p3_c11_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 581 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (581)) : plTerm) (Z.of_int (581)) with
  | Fail -> plFail alt | Slow -> p3_c11_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c11_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "mexico" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (581)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 12:  pop(uk,559). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: uk *)
  match Jit.match_atom a0 (`Atom "uk" : plTerm) "uk" with
  | Fail -> plFail alt | Slow -> p3_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 559 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (559)) : plTerm) (Z.of_int (559)) with
  | Fail -> plFail alt | Slow -> p3_c12_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: uk *)
and p3_c12_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 559 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (559)) : plTerm) (Z.of_int (559)) with
  | Fail -> plFail alt | Slow -> p3_c12_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c12_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "uk" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (559)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 13:  pop(italy,554). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: italy *)
  match Jit.match_atom a0 (`Atom "italy" : plTerm) "italy" with
  | Fail -> plFail alt | Slow -> p3_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 554 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (554)) : plTerm) (Z.of_int (554)) with
  | Fail -> plFail alt | Slow -> p3_c13_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: italy *)
and p3_c13_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 554 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (554)) : plTerm) (Z.of_int (554)) with
  | Fail -> plFail alt | Slow -> p3_c13_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c13_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "italy" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (554)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 14:  pop(france,525). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: france *)
  match Jit.match_atom a0 (`Atom "france" : plTerm) "france" with
  | Fail -> plFail alt | Slow -> p3_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 525 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (525)) : plTerm) (Z.of_int (525)) with
  | Fail -> plFail alt | Slow -> p3_c14_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: france *)
and p3_c14_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 525 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (525)) : plTerm) (Z.of_int (525)) with
  | Fail -> plFail alt | Slow -> p3_c14_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c14_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "france" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (525)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 15:  pop(philippines,415). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: philippines *)
  match Jit.match_atom a0 (`Atom "philippines" : plTerm) "philippines" with
  | Fail -> plFail alt | Slow -> p3_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 415 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (415)) : plTerm) (Z.of_int (415)) with
  | Fail -> plFail alt | Slow -> p3_c15_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: philippines *)
and p3_c15_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 415 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (415)) : plTerm) (Z.of_int (415)) with
  | Fail -> plFail alt | Slow -> p3_c15_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c15_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "philippines" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (415)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 16:  pop(thailand,410). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: thailand *)
  match Jit.match_atom a0 (`Atom "thailand" : plTerm) "thailand" with
  | Fail -> plFail alt | Slow -> p3_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 410 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (410)) : plTerm) (Z.of_int (410)) with
  | Fail -> plFail alt | Slow -> p3_c16_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: thailand *)
and p3_c16_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 410 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (410)) : plTerm) (Z.of_int (410)) with
  | Fail -> plFail alt | Slow -> p3_c16_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c16_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "thailand" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (410)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 17:  pop(turkey,383). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: turkey *)
  match Jit.match_atom a0 (`Atom "turkey" : plTerm) "turkey" with
  | Fail -> plFail alt | Slow -> p3_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 383 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (383)) : plTerm) (Z.of_int (383)) with
  | Fail -> plFail alt | Slow -> p3_c17_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: turkey *)
and p3_c17_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 383 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (383)) : plTerm) (Z.of_int (383)) with
  | Fail -> plFail alt | Slow -> p3_c17_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c17_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "turkey" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (383)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 18:  pop(egypt,364). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: egypt *)
  match Jit.match_atom a0 (`Atom "egypt" : plTerm) "egypt" with
  | Fail -> plFail alt | Slow -> p3_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 364 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (364)) : plTerm) (Z.of_int (364)) with
  | Fail -> plFail alt | Slow -> p3_c18_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: egypt *)
and p3_c18_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 364 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (364)) : plTerm) (Z.of_int (364)) with
  | Fail -> plFail alt | Slow -> p3_c18_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c18_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "egypt" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (364)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 19:  pop(spain,352). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: spain *)
  match Jit.match_atom a0 (`Atom "spain" : plTerm) "spain" with
  | Fail -> plFail alt | Slow -> p3_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 352 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (352)) : plTerm) (Z.of_int (352)) with
  | Fail -> plFail alt | Slow -> p3_c19_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: spain *)
and p3_c19_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 352 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (352)) : plTerm) (Z.of_int (352)) with
  | Fail -> plFail alt | Slow -> p3_c19_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c19_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "spain" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (352)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 20:  pop(poland,337). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: poland *)
  match Jit.match_atom a0 (`Atom "poland" : plTerm) "poland" with
  | Fail -> plFail alt | Slow -> p3_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 337 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (337)) : plTerm) (Z.of_int (337)) with
  | Fail -> plFail alt | Slow -> p3_c20_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: poland *)
and p3_c20_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 337 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (337)) : plTerm) (Z.of_int (337)) with
  | Fail -> plFail alt | Slow -> p3_c20_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c20_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "poland" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (337)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 21:  pop(s_korea,335). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: s_korea *)
  match Jit.match_atom a0 (`Atom "s_korea" : plTerm) "s_korea" with
  | Fail -> plFail alt | Slow -> p3_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 335 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (335)) : plTerm) (Z.of_int (335)) with
  | Fail -> plFail alt | Slow -> p3_c21_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: s_korea *)
and p3_c21_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 335 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (335)) : plTerm) (Z.of_int (335)) with
  | Fail -> plFail alt | Slow -> p3_c21_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c21_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "s_korea" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (335)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 22:  pop(iran,320). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iran *)
  match Jit.match_atom a0 (`Atom "iran" : plTerm) "iran" with
  | Fail -> plFail alt | Slow -> p3_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 320 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (320)) : plTerm) (Z.of_int (320)) with
  | Fail -> plFail alt | Slow -> p3_c22_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: iran *)
and p3_c22_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 320 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (320)) : plTerm) (Z.of_int (320)) with
  | Fail -> plFail alt | Slow -> p3_c22_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c22_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "iran" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (320)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 23:  pop(ethiopia,272). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: ethiopia *)
  match Jit.match_atom a0 (`Atom "ethiopia" : plTerm) "ethiopia" with
  | Fail -> plFail alt | Slow -> p3_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 272 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (272)) : plTerm) (Z.of_int (272)) with
  | Fail -> plFail alt | Slow -> p3_c23_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: ethiopia *)
and p3_c23_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 272 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (272)) : plTerm) (Z.of_int (272)) with
  | Fail -> plFail alt | Slow -> p3_c23_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c23_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ethiopia" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (272)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 24:  pop(argentina,251). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: argentina *)
  match Jit.match_atom a0 (`Atom "argentina" : plTerm) "argentina" with
  | Fail -> plFail alt | Slow -> p3_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: 251 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (251)) : plTerm) (Z.of_int (251)) with
  | Fail -> plFail alt | Slow -> p3_c24_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: argentina *)
and p3_c24_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: 251 *)
  match Jit.match_small_int a1 (`Int (Z.of_int (251)) : plTerm) (Z.of_int (251)) with
  | Fail -> plFail alt | Slow -> p3_c24_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c24_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "argentina" : plTerm) (fun alt -> Jit.unify a1 (`Int (Z.of_int (251)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:density/2

   %% clause 0:  density(V1,V0):-pop(V1,V3),area(V1,V2),V0 is V3*100//V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 ctx cc alt

(* clause 0:  density(V1,V0):-pop(V1,V3),area(V1,V2),V0 is V3*100//V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in 
  (* jit: pop(V1,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: area(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0 is V3*100//V2 => inline_is(general,unified) *)
      (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (100)) : is_number) in o2 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o1 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:query/1

   %% clause 0:  query(quad(V0,V1,V2,V3)):-density(V0,V1),density(V2,V3),V1>V3,V5 is 20*V1,V4 is 21*V3,V5<V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("quad", 4) -> p4_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  query(quad(V0,V1,V2,V3)):-density(V0,V1),density(V2,V3),V1>V3,V5 is 20*V1,V4 is 21*V3,V5<V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: quad(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("quad", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "quad" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 ctx cc alt | Ok ->
  p4_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: density(V0,V1) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: density(V2,V3) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk4 = (fun alt ->
      (* jit: V5 is 20*V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.mul (Z.of_int (20)) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (20)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V4 is 21*V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (try Some (Z.mul (Z.of_int (21)) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (21)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V5<V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then cc alt else plFail alt) in general ())) alt)) alt)) in (* jit: V1>V3 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk4 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v3) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk4 alt else plFail alt) in general ()))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-query(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-query(V0). *)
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
  (* jit: query(V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "c48892bee1baec84f630e269e802c018" (fun () ->
  let batch = "c48892bee1baec84f630e269e802c018" in
  Jit.install batch "user" "density" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "area" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "pop" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "query" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
