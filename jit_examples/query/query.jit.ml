[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o1 = Jit.op2 "//"
let o2 = Jit.op2 "*"
let m3 = Jit.module_ "user"
(* user:area/2: keys of arguments 2..2 *)
let k29 : Jit.clause_index = Jit.clause_index [|
  [| Some (Jit.FK_int (Z.of_int (3380))) |];
  [| Some (Jit.FK_int (Z.of_int (1139))) |];
  [| Some (Jit.FK_int (Z.of_int (8708))) |];
  [| Some (Jit.FK_int (Z.of_int (3609))) |];
  [| Some (Jit.FK_int (Z.of_int (570))) |];
  [| Some (Jit.FK_int (Z.of_int (148))) |];
  [| Some (Jit.FK_int (Z.of_int (3288))) |];
  [| Some (Jit.FK_int (Z.of_int (55))) |];
  [| Some (Jit.FK_int (Z.of_int (311))) |];
  [| Some (Jit.FK_int (Z.of_int (96))) |];
  [| Some (Jit.FK_int (Z.of_int (373))) |];
  [| Some (Jit.FK_int (Z.of_int (764))) |];
  [| Some (Jit.FK_int (Z.of_int (86))) |];
  [| Some (Jit.FK_int (Z.of_int (116))) |];
  [| Some (Jit.FK_int (Z.of_int (213))) |];
  [| Some (Jit.FK_int (Z.of_int (90))) |];
  [| Some (Jit.FK_int (Z.of_int (200))) |];
  [| Some (Jit.FK_int (Z.of_int (296))) |];
  [| Some (Jit.FK_int (Z.of_int (386))) |];
  [| Some (Jit.FK_int (Z.of_int (190))) |];
  [| Some (Jit.FK_int (Z.of_int (121))) |];
  [| Some (Jit.FK_int (Z.of_int (37))) |];
  [| Some (Jit.FK_int (Z.of_int (628))) |];
  [| Some (Jit.FK_int (Z.of_int (350))) |];
  [| Some (Jit.FK_int (Z.of_int (1080))) |];
|]
let k30 : int array = Jit.iota 25
(* user:pop/2: keys of arguments 2..2 *)
let k56 : Jit.clause_index = Jit.clause_index [|
  [| Some (Jit.FK_int (Z.of_int (8250))) |];
  [| Some (Jit.FK_int (Z.of_int (5863))) |];
  [| Some (Jit.FK_int (Z.of_int (2521))) |];
  [| Some (Jit.FK_int (Z.of_int (2119))) |];
  [| Some (Jit.FK_int (Z.of_int (1276))) |];
  [| Some (Jit.FK_int (Z.of_int (1097))) |];
  [| Some (Jit.FK_int (Z.of_int (1042))) |];
  [| Some (Jit.FK_int (Z.of_int (750))) |];
  [| Some (Jit.FK_int (Z.of_int (682))) |];
  [| Some (Jit.FK_int (Z.of_int (620))) |];
  [| Some (Jit.FK_int (Z.of_int (613))) |];
  [| Some (Jit.FK_int (Z.of_int (581))) |];
  [| Some (Jit.FK_int (Z.of_int (559))) |];
  [| Some (Jit.FK_int (Z.of_int (554))) |];
  [| Some (Jit.FK_int (Z.of_int (525))) |];
  [| Some (Jit.FK_int (Z.of_int (415))) |];
  [| Some (Jit.FK_int (Z.of_int (410))) |];
  [| Some (Jit.FK_int (Z.of_int (383))) |];
  [| Some (Jit.FK_int (Z.of_int (364))) |];
  [| Some (Jit.FK_int (Z.of_int (352))) |];
  [| Some (Jit.FK_int (Z.of_int (337))) |];
  [| Some (Jit.FK_int (Z.of_int (335))) |];
  [| Some (Jit.FK_int (Z.of_int (320))) |];
  [| Some (Jit.FK_int (Z.of_int (272))) |];
  [| Some (Jit.FK_int (Z.of_int (251))) |];
|]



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
  match !pending_wakeups with _ :: _ -> p2_t2 k30 0 a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let cands = Jit.clause_candidates k29 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p2_t0 cands 0 v a0 a1 ctx cc alt)
  | #is_var -> (let cands = Jit.clause_candidates k29 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p2_t1 cands 0 a0 a1 ctx cc alt)
  | `Atom s -> (match s with "argentina" -> p2_c24_k a0 a1 ctx cc alt | "bangladesh" -> p2_c7_k a0 a1 ctx cc alt | "brazil" -> p2_c6_k a0 a1 ctx cc alt | "china" -> p2_c0_k a0 a1 ctx cc alt | "egypt" -> p2_c18_k a0 a1 ctx cc alt | "ethiopia" -> p2_c23_k a0 a1 ctx cc alt | "france" -> p2_c14_k a0 a1 ctx cc alt | "india" -> p2_c1_k a0 a1 ctx cc alt | "indonesia" -> p2_c4_k a0 a1 ctx cc alt | "iran" -> p2_c22_k a0 a1 ctx cc alt | "italy" -> p2_c13_k a0 a1 ctx cc alt | "japan" -> p2_c5_k a0 a1 ctx cc alt | "mexico" -> p2_c11_k a0 a1 ctx cc alt | "nigeria" -> p2_c10_k a0 a1 ctx cc alt | "pakistan" -> p2_c8_k a0 a1 ctx cc alt | "philippines" -> p2_c15_k a0 a1 ctx cc alt | "poland" -> p2_c20_k a0 a1 ctx cc alt | "s_korea" -> p2_c21_k a0 a1 ctx cc alt | "spain" -> p2_c19_k a0 a1 ctx cc alt | "thailand" -> p2_c16_k a0 a1 ctx cc alt | "turkey" -> p2_c17_k a0 a1 ctx cc alt | "uk" -> p2_c12_k a0 a1 ctx cc alt | "usa" -> p2_c3_k a0 a1 ctx cc alt | "ussr" -> p2_c2_k a0 a1 ctx cc alt | "w_germany" -> p2_c9_k a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt
(* long candidate lists: one choicepoint closure of constant size per clause *)
and p2_t0 (cands:int array) i v a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p2_t0 cands (i + 1) v a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> (Jit.bind_plain v (`Atom "china" : plTerm); p2_c0_k a0 a1 ctx cc alt)
  | 1 -> (Jit.bind_plain v (`Atom "india" : plTerm); p2_c1_k a0 a1 ctx cc alt)
  | 2 -> (Jit.bind_plain v (`Atom "ussr" : plTerm); p2_c2_k a0 a1 ctx cc alt)
  | 3 -> (Jit.bind_plain v (`Atom "usa" : plTerm); p2_c3_k a0 a1 ctx cc alt)
  | 4 -> (Jit.bind_plain v (`Atom "indonesia" : plTerm); p2_c4_k a0 a1 ctx cc alt)
  | 5 -> (Jit.bind_plain v (`Atom "japan" : plTerm); p2_c5_k a0 a1 ctx cc alt)
  | 6 -> (Jit.bind_plain v (`Atom "brazil" : plTerm); p2_c6_k a0 a1 ctx cc alt)
  | 7 -> (Jit.bind_plain v (`Atom "bangladesh" : plTerm); p2_c7_k a0 a1 ctx cc alt)
  | 8 -> (Jit.bind_plain v (`Atom "pakistan" : plTerm); p2_c8_k a0 a1 ctx cc alt)
  | 9 -> (Jit.bind_plain v (`Atom "w_germany" : plTerm); p2_c9_k a0 a1 ctx cc alt)
  | 10 -> (Jit.bind_plain v (`Atom "nigeria" : plTerm); p2_c10_k a0 a1 ctx cc alt)
  | 11 -> (Jit.bind_plain v (`Atom "mexico" : plTerm); p2_c11_k a0 a1 ctx cc alt)
  | 12 -> (Jit.bind_plain v (`Atom "uk" : plTerm); p2_c12_k a0 a1 ctx cc alt)
  | 13 -> (Jit.bind_plain v (`Atom "italy" : plTerm); p2_c13_k a0 a1 ctx cc alt)
  | 14 -> (Jit.bind_plain v (`Atom "france" : plTerm); p2_c14_k a0 a1 ctx cc alt)
  | 15 -> (Jit.bind_plain v (`Atom "philippines" : plTerm); p2_c15_k a0 a1 ctx cc alt)
  | 16 -> (Jit.bind_plain v (`Atom "thailand" : plTerm); p2_c16_k a0 a1 ctx cc alt)
  | 17 -> (Jit.bind_plain v (`Atom "turkey" : plTerm); p2_c17_k a0 a1 ctx cc alt)
  | 18 -> (Jit.bind_plain v (`Atom "egypt" : plTerm); p2_c18_k a0 a1 ctx cc alt)
  | 19 -> (Jit.bind_plain v (`Atom "spain" : plTerm); p2_c19_k a0 a1 ctx cc alt)
  | 20 -> (Jit.bind_plain v (`Atom "poland" : plTerm); p2_c20_k a0 a1 ctx cc alt)
  | 21 -> (Jit.bind_plain v (`Atom "s_korea" : plTerm); p2_c21_k a0 a1 ctx cc alt)
  | 22 -> (Jit.bind_plain v (`Atom "iran" : plTerm); p2_c22_k a0 a1 ctx cc alt)
  | 23 -> (Jit.bind_plain v (`Atom "ethiopia" : plTerm); p2_c23_k a0 a1 ctx cc alt)
  | 24 -> (Jit.bind_plain v (`Atom "argentina" : plTerm); p2_c24_k a0 a1 ctx cc alt)
  | _ -> assert false
and p2_t1 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p2_t1 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p2_c0 a0 a1 ctx cc alt
  | 1 -> p2_c1 a0 a1 ctx cc alt
  | 2 -> p2_c2 a0 a1 ctx cc alt
  | 3 -> p2_c3 a0 a1 ctx cc alt
  | 4 -> p2_c4 a0 a1 ctx cc alt
  | 5 -> p2_c5 a0 a1 ctx cc alt
  | 6 -> p2_c6 a0 a1 ctx cc alt
  | 7 -> p2_c7 a0 a1 ctx cc alt
  | 8 -> p2_c8 a0 a1 ctx cc alt
  | 9 -> p2_c9 a0 a1 ctx cc alt
  | 10 -> p2_c10 a0 a1 ctx cc alt
  | 11 -> p2_c11 a0 a1 ctx cc alt
  | 12 -> p2_c12 a0 a1 ctx cc alt
  | 13 -> p2_c13 a0 a1 ctx cc alt
  | 14 -> p2_c14 a0 a1 ctx cc alt
  | 15 -> p2_c15 a0 a1 ctx cc alt
  | 16 -> p2_c16 a0 a1 ctx cc alt
  | 17 -> p2_c17 a0 a1 ctx cc alt
  | 18 -> p2_c18 a0 a1 ctx cc alt
  | 19 -> p2_c19 a0 a1 ctx cc alt
  | 20 -> p2_c20 a0 a1 ctx cc alt
  | 21 -> p2_c21 a0 a1 ctx cc alt
  | 22 -> p2_c22 a0 a1 ctx cc alt
  | 23 -> p2_c23 a0 a1 ctx cc alt
  | 24 -> p2_c24 a0 a1 ctx cc alt
  | _ -> assert false
and p2_t2 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p2_t2 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p2_c0_slow a0 a1 ctx cc alt
  | 1 -> p2_c1_slow a0 a1 ctx cc alt
  | 2 -> p2_c2_slow a0 a1 ctx cc alt
  | 3 -> p2_c3_slow a0 a1 ctx cc alt
  | 4 -> p2_c4_slow a0 a1 ctx cc alt
  | 5 -> p2_c5_slow a0 a1 ctx cc alt
  | 6 -> p2_c6_slow a0 a1 ctx cc alt
  | 7 -> p2_c7_slow a0 a1 ctx cc alt
  | 8 -> p2_c8_slow a0 a1 ctx cc alt
  | 9 -> p2_c9_slow a0 a1 ctx cc alt
  | 10 -> p2_c10_slow a0 a1 ctx cc alt
  | 11 -> p2_c11_slow a0 a1 ctx cc alt
  | 12 -> p2_c12_slow a0 a1 ctx cc alt
  | 13 -> p2_c13_slow a0 a1 ctx cc alt
  | 14 -> p2_c14_slow a0 a1 ctx cc alt
  | 15 -> p2_c15_slow a0 a1 ctx cc alt
  | 16 -> p2_c16_slow a0 a1 ctx cc alt
  | 17 -> p2_c17_slow a0 a1 ctx cc alt
  | 18 -> p2_c18_slow a0 a1 ctx cc alt
  | 19 -> p2_c19_slow a0 a1 ctx cc alt
  | 20 -> p2_c20_slow a0 a1 ctx cc alt
  | 21 -> p2_c21_slow a0 a1 ctx cc alt
  | 22 -> p2_c22_slow a0 a1 ctx cc alt
  | 23 -> p2_c23_slow a0 a1 ctx cc alt
  | 24 -> p2_c24_slow a0 a1 ctx cc alt
  | _ -> assert false

(* clause 0:  area(china,3380). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 1: china *)
  let[@local] ok4 () =
  (* arg 2: 3380 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (3380)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3380)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "china" || Stdlib.String.equal a "china" then ok4 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "china" : plTerm); ok4 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: china *)
and p2_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 2: 3380 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (3380)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3380)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "china" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (3380)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  area(india,1139). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 ctx cc alt in
  (* arg 1: india *)
  let[@local] ok5 () =
  (* arg 2: 1139 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1139)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1139)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "india" || Stdlib.String.equal a "india" then ok5 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "india" : plTerm); ok5 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: india *)
and p2_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c1_slow a0 a1 ctx cc alt in
  (* arg 2: 1139 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1139)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1139)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "india" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1139)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  area(ussr,8708). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 a1 ctx cc alt in
  (* arg 1: ussr *)
  let[@local] ok6 () =
  (* arg 2: 8708 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (8708)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8708)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "ussr" || Stdlib.String.equal a "ussr" then ok6 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "ussr" : plTerm); ok6 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ussr *)
and p2_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c2_slow a0 a1 ctx cc alt in
  (* arg 2: 8708 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (8708)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8708)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "ussr" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (8708)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  area(usa,3609). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c3_slow a0 a1 ctx cc alt in
  (* arg 1: usa *)
  let[@local] ok7 () =
  (* arg 2: 3609 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (3609)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3609)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "usa" || Stdlib.String.equal a "usa" then ok7 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "usa" : plTerm); ok7 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: usa *)
and p2_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c3_slow a0 a1 ctx cc alt in
  (* arg 2: 3609 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (3609)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3609)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "usa" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (3609)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  area(indonesia,570). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c4_slow a0 a1 ctx cc alt in
  (* arg 1: indonesia *)
  let[@local] ok8 () =
  (* arg 2: 570 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (570)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (570)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "indonesia" || Stdlib.String.equal a "indonesia" then ok8 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "indonesia" : plTerm); ok8 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: indonesia *)
and p2_c4_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c4_slow a0 a1 ctx cc alt in
  (* arg 2: 570 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (570)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (570)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "indonesia" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (570)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  area(japan,148). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c5_slow a0 a1 ctx cc alt in
  (* arg 1: japan *)
  let[@local] ok9 () =
  (* arg 2: 148 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (148)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (148)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "japan" || Stdlib.String.equal a "japan" then ok9 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "japan" : plTerm); ok9 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: japan *)
and p2_c5_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c5_slow a0 a1 ctx cc alt in
  (* arg 2: 148 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (148)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (148)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "japan" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (148)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  area(brazil,3288). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c6_slow a0 a1 ctx cc alt in
  (* arg 1: brazil *)
  let[@local] ok10 () =
  (* arg 2: 3288 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (3288)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3288)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "brazil" || Stdlib.String.equal a "brazil" then ok10 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "brazil" : plTerm); ok10 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: brazil *)
and p2_c6_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c6_slow a0 a1 ctx cc alt in
  (* arg 2: 3288 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (3288)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (3288)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "brazil" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (3288)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 7:  area(bangladesh,55). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c7_slow a0 a1 ctx cc alt in
  (* arg 1: bangladesh *)
  let[@local] ok11 () =
  (* arg 2: 55 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (55)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (55)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "bangladesh" || Stdlib.String.equal a "bangladesh" then ok11 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "bangladesh" : plTerm); ok11 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: bangladesh *)
and p2_c7_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c7_slow a0 a1 ctx cc alt in
  (* arg 2: 55 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (55)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (55)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "bangladesh" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (55)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 8:  area(pakistan,311). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c8_slow a0 a1 ctx cc alt in
  (* arg 1: pakistan *)
  let[@local] ok12 () =
  (* arg 2: 311 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (311)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (311)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "pakistan" || Stdlib.String.equal a "pakistan" then ok12 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "pakistan" : plTerm); ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: pakistan *)
and p2_c8_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c8_slow a0 a1 ctx cc alt in
  (* arg 2: 311 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (311)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (311)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "pakistan" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (311)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 9:  area(w_germany,96). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c9 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c9_slow a0 a1 ctx cc alt in
  (* arg 1: w_germany *)
  let[@local] ok13 () =
  (* arg 2: 96 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (96)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (96)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "w_germany" || Stdlib.String.equal a "w_germany" then ok13 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "w_germany" : plTerm); ok13 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: w_germany *)
and p2_c9_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c9_slow a0 a1 ctx cc alt in
  (* arg 2: 96 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (96)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (96)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c9_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "w_germany" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (96)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 10:  area(nigeria,373). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c10 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c10_slow a0 a1 ctx cc alt in
  (* arg 1: nigeria *)
  let[@local] ok14 () =
  (* arg 2: 373 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (373)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (373)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "nigeria" || Stdlib.String.equal a "nigeria" then ok14 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "nigeria" : plTerm); ok14 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: nigeria *)
and p2_c10_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c10_slow a0 a1 ctx cc alt in
  (* arg 2: 373 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (373)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (373)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c10_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "nigeria" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (373)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 11:  area(mexico,764). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c11 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c11_slow a0 a1 ctx cc alt in
  (* arg 1: mexico *)
  let[@local] ok15 () =
  (* arg 2: 764 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (764)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (764)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "mexico" || Stdlib.String.equal a "mexico" then ok15 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "mexico" : plTerm); ok15 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: mexico *)
and p2_c11_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c11_slow a0 a1 ctx cc alt in
  (* arg 2: 764 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (764)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (764)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c11_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "mexico" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (764)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 12:  area(uk,86). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c12 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c12_slow a0 a1 ctx cc alt in
  (* arg 1: uk *)
  let[@local] ok16 () =
  (* arg 2: 86 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (86)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (86)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "uk" || Stdlib.String.equal a "uk" then ok16 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "uk" : plTerm); ok16 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: uk *)
and p2_c12_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c12_slow a0 a1 ctx cc alt in
  (* arg 2: 86 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (86)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (86)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c12_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "uk" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (86)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 13:  area(italy,116). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c13 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c13_slow a0 a1 ctx cc alt in
  (* arg 1: italy *)
  let[@local] ok17 () =
  (* arg 2: 116 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (116)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (116)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "italy" || Stdlib.String.equal a "italy" then ok17 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "italy" : plTerm); ok17 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: italy *)
and p2_c13_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c13_slow a0 a1 ctx cc alt in
  (* arg 2: 116 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (116)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (116)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c13_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "italy" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (116)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 14:  area(france,213). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c14 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c14_slow a0 a1 ctx cc alt in
  (* arg 1: france *)
  let[@local] ok18 () =
  (* arg 2: 213 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (213)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (213)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "france" || Stdlib.String.equal a "france" then ok18 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "france" : plTerm); ok18 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: france *)
and p2_c14_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c14_slow a0 a1 ctx cc alt in
  (* arg 2: 213 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (213)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (213)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c14_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "france" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (213)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 15:  area(philippines,90). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c15 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c15_slow a0 a1 ctx cc alt in
  (* arg 1: philippines *)
  let[@local] ok19 () =
  (* arg 2: 90 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (90)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (90)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "philippines" || Stdlib.String.equal a "philippines" then ok19 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "philippines" : plTerm); ok19 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: philippines *)
and p2_c15_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c15_slow a0 a1 ctx cc alt in
  (* arg 2: 90 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (90)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (90)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c15_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "philippines" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (90)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 16:  area(thailand,200). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c16 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c16_slow a0 a1 ctx cc alt in
  (* arg 1: thailand *)
  let[@local] ok20 () =
  (* arg 2: 200 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (200)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (200)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "thailand" || Stdlib.String.equal a "thailand" then ok20 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "thailand" : plTerm); ok20 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: thailand *)
and p2_c16_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c16_slow a0 a1 ctx cc alt in
  (* arg 2: 200 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (200)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (200)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c16_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "thailand" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (200)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 17:  area(turkey,296). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c17 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c17_slow a0 a1 ctx cc alt in
  (* arg 1: turkey *)
  let[@local] ok21 () =
  (* arg 2: 296 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (296)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (296)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "turkey" || Stdlib.String.equal a "turkey" then ok21 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "turkey" : plTerm); ok21 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: turkey *)
and p2_c17_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c17_slow a0 a1 ctx cc alt in
  (* arg 2: 296 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (296)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (296)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c17_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "turkey" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (296)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 18:  area(egypt,386). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c18 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c18_slow a0 a1 ctx cc alt in
  (* arg 1: egypt *)
  let[@local] ok22 () =
  (* arg 2: 386 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (386)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (386)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "egypt" || Stdlib.String.equal a "egypt" then ok22 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "egypt" : plTerm); ok22 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: egypt *)
and p2_c18_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c18_slow a0 a1 ctx cc alt in
  (* arg 2: 386 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (386)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (386)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c18_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "egypt" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (386)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 19:  area(spain,190). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c19 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c19_slow a0 a1 ctx cc alt in
  (* arg 1: spain *)
  let[@local] ok23 () =
  (* arg 2: 190 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (190)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (190)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "spain" || Stdlib.String.equal a "spain" then ok23 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "spain" : plTerm); ok23 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: spain *)
and p2_c19_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c19_slow a0 a1 ctx cc alt in
  (* arg 2: 190 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (190)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (190)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c19_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "spain" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (190)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 20:  area(poland,121). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c20 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c20_slow a0 a1 ctx cc alt in
  (* arg 1: poland *)
  let[@local] ok24 () =
  (* arg 2: 121 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (121)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (121)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "poland" || Stdlib.String.equal a "poland" then ok24 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "poland" : plTerm); ok24 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: poland *)
and p2_c20_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c20_slow a0 a1 ctx cc alt in
  (* arg 2: 121 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (121)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (121)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c20_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "poland" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (121)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 21:  area(s_korea,37). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c21 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c21_slow a0 a1 ctx cc alt in
  (* arg 1: s_korea *)
  let[@local] ok25 () =
  (* arg 2: 37 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (37)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (37)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "s_korea" || Stdlib.String.equal a "s_korea" then ok25 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "s_korea" : plTerm); ok25 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: s_korea *)
and p2_c21_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c21_slow a0 a1 ctx cc alt in
  (* arg 2: 37 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (37)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (37)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c21_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "s_korea" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (37)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 22:  area(iran,628). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c22 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c22_slow a0 a1 ctx cc alt in
  (* arg 1: iran *)
  let[@local] ok26 () =
  (* arg 2: 628 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (628)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (628)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "iran" || Stdlib.String.equal a "iran" then ok26 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "iran" : plTerm); ok26 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: iran *)
and p2_c22_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c22_slow a0 a1 ctx cc alt in
  (* arg 2: 628 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (628)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (628)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c22_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "iran" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (628)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 23:  area(ethiopia,350). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c23 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c23_slow a0 a1 ctx cc alt in
  (* arg 1: ethiopia *)
  let[@local] ok27 () =
  (* arg 2: 350 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (350)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (350)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "ethiopia" || Stdlib.String.equal a "ethiopia" then ok27 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "ethiopia" : plTerm); ok27 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ethiopia *)
and p2_c23_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c23_slow a0 a1 ctx cc alt in
  (* arg 2: 350 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (350)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (350)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c23_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "ethiopia" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (350)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 24:  area(argentina,1080). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c24 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c24_slow a0 a1 ctx cc alt in
  (* arg 1: argentina *)
  let[@local] ok28 () =
  (* arg 2: 1080 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1080)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1080)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "argentina" || Stdlib.String.equal a "argentina" then ok28 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "argentina" : plTerm); ok28 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: argentina *)
and p2_c24_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c24_slow a0 a1 ctx cc alt in
  (* arg 2: 1080 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1080)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1080)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c24_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "argentina" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1080)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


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
  match !pending_wakeups with _ :: _ -> p3_t2 k30 0 a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let cands = Jit.clause_candidates k56 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p3_t0 cands 0 v a0 a1 ctx cc alt)
  | #is_var -> (let cands = Jit.clause_candidates k56 [| pl_deref a1 |] in
     if Stdlib.Array.length cands = 0 then plFail alt else p3_t1 cands 0 a0 a1 ctx cc alt)
  | `Atom s -> (match s with "argentina" -> p3_c24_k a0 a1 ctx cc alt | "bangladesh" -> p3_c7_k a0 a1 ctx cc alt | "brazil" -> p3_c6_k a0 a1 ctx cc alt | "china" -> p3_c0_k a0 a1 ctx cc alt | "egypt" -> p3_c18_k a0 a1 ctx cc alt | "ethiopia" -> p3_c23_k a0 a1 ctx cc alt | "france" -> p3_c14_k a0 a1 ctx cc alt | "india" -> p3_c1_k a0 a1 ctx cc alt | "indonesia" -> p3_c4_k a0 a1 ctx cc alt | "iran" -> p3_c22_k a0 a1 ctx cc alt | "italy" -> p3_c13_k a0 a1 ctx cc alt | "japan" -> p3_c5_k a0 a1 ctx cc alt | "mexico" -> p3_c11_k a0 a1 ctx cc alt | "nigeria" -> p3_c10_k a0 a1 ctx cc alt | "pakistan" -> p3_c8_k a0 a1 ctx cc alt | "philippines" -> p3_c15_k a0 a1 ctx cc alt | "poland" -> p3_c20_k a0 a1 ctx cc alt | "s_korea" -> p3_c21_k a0 a1 ctx cc alt | "spain" -> p3_c19_k a0 a1 ctx cc alt | "thailand" -> p3_c16_k a0 a1 ctx cc alt | "turkey" -> p3_c17_k a0 a1 ctx cc alt | "uk" -> p3_c12_k a0 a1 ctx cc alt | "usa" -> p3_c3_k a0 a1 ctx cc alt | "ussr" -> p3_c2_k a0 a1 ctx cc alt | "w_germany" -> p3_c9_k a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt
(* long candidate lists: one choicepoint closure of constant size per clause *)
and p3_t0 (cands:int array) i v a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p3_t0 cands (i + 1) v a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> (Jit.bind_plain v (`Atom "china" : plTerm); p3_c0_k a0 a1 ctx cc alt)
  | 1 -> (Jit.bind_plain v (`Atom "india" : plTerm); p3_c1_k a0 a1 ctx cc alt)
  | 2 -> (Jit.bind_plain v (`Atom "ussr" : plTerm); p3_c2_k a0 a1 ctx cc alt)
  | 3 -> (Jit.bind_plain v (`Atom "usa" : plTerm); p3_c3_k a0 a1 ctx cc alt)
  | 4 -> (Jit.bind_plain v (`Atom "indonesia" : plTerm); p3_c4_k a0 a1 ctx cc alt)
  | 5 -> (Jit.bind_plain v (`Atom "japan" : plTerm); p3_c5_k a0 a1 ctx cc alt)
  | 6 -> (Jit.bind_plain v (`Atom "brazil" : plTerm); p3_c6_k a0 a1 ctx cc alt)
  | 7 -> (Jit.bind_plain v (`Atom "bangladesh" : plTerm); p3_c7_k a0 a1 ctx cc alt)
  | 8 -> (Jit.bind_plain v (`Atom "pakistan" : plTerm); p3_c8_k a0 a1 ctx cc alt)
  | 9 -> (Jit.bind_plain v (`Atom "w_germany" : plTerm); p3_c9_k a0 a1 ctx cc alt)
  | 10 -> (Jit.bind_plain v (`Atom "nigeria" : plTerm); p3_c10_k a0 a1 ctx cc alt)
  | 11 -> (Jit.bind_plain v (`Atom "mexico" : plTerm); p3_c11_k a0 a1 ctx cc alt)
  | 12 -> (Jit.bind_plain v (`Atom "uk" : plTerm); p3_c12_k a0 a1 ctx cc alt)
  | 13 -> (Jit.bind_plain v (`Atom "italy" : plTerm); p3_c13_k a0 a1 ctx cc alt)
  | 14 -> (Jit.bind_plain v (`Atom "france" : plTerm); p3_c14_k a0 a1 ctx cc alt)
  | 15 -> (Jit.bind_plain v (`Atom "philippines" : plTerm); p3_c15_k a0 a1 ctx cc alt)
  | 16 -> (Jit.bind_plain v (`Atom "thailand" : plTerm); p3_c16_k a0 a1 ctx cc alt)
  | 17 -> (Jit.bind_plain v (`Atom "turkey" : plTerm); p3_c17_k a0 a1 ctx cc alt)
  | 18 -> (Jit.bind_plain v (`Atom "egypt" : plTerm); p3_c18_k a0 a1 ctx cc alt)
  | 19 -> (Jit.bind_plain v (`Atom "spain" : plTerm); p3_c19_k a0 a1 ctx cc alt)
  | 20 -> (Jit.bind_plain v (`Atom "poland" : plTerm); p3_c20_k a0 a1 ctx cc alt)
  | 21 -> (Jit.bind_plain v (`Atom "s_korea" : plTerm); p3_c21_k a0 a1 ctx cc alt)
  | 22 -> (Jit.bind_plain v (`Atom "iran" : plTerm); p3_c22_k a0 a1 ctx cc alt)
  | 23 -> (Jit.bind_plain v (`Atom "ethiopia" : plTerm); p3_c23_k a0 a1 ctx cc alt)
  | 24 -> (Jit.bind_plain v (`Atom "argentina" : plTerm); p3_c24_k a0 a1 ctx cc alt)
  | _ -> assert false
and p3_t1 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p3_t1 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p3_c0 a0 a1 ctx cc alt
  | 1 -> p3_c1 a0 a1 ctx cc alt
  | 2 -> p3_c2 a0 a1 ctx cc alt
  | 3 -> p3_c3 a0 a1 ctx cc alt
  | 4 -> p3_c4 a0 a1 ctx cc alt
  | 5 -> p3_c5 a0 a1 ctx cc alt
  | 6 -> p3_c6 a0 a1 ctx cc alt
  | 7 -> p3_c7 a0 a1 ctx cc alt
  | 8 -> p3_c8 a0 a1 ctx cc alt
  | 9 -> p3_c9 a0 a1 ctx cc alt
  | 10 -> p3_c10 a0 a1 ctx cc alt
  | 11 -> p3_c11 a0 a1 ctx cc alt
  | 12 -> p3_c12 a0 a1 ctx cc alt
  | 13 -> p3_c13 a0 a1 ctx cc alt
  | 14 -> p3_c14 a0 a1 ctx cc alt
  | 15 -> p3_c15 a0 a1 ctx cc alt
  | 16 -> p3_c16 a0 a1 ctx cc alt
  | 17 -> p3_c17 a0 a1 ctx cc alt
  | 18 -> p3_c18 a0 a1 ctx cc alt
  | 19 -> p3_c19 a0 a1 ctx cc alt
  | 20 -> p3_c20 a0 a1 ctx cc alt
  | 21 -> p3_c21 a0 a1 ctx cc alt
  | 22 -> p3_c22 a0 a1 ctx cc alt
  | 23 -> p3_c23 a0 a1 ctx cc alt
  | 24 -> p3_c24 a0 a1 ctx cc alt
  | _ -> assert false
and p3_t2 (cands:int array) i a0 a1 (ctx:pl_context) cc alt =
  let alt = if i < Stdlib.Array.length cands - 1
            then plPushAlt (fun alt -> p3_t2 cands (i + 1) a0 a1 ctx cc alt) alt else alt in
  match Stdlib.Array.unsafe_get cands i with
  | 0 -> p3_c0_slow a0 a1 ctx cc alt
  | 1 -> p3_c1_slow a0 a1 ctx cc alt
  | 2 -> p3_c2_slow a0 a1 ctx cc alt
  | 3 -> p3_c3_slow a0 a1 ctx cc alt
  | 4 -> p3_c4_slow a0 a1 ctx cc alt
  | 5 -> p3_c5_slow a0 a1 ctx cc alt
  | 6 -> p3_c6_slow a0 a1 ctx cc alt
  | 7 -> p3_c7_slow a0 a1 ctx cc alt
  | 8 -> p3_c8_slow a0 a1 ctx cc alt
  | 9 -> p3_c9_slow a0 a1 ctx cc alt
  | 10 -> p3_c10_slow a0 a1 ctx cc alt
  | 11 -> p3_c11_slow a0 a1 ctx cc alt
  | 12 -> p3_c12_slow a0 a1 ctx cc alt
  | 13 -> p3_c13_slow a0 a1 ctx cc alt
  | 14 -> p3_c14_slow a0 a1 ctx cc alt
  | 15 -> p3_c15_slow a0 a1 ctx cc alt
  | 16 -> p3_c16_slow a0 a1 ctx cc alt
  | 17 -> p3_c17_slow a0 a1 ctx cc alt
  | 18 -> p3_c18_slow a0 a1 ctx cc alt
  | 19 -> p3_c19_slow a0 a1 ctx cc alt
  | 20 -> p3_c20_slow a0 a1 ctx cc alt
  | 21 -> p3_c21_slow a0 a1 ctx cc alt
  | 22 -> p3_c22_slow a0 a1 ctx cc alt
  | 23 -> p3_c23_slow a0 a1 ctx cc alt
  | 24 -> p3_c24_slow a0 a1 ctx cc alt
  | _ -> assert false

(* clause 0:  pop(china,8250). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 ctx cc alt in
  (* arg 1: china *)
  let[@local] ok31 () =
  (* arg 2: 8250 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (8250)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8250)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "china" || Stdlib.String.equal a "china" then ok31 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "china" : plTerm); ok31 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: china *)
and p3_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c0_slow a0 a1 ctx cc alt in
  (* arg 2: 8250 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (8250)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (8250)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "china" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (8250)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  pop(india,5863). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 ctx cc alt in
  (* arg 1: india *)
  let[@local] ok32 () =
  (* arg 2: 5863 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (5863)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (5863)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "india" || Stdlib.String.equal a "india" then ok32 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "india" : plTerm); ok32 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: india *)
and p3_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c1_slow a0 a1 ctx cc alt in
  (* arg 2: 5863 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (5863)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (5863)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "india" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (5863)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  pop(ussr,2521). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c2_slow a0 a1 ctx cc alt in
  (* arg 1: ussr *)
  let[@local] ok33 () =
  (* arg 2: 2521 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2521)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2521)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "ussr" || Stdlib.String.equal a "ussr" then ok33 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "ussr" : plTerm); ok33 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ussr *)
and p3_c2_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c2_slow a0 a1 ctx cc alt in
  (* arg 2: 2521 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2521)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2521)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "ussr" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (2521)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 3:  pop(usa,2119). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c3 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c3_slow a0 a1 ctx cc alt in
  (* arg 1: usa *)
  let[@local] ok34 () =
  (* arg 2: 2119 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2119)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2119)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "usa" || Stdlib.String.equal a "usa" then ok34 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "usa" : plTerm); ok34 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: usa *)
and p3_c3_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c3_slow a0 a1 ctx cc alt in
  (* arg 2: 2119 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (2119)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (2119)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "usa" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (2119)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 4:  pop(indonesia,1276). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c4 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c4_slow a0 a1 ctx cc alt in
  (* arg 1: indonesia *)
  let[@local] ok35 () =
  (* arg 2: 1276 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1276)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1276)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "indonesia" || Stdlib.String.equal a "indonesia" then ok35 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "indonesia" : plTerm); ok35 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: indonesia *)
and p3_c4_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c4_slow a0 a1 ctx cc alt in
  (* arg 2: 1276 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1276)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1276)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "indonesia" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1276)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 5:  pop(japan,1097). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c5 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c5_slow a0 a1 ctx cc alt in
  (* arg 1: japan *)
  let[@local] ok36 () =
  (* arg 2: 1097 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1097)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1097)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "japan" || Stdlib.String.equal a "japan" then ok36 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "japan" : plTerm); ok36 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: japan *)
and p3_c5_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c5_slow a0 a1 ctx cc alt in
  (* arg 2: 1097 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1097)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1097)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c5_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "japan" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1097)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 6:  pop(brazil,1042). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c6 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c6_slow a0 a1 ctx cc alt in
  (* arg 1: brazil *)
  let[@local] ok37 () =
  (* arg 2: 1042 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1042)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1042)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "brazil" || Stdlib.String.equal a "brazil" then ok37 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "brazil" : plTerm); ok37 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: brazil *)
and p3_c6_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c6_slow a0 a1 ctx cc alt in
  (* arg 2: 1042 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (1042)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1042)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c6_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "brazil" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (1042)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 7:  pop(bangladesh,750). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c7 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c7_slow a0 a1 ctx cc alt in
  (* arg 1: bangladesh *)
  let[@local] ok38 () =
  (* arg 2: 750 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (750)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (750)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "bangladesh" || Stdlib.String.equal a "bangladesh" then ok38 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "bangladesh" : plTerm); ok38 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: bangladesh *)
and p3_c7_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c7_slow a0 a1 ctx cc alt in
  (* arg 2: 750 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (750)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (750)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c7_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "bangladesh" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (750)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 8:  pop(pakistan,682). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c8 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c8_slow a0 a1 ctx cc alt in
  (* arg 1: pakistan *)
  let[@local] ok39 () =
  (* arg 2: 682 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (682)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (682)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "pakistan" || Stdlib.String.equal a "pakistan" then ok39 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "pakistan" : plTerm); ok39 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: pakistan *)
and p3_c8_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c8_slow a0 a1 ctx cc alt in
  (* arg 2: 682 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (682)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (682)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c8_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "pakistan" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (682)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 9:  pop(w_germany,620). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c9 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c9_slow a0 a1 ctx cc alt in
  (* arg 1: w_germany *)
  let[@local] ok40 () =
  (* arg 2: 620 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (620)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (620)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "w_germany" || Stdlib.String.equal a "w_germany" then ok40 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "w_germany" : plTerm); ok40 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: w_germany *)
and p3_c9_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c9_slow a0 a1 ctx cc alt in
  (* arg 2: 620 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (620)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (620)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c9_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "w_germany" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (620)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 10:  pop(nigeria,613). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c10 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c10_slow a0 a1 ctx cc alt in
  (* arg 1: nigeria *)
  let[@local] ok41 () =
  (* arg 2: 613 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (613)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (613)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "nigeria" || Stdlib.String.equal a "nigeria" then ok41 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "nigeria" : plTerm); ok41 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: nigeria *)
and p3_c10_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c10_slow a0 a1 ctx cc alt in
  (* arg 2: 613 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (613)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (613)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c10_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "nigeria" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (613)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 11:  pop(mexico,581). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c11 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c11_slow a0 a1 ctx cc alt in
  (* arg 1: mexico *)
  let[@local] ok42 () =
  (* arg 2: 581 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (581)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (581)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "mexico" || Stdlib.String.equal a "mexico" then ok42 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "mexico" : plTerm); ok42 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: mexico *)
and p3_c11_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c11_slow a0 a1 ctx cc alt in
  (* arg 2: 581 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (581)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (581)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c11_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "mexico" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (581)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 12:  pop(uk,559). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c12 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c12_slow a0 a1 ctx cc alt in
  (* arg 1: uk *)
  let[@local] ok43 () =
  (* arg 2: 559 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (559)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (559)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "uk" || Stdlib.String.equal a "uk" then ok43 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "uk" : plTerm); ok43 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: uk *)
and p3_c12_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c12_slow a0 a1 ctx cc alt in
  (* arg 2: 559 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (559)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (559)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c12_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "uk" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (559)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 13:  pop(italy,554). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c13 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c13_slow a0 a1 ctx cc alt in
  (* arg 1: italy *)
  let[@local] ok44 () =
  (* arg 2: 554 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (554)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (554)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "italy" || Stdlib.String.equal a "italy" then ok44 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "italy" : plTerm); ok44 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: italy *)
and p3_c13_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c13_slow a0 a1 ctx cc alt in
  (* arg 2: 554 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (554)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (554)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c13_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "italy" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (554)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 14:  pop(france,525). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c14 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c14_slow a0 a1 ctx cc alt in
  (* arg 1: france *)
  let[@local] ok45 () =
  (* arg 2: 525 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (525)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (525)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "france" || Stdlib.String.equal a "france" then ok45 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "france" : plTerm); ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: france *)
and p3_c14_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c14_slow a0 a1 ctx cc alt in
  (* arg 2: 525 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (525)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (525)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c14_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "france" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (525)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 15:  pop(philippines,415). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c15 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c15_slow a0 a1 ctx cc alt in
  (* arg 1: philippines *)
  let[@local] ok46 () =
  (* arg 2: 415 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (415)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (415)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "philippines" || Stdlib.String.equal a "philippines" then ok46 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "philippines" : plTerm); ok46 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: philippines *)
and p3_c15_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c15_slow a0 a1 ctx cc alt in
  (* arg 2: 415 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (415)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (415)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c15_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "philippines" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (415)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 16:  pop(thailand,410). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c16 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c16_slow a0 a1 ctx cc alt in
  (* arg 1: thailand *)
  let[@local] ok47 () =
  (* arg 2: 410 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (410)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (410)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "thailand" || Stdlib.String.equal a "thailand" then ok47 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "thailand" : plTerm); ok47 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: thailand *)
and p3_c16_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c16_slow a0 a1 ctx cc alt in
  (* arg 2: 410 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (410)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (410)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c16_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "thailand" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (410)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 17:  pop(turkey,383). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c17 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c17_slow a0 a1 ctx cc alt in
  (* arg 1: turkey *)
  let[@local] ok48 () =
  (* arg 2: 383 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (383)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (383)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "turkey" || Stdlib.String.equal a "turkey" then ok48 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "turkey" : plTerm); ok48 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: turkey *)
and p3_c17_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c17_slow a0 a1 ctx cc alt in
  (* arg 2: 383 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (383)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (383)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c17_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "turkey" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (383)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 18:  pop(egypt,364). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c18 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c18_slow a0 a1 ctx cc alt in
  (* arg 1: egypt *)
  let[@local] ok49 () =
  (* arg 2: 364 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (364)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (364)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "egypt" || Stdlib.String.equal a "egypt" then ok49 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "egypt" : plTerm); ok49 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: egypt *)
and p3_c18_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c18_slow a0 a1 ctx cc alt in
  (* arg 2: 364 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (364)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (364)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c18_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "egypt" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (364)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 19:  pop(spain,352). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c19 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c19_slow a0 a1 ctx cc alt in
  (* arg 1: spain *)
  let[@local] ok50 () =
  (* arg 2: 352 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (352)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (352)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "spain" || Stdlib.String.equal a "spain" then ok50 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "spain" : plTerm); ok50 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: spain *)
and p3_c19_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c19_slow a0 a1 ctx cc alt in
  (* arg 2: 352 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (352)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (352)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c19_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "spain" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (352)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 20:  pop(poland,337). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c20 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c20_slow a0 a1 ctx cc alt in
  (* arg 1: poland *)
  let[@local] ok51 () =
  (* arg 2: 337 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (337)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (337)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "poland" || Stdlib.String.equal a "poland" then ok51 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "poland" : plTerm); ok51 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: poland *)
and p3_c20_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c20_slow a0 a1 ctx cc alt in
  (* arg 2: 337 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (337)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (337)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c20_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "poland" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (337)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 21:  pop(s_korea,335). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c21 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c21_slow a0 a1 ctx cc alt in
  (* arg 1: s_korea *)
  let[@local] ok52 () =
  (* arg 2: 335 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (335)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (335)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "s_korea" || Stdlib.String.equal a "s_korea" then ok52 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "s_korea" : plTerm); ok52 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: s_korea *)
and p3_c21_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c21_slow a0 a1 ctx cc alt in
  (* arg 2: 335 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (335)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (335)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c21_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "s_korea" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (335)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 22:  pop(iran,320). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c22 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c22_slow a0 a1 ctx cc alt in
  (* arg 1: iran *)
  let[@local] ok53 () =
  (* arg 2: 320 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (320)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (320)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "iran" || Stdlib.String.equal a "iran" then ok53 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "iran" : plTerm); ok53 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: iran *)
and p3_c22_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c22_slow a0 a1 ctx cc alt in
  (* arg 2: 320 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (320)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (320)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c22_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "iran" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (320)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 23:  pop(ethiopia,272). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c23 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c23_slow a0 a1 ctx cc alt in
  (* arg 1: ethiopia *)
  let[@local] ok54 () =
  (* arg 2: 272 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (272)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (272)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "ethiopia" || Stdlib.String.equal a "ethiopia" then ok54 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "ethiopia" : plTerm); ok54 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ethiopia *)
and p3_c23_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c23_slow a0 a1 ctx cc alt in
  (* arg 2: 272 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (272)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (272)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c23_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "ethiopia" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (272)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 24:  pop(argentina,251). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c24 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c24_slow a0 a1 ctx cc alt in
  (* arg 1: argentina *)
  let[@local] ok55 () =
  (* arg 2: 251 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (251)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (251)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "argentina" || Stdlib.String.equal a "argentina" then ok55 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Atom "argentina" : plTerm); ok55 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: argentina *)
and p3_c24_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c24_slow a0 a1 ctx cc alt in
  (* arg 2: 251 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (251)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (251)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c24_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Atom "argentina" : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (251)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:density/2

   %% clause 0:  density(V1,V0):-pop(V1,V3),area(V1,V2),V0 is V3*100//V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 ctx cc alt

(* clause 0:  density(V1,V0):-pop(V1,V3),area(V1,V2),V0 is V3*100//V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p0_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p0_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c0_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in 
  (* jit: pop(V1,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: area(V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V0 is V3*100//V2 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v3) (Z.of_int (100))) (Jit.int_of v2)) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (100)) : is_number) in o2 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o1 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:query/1

   %% clause 0:  query(quad(V0,V1,V2,V3)):-density(V0,V1),density(V2,V3),V1>V3,V5 is 20*V1,V4 is 21*V3,V5<V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("quad", 4) -> p4_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  query(quad(V0,V1,V2,V3)):-density(V0,V1),density(V2,V3),V1>V3,V5 is 20*V1,V4 is 21*V3,V5<V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 ctx cc alt in
  (* arg 1: quad(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("quad", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain v ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "quad" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm) alt
  then flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: density(V0,V1) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: density(V2,V3) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk57 = (fun alt ->
      (* jit: V5 is 20*V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_mul (Z.of_int (20)) (Jit.int_of v1)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is (`Int (Z.of_int (20)) : plTerm) v1)) :> plTerm)) in
      (fun alt ->
      (* jit: V4 is 21*V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_mul (Z.of_int (21)) (Jit.int_of v3)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o2 Jit.me_is (`Int (Z.of_int (21)) : plTerm) v3)) :> plTerm)) in
      (fun alt ->
      (* jit: V5<V4 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v5) (Jit.int_of v4) with
 | true -> cc alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v5 v4 then cc alt else plFail alt))) alt)) alt)) in (* jit: V1>V3 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v1) (Jit.int_of v3) with
 | true -> kk57 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v1 v3 then kk57 alt else plFail alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-query(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-query(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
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
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
  then flush_wakeups cc alt
  else plFail alt

let () = Jit.register "5ef3d02040c879821bdfbfac976d106f" (fun () ->
  let batch = "5ef3d02040c879821bdfbfac976d106f" in
  Jit.install batch "user" "density" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "area" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "pop" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "query" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
