[@@@warning "-a"]
open MI_Pl
open Jit.Status
let o2 = Jit.op2 ">>"
let o4 = Jit.op2 "+"
let o5 = Jit.op2 "/\\"
let o6 = Jit.op2 "-"
let m8 = Jit.module_ "user"
(* [i] *)
let k16 : plTerm = (`List ((`Atom "i" : plTerm), []) : plTerm)
(* [i,u] *)
let k17 : plTerm = (`List ((`Atom "i" : plTerm), [(`Atom "u" : plTerm)]) : plTerm)
(* [m,i] *)
let k61 : plTerm = (`List ((`Atom "m" : plTerm), [(`Atom "i" : plTerm)]) : plTerm)
let r62 = Jit.find_ref "user" "length" 2
(* [m,u,i,i,u] *)
let k63 : plTerm = (`List ((`Atom "m" : plTerm), [(`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)]) : plTerm)
(* [u,i,i,u] *)
let k64 : plTerm = (`List ((`Atom "u" : plTerm), [(`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)]) : plTerm)



(* ==========================================================================
   user:lower_bound/3

   %% clause 0:  lower_bound(V0,V1,1):-V0<V1.
   %% clause 1:  lower_bound(V0,V0,2).
   %% clause 2:  lower_bound(V0,V1,V2):-V0>V1,V3 is V0-V1,V4 is V3/\1,(V4=:=0->V2 is V3>>1;V2 is(V3+1)>>1+1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  lower_bound(V0,V1,1):-V0<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: 1 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (1)) then p0_c0_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); p0_c0_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V0<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then cc alt else plFail alt) in general ())

(* clause 1:  lower_bound(V0,V0,2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: 2 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (2)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (2)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  lower_bound(V0,V1,V2):-V0>V1,V3 is V0-V1,V4 is V3/\1,(V4=:=0->V2 is V3>>1;V2 is(V3+1)>>1+1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk7 = (fun alt ->
      (* jit: V3 is V0-V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.sub (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o6 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V4 is V3/\1 => inline_is(general,let_bound) -- result is a first occurrence *)
      (let v4 = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:Jit.me_is n1 n2)) :> plTerm) in
      (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> (* jit: V2 is(V3+1)>>1+1 => inline_is(general,unified) *)
      (let n = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt)) alt1 in (let kk3 = (fun _ -> scc_prune alt1; let alt = alt1 in (* jit: V2 is V3>>1 => inline_is(general,unified) *)
      (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt)) in (* jit: V4=:=0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v4) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk3 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v4) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then kk3 alt else plFail alt) in general ())))) alt)) alt)) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk7 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk7 alt else plFail alt) in general ()))


(* ==========================================================================
   user:rule/11

   %% clause 0:  rule([],V0,V1,V2,V3,1,V4,V5,2,V0,[]):-V2 is V1+V1.
   %% clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3 is V4-2,V1 is V0+1.
   %% clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4 is V5-1,V2 is V1-2.
   %% clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4 is V5-2,V2 is V1-2.
   %% clause 4:  rule([V1|V0],[V1|V2],V3,V4,V5,V6,V7,V8,V9,V10,[V1|V11]):-V12 is V7+1,rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c4_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = (`Atom "u" : plTerm) and at = (Jit.cons (`Atom "u" : plTerm) v0) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c3_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = (`Atom "i" : plTerm) and at = (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c2_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)) alt) in let ah = (`Atom "i" : plTerm) and at = Jit.nil in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p2_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p2_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
  | `Cons (ah, at) -> p2_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt))
  | _ -> plFail alt

(* clause 0:  rule([],V0,V1,V2,V3,1,V4,V5,2,V0,[]):-V2 is V1+V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok11 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: 1 *)
  let[@local] ok10 () =
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 2 *)
  let[@local] ok9 () =
  (* arg 10: V0 *)
  match Jit.unify_sync v0 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 11: [] *)
  (match pl_deref a10 with
   | `Nil _ -> p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (2)) then ok9 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok9 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a5 with
   | `Int y -> if y == (Z.of_int (1)) then ok10 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok10 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok11 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok11 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p2_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: 1 *)
  let[@local] ok13 () =
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 2 *)
  let[@local] ok12 () =
  (* arg 10: V0 *)
  match Jit.unify_sync v0 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 11: [] *)
  (match pl_deref a10 with
   | `Nil _ -> p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (2)) then ok12 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (2)) : plTerm); ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a5 with
   | `Int y -> if y == (Z.of_int (1)) then ok13 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok13 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 (`Int (Z.of_int (2)) : plTerm) (fun alt -> Jit.unify a9 v0 (fun alt -> Jit.unify_nil a10 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: V2 is V1+V1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o4 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3 is V4-2,V1 is V0+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [i] *)
  match Jit.match_ground a0 k16 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k17 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 1 *)
  let[@local] ok18 () =
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (1)) then ok18 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok18 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [i] *)
and p2_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1, head: i *)
  let[@local] ok21 () =
  (* arg 1, tail: [] *)
  let[@local] ok20 () =
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k17 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 1 *)
  let[@local] ok19 () =
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (1)) then ok19 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); ok19 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref at with
   | `Nil _ -> ok20 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok20 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref ah with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok21 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok21 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 k16 (fun alt -> Jit.unify a1 k17 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 (`Int (Z.of_int (1)) : plTerm) (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk15 = (fun alt ->
      (let kk14 = (fun alt ->
      (* jit: V1 is V0+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v1 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2) in if pl_unify v1 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (* jit: V3 is V4-2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v4) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk14 alt | _ -> flush_wakeups kk14 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v4) in let n2 = (`Int (Z.of_int (2)) : is_number) in o6 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk14 alt | _ -> flush_wakeups kk14 alt) else plFail alt) in general ()))) in (* jit: V4>=V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk15 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v4) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk15 alt else plFail alt) in general ()))

(* clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4 is V5-1,V2 is V1-2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [i,i,i|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h24 = head_of_CONS c and t25 = tail_of_CONS c in
        match Jit.match_atom h24 (`Atom "i" : plTerm) "i" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t25 with
          | #is_CONS as c ->
              (let h26 = head_of_CONS c and t27 = tail_of_CONS c in
              match Jit.match_atom h26 (`Atom "i" : plTerm) "i" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              match pl_deref t27 with
                | #is_CONS as c ->
                    (let h28 = head_of_CONS c and v0 = tail_of_CONS c in
                    ((Jit.match_atom h28 (`Atom "i" : plTerm) "i"), v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) v0); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0))); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and t30 = tail_of_CONS c in
        match Jit.match_atom h29 (`Atom "u" : plTerm) "u" with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t30)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: 3 *)
  let[@local] ok31 () =
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (3)) then ok31 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (3)) : plTerm); ok31 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [i,i,i|V0] *)
and p2_c2_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1, head: i *)
  let[@local] ok38 () =
  (* arg 1, tail: [i,i|V0] *)
  let st, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h32 = head_of_CONS c and t33 = tail_of_CONS c in
        match Jit.match_atom h32 (`Atom "i" : plTerm) "i" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t33 with
          | #is_CONS as c ->
              (let h34 = head_of_CONS c and v0 = tail_of_CONS c in
              ((Jit.match_atom h34 (`Atom "i" : plTerm) "i"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h35 = head_of_CONS c and t36 = tail_of_CONS c in
        match Jit.match_atom h35 (`Atom "u" : plTerm) "u" with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t36)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: 3 *)
  let[@local] ok37 () =
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (3)) then ok37 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (3)) : plTerm); ok37 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref ah with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok38 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok38 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) (Jit.cons (`Atom "i" : plTerm) v0))) (fun alt -> Jit.unify a1 (Jit.cons (`Atom "u" : plTerm) v0) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 (`Int (Z.of_int (3)) : plTerm) (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk23 = (fun alt ->
      (let kk22 = (fun alt ->
      (* jit: V2 is V1-2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o6 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (* jit: V4 is V5-1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o6 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt) in general ()))) in (* jit: V5>=V3 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk23 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v3) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk23 alt else plFail alt) in general ()))

(* clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4 is V5-2,V2 is V1-2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [u,u|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h41 = head_of_CONS c and t42 = tail_of_CONS c in
        match Jit.match_atom h41 (`Atom "u" : plTerm) "u" with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        match pl_deref t42 with
          | #is_CONS as c ->
              (let h43 = head_of_CONS c and v0 = tail_of_CONS c in
              ((Jit.match_atom h43 (`Atom "u" : plTerm) "u"), v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) (Jit.cons (`Atom "u" : plTerm) v0)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: i *)
  let[@local] ok45 () =
  (* arg 9: 4 *)
  let[@local] ok44 () =
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (4)) then ok44 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4)) : plTerm); ok44 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a7 with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok45 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [u,u|V0] *)
and p2_c3_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1, head: u *)
  let[@local] ok49 () =
  (* arg 1, tail: [u|V0] *)
  let st, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h46 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.match_atom h46 (`Atom "u" : plTerm) "u"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "u" : plTerm) v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: i *)
  let[@local] ok48 () =
  (* arg 9: 4 *)
  let[@local] ok47 () =
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt in
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (4)) then ok47 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (4)) : plTerm); ok47 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a7 with
   | `Atom a -> if a == "i" || Stdlib.String.equal a "i" then ok48 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "i" : plTerm); ok48 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref ah with
   | `Atom a -> if a == "u" || Stdlib.String.equal a "u" then ok49 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "u" : plTerm); ok49 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 (Jit.cons (`Atom "u" : plTerm) (Jit.cons (`Atom "u" : plTerm) v0)) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 (`Atom "i" : plTerm) (fun alt -> Jit.unify a8 (`Int (Z.of_int (4)) : plTerm) (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> flush_wakeups (fun alt -> p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk40 = (fun alt ->
      (let kk39 = (fun alt ->
      (* jit: V2 is V1-2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v1) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (2)) : is_number) in o6 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (* jit: V4 is V5-2 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v5) (Z.of_int (2))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk39 alt | _ -> flush_wakeups kk39 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (2)) : is_number) in o6 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk39 alt | _ -> flush_wakeups kk39 alt) else plFail alt) in general ()))) in (* jit: V5>=V3 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk40 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v3) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk40 alt else plFail alt) in general ()))

(* clause 4:  rule([V1|V0],[V1|V2],V3,V4,V5,V6,V7,V8,V9,V10,[V1|V11]):-V12 is V7+1,rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V2] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h50 = head_of_CONS c and v2 = tail_of_CONS c in
        ((Jit.unify_sync v1 h50), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  (* arg 11: [V1|V11] *)
  let st, v11 = match pl_deref a10 with
    | #is_CONS as c ->
        (let h51 = head_of_CONS c and v11 = tail_of_CONS c in
        ((Jit.unify_sync v1 h51), v11))
    | `V _ as v ->
        let v11 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v11), v11)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p2_c4_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [V1|V2] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h52 = head_of_CONS c and v2 = tail_of_CONS c in
        ((Jit.unify_sync v1 h52), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  (* arg 11: [V1|V11] *)
  let st, v11 = match pl_deref a10 with
    | #is_CONS as c ->
        (let h53 = head_of_CONS c and v11 = tail_of_CONS c in
        ((Jit.unify_sync v1 h53), v11))
    | `V _ as v ->
        let v11 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v11), v11)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 12 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v1 v2) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 (Jit.cons v1 v11) (fun alt -> flush_wakeups (fun alt -> p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  (* jit: V12 is V7+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v12 = (match (try Some (Z.add (Jit.int_of v7) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v7) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) (v4) (v5) (v6) (v12) (v1) (v9) (v10) (v11) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:rule/7

   %% clause 0:  rule([m|V0],[m|V1],V2,V3,V4,V5,V6):-rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let v0 = plFreshVar () in  let ah = (`Atom "m" : plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p4_c0_k a0 ah at a1 a2 a3 a4 a5 a6 ctx cc alt)
  | #is_var -> p4_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | `Cons (ah, at) -> p4_c0_k a0 ah at a1 a2 a3 a4 a5 a6 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p4_c0_k a0 ah at a1 a2 a3 a4 a5 a6 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p4_c0_k a0 ah at a1 a2 a3 a4 a5 a6 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  rule([m|V0],[m|V1],V2,V3,V4,V5,V6):-rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1: [m|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h54 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.match_atom h54 (`Atom "m" : plTerm) "m"), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "m" : plTerm) v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [m|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h55 = head_of_CONS c and v1 = tail_of_CONS c in
        ((Jit.match_atom h55 (`Atom "m" : plTerm) "m"), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "m" : plTerm) v1); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p4_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* fast path, the first argument known from the index: [m|V0] *)
and p4_c0_k a0 ah at a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1, head: m *)
  let[@local] ok57 () =
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [m|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h56 = head_of_CONS c and v1 = tail_of_CONS c in
        ((Jit.match_atom h56 (`Atom "m" : plTerm) "m"), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (`Atom "m" : plTerm) v1); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p4_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "m" || Stdlib.String.equal a "m" then ok57 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "m" : plTerm); ok57 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 (Jit.cons (`Atom "m" : plTerm) v0) (fun alt -> Jit.unify a1 (Jit.cons (`Atom "m" : plTerm) v1) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (v3) (v4) (v5) ((`Int (Z.of_int (1)) : plTerm)) ((`Atom "i" : plTerm)) (v6) (v7) (v7) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:derive2/7

   %% clause 0:  derive2(V0,V0,V1,V1,V2,[],V3).
   %% clause 1:  derive2(V0,V1,V2,V3,V4,[rule(V7,V6)|V5],V8):-lower_bound(V2,V3,V12),V8>=V12,V11 is V8-1,rule(V0,V6,V2,V9,V4,V10,V7),derive2(V6,V1,V9,V3,V10,V5,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  derive2(V0,V0,V1,V1,V2,[],V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: [] *)
  let[@local] ok58 () =
  (* arg 7: V3 *)
  let v3 = a6 in
  cc alt in
  (match pl_deref a5 with
   | `Nil _ -> ok58 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok58 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify_nil a5 (fun alt -> Jit.unify a6 v3 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  derive2(V0,V1,V2,V3,V4,[rule(V7,V6)|V5],V8):-lower_bound(V2,V3,V12),V8>=V12,V11 is V8-1,rule(V0,V6,V2,V9,V4,V10,V7),derive2(V6,V1,V9,V3,V10,V5,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: [rule(V7,V6)|V5] *)
  let st, v7, v6, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h60 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v7, v6 = match pl_deref h60 with
          | `Compound2 ("rule", v7, v6) ->
              (Ok, v7, v6)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "rule" [| v7; v6 |]) :> plTerm); (Ok, v7, v6)
          | t -> (Jit.compound_mismatch t "rule" 2, Jit.nil, Jit.nil) in
        (st, v7, v6, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "rule" [| v7; v6 |]) :> plTerm) v5); (Ok, v7, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V8 *)
  let v8 = a6 in
  p5_c1_body v0 v1 v2 v3 v4 v7 v6 v5 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v7 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v5 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons ((pl_callable "rule" [| v7; v6 |]) :> plTerm) v5) (fun alt -> Jit.unify a6 v8 (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 v3 v4 v7 v6 v5 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 v3 v4 v7 v6 v5 v8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v10 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) in 
  (* jit: lower_bound(V2,V3,V12) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) (v12) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk59 = (fun alt ->
      (* jit: V11 is V8-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (try Some (Z.sub (Jit.int_of v8) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = (`Int (Z.of_int (1)) : is_number) in o6 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: rule(V0,V6,V2,V9,V4,V10,V7) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v6) (v2) (v9) (v4) (v10) (v7) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: derive2(V6,V1,V9,V3,V10,V5,V11) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) (v1) (v9) (v3) (v10) (v5) (v11) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) in (* jit: V8>=V12 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v12)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk59 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v12) in let n1 = (BasicArithmetic.num ~me:k__Arith_GEQ_2 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GEQ_2 n1 (>=) n2 then kk59 alt else plFail alt) in general ()))) alt) alt else plFail alt)


(* ==========================================================================
   user:derive/6

   %% clause 0:  derive(V0,V1,V2,V3,V4,V5):-derive2(V0,V1,V2,V3,1,V4,V5).
   %% clause 1:  derive(V0,V1,V2,V3,V4,V5):-V6 is V5+1,derive(V0,V1,V2,V3,V4,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  derive(V0,V1,V2,V3,V4,V5):-derive2(V0,V1,V2,V3,1,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p3_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: derive2(V0,V1,V2,V3,1,V4,V5) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) (v3) ((`Int (Z.of_int (1)) : plTerm)) (v4) (v5) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  derive(V0,V1,V2,V3,V4,V5):-V6 is V5+1,derive(V0,V1,V2,V3,V4,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p3_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: V6 is V5+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o4 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: derive(V0,V1,V2,V3,V4,V6) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) (v3) (v4) (v6) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:theorem/1

   %% clause 0:  theorem(V0):-length(V0,V3),V1 is V3-1,derive([m,i],V0,1,V1,V2,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 ctx cc alt

(* clause 0:  theorem(V0):-length(V0,V3),V1 is V3-1,derive([m,i],V0,1,V1,V2,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in 
  (* jit: length(V0,V3) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r62 [| v0; v3 |] { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V1 is V3-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v1 = (match (try Some (Z.sub (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o6 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: derive([m,i],V0,1,V1,V2,0) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (k61) (v0) ((`Int (Z.of_int (1)) : plTerm)) (v1) (v2) ((`Int (Z.of_int (0)) : plTerm)) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-theorem(V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-theorem(V1). *)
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
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: theorem(V1) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m8; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([m,u,i,i,u]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let ah = (`Atom "m" : plTerm) and at = k64 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p7_c0_k a0 ah at ctx cc alt)
  | #is_var -> p7_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p7_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p7_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p7_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  data([m,u,i,i,u]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 ctx cc alt in
  (* arg 1: [m,u,i,i,u] *)
  match Jit.match_ground a0 k63 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [m,u,i,i,u] *)
and p7_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p7_c0_slow a0 ctx cc alt in
  (* arg 1, head: m *)
  let[@local] ok65 () =
  (* arg 1, tail: [u,i,i,u] *)
  match Jit.match_ground at k64 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref ah with
   | `Atom a -> if a == "m" || Stdlib.String.equal a "m" then ok65 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "m" : plTerm); ok65 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k63 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "813112ada49ddb86e7d88e6504b05d26" (fun () ->
  let batch = "813112ada49ddb86e7d88e6504b05d26" in
  Jit.install batch "user" "lower_bound" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule" 11 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "derive" 6 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "rule" 7 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "derive2" 7 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "theorem" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  ())
