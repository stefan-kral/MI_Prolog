[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let o3 = Jit.op2 "//"
let o10 = Jit.op2 "+"
let o16 = Jit.op2 "-"
let o17 = Jit.op1 "-"
let o18 = Jit.op2 "*"
let o25 = Jit.op2 "mod"
let o26 = Jit.op2 "div"
(* [s(0,1000,1200,1000,0),s(-1750,650,400,650,0),s(1550,450,-300,450,0)] *)
let k42 : plTerm = (`List ((`CompoundN ("s", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1000)) : plTerm), (`Int (Z.of_int (1200)) : plTerm), (`Int (Z.of_int (1000)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm), [(`CompoundN ("s", (Obj.magic ((`Int (Z.of_int (-1750)) : plTerm), (`Int (Z.of_int (650)) : plTerm), (`Int (Z.of_int (400)) : plTerm), (`Int (Z.of_int (650)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm); (`CompoundN ("s", (Obj.magic ((`Int (Z.of_int (1550)) : plTerm), (`Int (Z.of_int (450)) : plTerm), (`Int (Z.of_int (-300)) : plTerm), (`Int (Z.of_int (450)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)]) : plTerm)
(* s(0,1000,1200,1000,0) *)
let k43 : plTerm = (`CompoundN ("s", (Obj.magic ((`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1000)) : plTerm), (`Int (Z.of_int (1200)) : plTerm), (`Int (Z.of_int (1000)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)
(* [s(-1750,650,400,650,0),s(1550,450,-300,450,0)] *)
let k44 : plTerm = (`List ((`CompoundN ("s", (Obj.magic ((`Int (Z.of_int (-1750)) : plTerm), (`Int (Z.of_int (650)) : plTerm), (`Int (Z.of_int (400)) : plTerm), (`Int (Z.of_int (650)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm), [(`CompoundN ("s", (Obj.magic ((`Int (Z.of_int (1550)) : plTerm), (`Int (Z.of_int (450)) : plTerm), (`Int (Z.of_int (-300)) : plTerm), (`Int (Z.of_int (450)) : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm array)) : plTerm)]) : plTerm)
(* img(78,36) *)
let k45 : plTerm = (`Compound2 ("img", (`Int (Z.of_int (78)) : plTerm), (`Int (Z.of_int (36)) : plTerm)) : plTerm)
let r48 = Jit.find_ref "user" "sub_atom" 5



(* ==========================================================================
   user:inf/1

   %% clause 0:  inf(1099511627776).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Int (Z.of_int (1099511627776)) : plTerm); p26_c0_k a0 ctx cc alt)
  | #is_var -> p26_c0 a0 ctx cc alt
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (1099511627776) -> p26_c0_k a0 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  inf(1099511627776). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p26_c0_slow a0 ctx cc alt in
  (* arg 1: 1099511627776 *)
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1099511627776)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1099511627776)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1099511627776 *)
and p26_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (1099511627776)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:front/2

   %% clause 0:  front(V0,V0):-V0>16,!.
   %% clause 1:  front(V1,V0):-inf(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  front(V0,V0):-V0>16,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (let kk32 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>16 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v0) (Z.of_int (16)) with
 | true -> kk32 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v0 (`Int (Z.of_int (16)) : plTerm) then kk32 alt else plFail alt)))

(* clause 1:  front(V1,V0):-inf(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p20_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p20_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: inf(V0) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:newton/3

   %% clause 0:  newton(V0,V1,V2):-V3 is(V1+V0//V1)//2,newton_(V3,V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p24_c0 a0 a1 a2 ctx cc alt

(* clause 0:  newton(V0,V1,V2):-V3 is(V1+V0//V1)//2,newton_(V3,V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p24_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V3 is(V1+V0//V1)//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.z_add (Jit.int_of v1) (Jit.z_tdiv (Jit.int_of v0) (Jit.int_of v1))) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (2)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: newton_(V3,V1,V0,V2) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:newton_/4

   %% clause 0:  newton_(V0,V1,V2,V1):-V0>=V1,!.
   %% clause 1:  newton_(V0,V1,V2,V3):-newton(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p5_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  newton_(V0,V1,V2,V1):-V0>=V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v1 alt
  then flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk14 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V1 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk14 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v1 then kk14 alt else plFail alt)))

(* clause 1:  newton_(V0,V1,V2,V3):-newton(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p5_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: newton(V2,V0,V3) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v2) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:isqrt/2

   %% clause 0:  isqrt(V0,V0):-V0<2,!.
   %% clause 1:  isqrt(V1,V0):-V2 is(1024+V1//1024)//2,newton(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p33 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p33_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p33_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  isqrt(V0,V0):-V0<2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p33_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p33_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p33_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p33_c0_body v0 (ctx:pl_context) cc alt =
  (let kk50 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0<2 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v0) (Z.of_int (2)) with
 | true -> kk50 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v0 (`Int (Z.of_int (2)) : plTerm) then kk50 alt else plFail alt)))

(* clause 1:  isqrt(V1,V0):-V2 is(1024+V1//1024)//2,newton(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c1 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p33_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p33_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p33_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V2 is(1024+V1//1024)//2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v2 = (match (Jit.z_tdiv (Jit.z_add (Z.of_int (1024)) (Jit.z_tdiv (Jit.int_of v1) (Z.of_int (1024)))) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (`Int (Z.of_int (1024)) : is_number) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (2)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: newton(V1,V2,V0) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v1) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)


(* ==========================================================================
   user:root/3

   %% clause 0:  root(V0,V1,V2):-V0<0,!,inf(V2).
   %% clause 1:  root(V0,V1,V2):-V5 is V0*1024,isqrt(V5,V4),V3 is-V1-V4,front(V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_lt (Jit.int_of v0) (Z.of_int (0)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: inf(V2) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)
    | false -> p6_c1 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  root(V0,V1,V2):-V0<0,!,inf(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p6_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk15 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: inf(V2) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: inf(V2) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (* jit: V0<0 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v0) (Z.of_int (0)) with
 | true -> kk15 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v0 (`Int (Z.of_int (0)) : plTerm) then kk15 alt else plFail alt)))

(* clause 1:  root(V0,V1,V2):-V5 is V0*1024,isqrt(V5,V4),V3 is-V1-V4,front(V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p6_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: V5 is V0*1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_mul (Jit.int_of v0) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o18 Jit.me_is v0 (`Int (Z.of_int (1024)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: isqrt(V5,V4) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V3 is-V1-V4 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_sub (Jit.z_neg (Jit.int_of v1)) (Jit.int_of v4)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o17 ~me:Jit.me_is n1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o16 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: front(V3,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:sphere_t/8

   %% clause 0:  sphere_t(s(V0,V1,V2,V3,V4),V5,V6,V7,V8,V9,V10,V11):-V17 is V5-V0,V16 is V6-V1,V15 is V7-V2,V13 is(V17*V8+V16*V9+V15*V10)//1024,V14 is(V17*V17+V16*V16+V15*V15-V3*V3)//1024,V12 is V13*V13//1024-V14,root(V12,V13,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("s", 5) -> p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sphere_t(s(V0,V1,V2,V3,V4),V5,V6,V7,V8,V9,V10,V11):-V17 is V5-V0,V16 is V6-V1,V15 is V7-V2,V13 is(V17*V8+V16*V9+V15*V10)//1024,V14 is(V17*V17+V16*V16+V15*V15-V3*V3)//1024,V12 is V13*V13//1024-V14,root(V12,V13,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: s(V0,V1,V2,V3,V4) *)
  let st, v0, v1, v2, v3, v4 = match pl_deref a0 with
    | `CompoundN ("s", xs) when Array.length xs = 5 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in let v4 = xs.(4) in
        (Ok, v0, v1, v2, v3, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in Jit.bind_plain v ((pl_callable "s" [| v0; v1; v2; v3; v4 |]) :> plTerm); (Ok, v0, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "s" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  (* arg 4: V7 *)
  let v7 = a3 in
  (* arg 5: V8 *)
  let v8 = a4 in
  (* arg 6: V9 *)
  let v9 = a5 in
  (* arg 7: V10 *)
  let v10 = a6 in
  (* arg 8: V11 *)
  let v11 = a7 in
  p14_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 12 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) in 
  if Jit.unify_b a0 ((pl_callable "s" [| v0; v1; v2; v3; v4 |]) :> plTerm) alt
     && Jit.unify_b a1 v5 alt
     && Jit.unify_b a2 v6 alt
     && Jit.unify_b a3 v7 alt
     && Jit.unify_b a4 v8 alt
     && Jit.unify_b a5 v9 alt
     && Jit.unify_b a6 v10 alt
     && Jit.unify_b a7 v11 alt
  then flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  (* jit: V17 is V5-V0 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v17 = (match (Jit.z_sub (Jit.int_of v5) (Jit.int_of v0)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o16 Jit.me_is v5 v0)) :> plTerm)) in
      (fun alt ->
      (* jit: V16 is V6-V1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v16 = (match (Jit.z_sub (Jit.int_of v6) (Jit.int_of v1)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o16 Jit.me_is v6 v1)) :> plTerm)) in
      (fun alt ->
      (* jit: V15 is V7-V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v15 = (match (Jit.z_sub (Jit.int_of v7) (Jit.int_of v2)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o16 Jit.me_is v7 v2)) :> plTerm)) in
      (fun alt ->
      (* jit: V13 is(V17*V8+V16*V9+V15*V10)//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v13 = (match (Jit.z_tdiv (Jit.z_add (Jit.z_add (Jit.z_mul (Jit.int_of v17) (Jit.int_of v8)) (Jit.z_mul (Jit.int_of v16) (Jit.int_of v9))) (Jit.z_mul (Jit.int_of v15) (Jit.int_of v10))) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v17) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v8) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v16) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v9) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v15) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v10) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V14 is(V17*V17+V16*V16+V15*V15-V3*V3)//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v14 = (match (Jit.z_tdiv (Jit.z_sub (Jit.z_add (Jit.z_add (Jit.z_mul (Jit.int_of v17) (Jit.int_of v17)) (Jit.z_mul (Jit.int_of v16) (Jit.int_of v16))) (Jit.z_mul (Jit.int_of v15) (Jit.int_of v15))) (Jit.z_mul (Jit.int_of v3) (Jit.int_of v3))) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v17) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v17) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v16) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v16) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v15) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v15) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o18 ~me:Jit.me_is n1 n2) in o16 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V12 is V13*V13//1024-V14 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v12 = (match (Jit.z_sub (Jit.z_tdiv (Jit.z_mul (Jit.int_of v13) (Jit.int_of v13)) (Z.of_int (1024))) (Jit.int_of v14)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v13) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v13) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v14) in o16 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: root(V12,V13,V11) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v12) (v13) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)) alt)) alt)) alt)) alt)


(* ==========================================================================
   user:closer/6

   %% clause 0:  closer(V0,V1,V2,V3,V0,V2):-V0<V1,!.
   %% clause 1:  closer(V0,V1,V2,V3,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p32 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p32_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p32_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  closer(V0,V1,V2,V3,V0,V2):-V0<V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p32_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V0 *)
  match Jit.unify_sync v0 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p32_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v0 alt
     && Jit.unify_b a5 v2 alt
  then flush_wakeups (fun alt -> p32_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p32_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk49 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0<V1 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v0) (Jit.int_of v1) with
 | true -> kk49 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v0 v1 then kk49 alt else plFail alt)))

(* clause 1:  closer(V0,V1,V2,V3,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p32_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v1 alt
     && Jit.unify_b a5 v3 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:nearest/11

   %% clause 0:  nearest([],V0,V1,V2,V3,V4,V5,V6,V7,V6,V7).
   %% clause 1:  nearest([V1|V0],V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-sphere_t(V1,V2,V3,V4,V5,V6,V7,V14),closer(V14,V8,V1,V9,V12,V13),nearest(V0,V2,V3,V4,V5,V6,V7,V12,V13,V10,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p0_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)
  | `Nil _ -> p0_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  nearest([],V0,V1,V2,V3,V4,V5,V6,V7,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok1 () =
  (* arg 2: V0 *)
  let v0 = a1 in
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
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V6 *)
  match Jit.unify_sync v6 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 11: V7 *)
  match Jit.unify_sync v7 a10 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok1 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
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
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V6 *)
  match Jit.unify_sync v6 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 11: V7 *)
  match Jit.unify_sync v7 a10 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v5 alt
     && Jit.unify_b a7 v6 alt
     && Jit.unify_b a8 v7 alt
     && Jit.unify_b a9 v6 alt
     && Jit.unify_b a10 v7 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  nearest([V1|V0],V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-sphere_t(V1,V2,V3,V4,V5,V6,V7,V14),closer(V14,V8,V1,V9,V12,V13),nearest(V0,V2,V3,V4,V5,V6,V7,V12,V13,V10,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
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
  (* arg 11: V11 *)
  let v11 = a10 in
  p0_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p0_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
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
  (* arg 11: V11 *)
  let v11 = a10 in
  p0_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 12 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 v4 alt
     && Jit.unify_b a4 v5 alt
     && Jit.unify_b a5 v6 alt
     && Jit.unify_b a6 v7 alt
     && Jit.unify_b a7 v8 alt
     && Jit.unify_b a8 v9 alt
     && Jit.unify_b a9 v10 alt
     && Jit.unify_b a10 v11 alt
  then flush_wakeups (fun alt -> p0_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v13 = plFreeVarWithID id and v12 = plFreeVarWithID (id + 1) and v14 = plFreeVarWithID (id + 2) in 
  (* jit: sphere_t(V1,V2,V3,V4,V5,V6,V7,V14) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: closer(V14,V8,V1,V9,V12,V13) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v14) (v8) (v1) (v9) (v12) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: nearest(V0,V2,V3,V4,V5,V6,V7,V12,V13,V10,V11) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) (v3) (v4) (v5) (v6) (v7) (v12) (v13) (v10) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:shadowed/8

   %% clause 0:  shadowed([],V0,V1,V2,V3,V4,V5,0).
   %% clause 1:  shadowed([V1|V0],V2,V3,V4,V5,V6,V7,V8):-sphere_t(V1,V2,V3,V4,V5,V6,V7,V9),shadowed_(V9,V0,V2,V3,V4,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p18_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p18_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p18_c0_k a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt)
  | #is_var -> p18_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Nil _ -> p18_c0_k a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
  | `Cons (ah, at) -> p18_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p18_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p18_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  shadowed([],V0,V1,V2,V3,V4,V5,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok29 () =
  (* arg 2: V0 *)
  let v0 = a1 in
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
  (* arg 8: 0 *)
  (match pl_deref a7 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok29 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok29 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p18_c0_k a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p18_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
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
  (* arg 8: 0 *)
  (match pl_deref a7 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  if Jit.unify_nil_b a0 alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v5 alt
     && Jit.unify_b a7 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  shadowed([V1|V0],V2,V3,V4,V5,V6,V7,V8):-sphere_t(V1,V2,V3,V4,V5,V6,V7,V9),shadowed_(V9,V0,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let[@local] slow () = p18_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt in
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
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
  p18_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p18_c1_k a0 ah at a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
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
  p18_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 (Jit.cons v1 v0) alt
     && Jit.unify_b a1 v2 alt
     && Jit.unify_b a2 v3 alt
     && Jit.unify_b a3 v4 alt
     && Jit.unify_b a4 v5 alt
     && Jit.unify_b a5 v6 alt
     && Jit.unify_b a6 v7 alt
     && Jit.unify_b a7 v8 alt
  then flush_wakeups (fun alt -> p18_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p18_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (* jit: sphere_t(V1,V2,V3,V4,V5,V6,V7,V9) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: shadowed_(V9,V0,V2,V3,V4,V5,V6,V7,V8) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v9) (v0) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:shadowed_/9

   %% clause 0:  shadowed_(V0,V1,V2,V3,V4,V5,V6,V7,1):-inf(V8),V0<V8,!.
   %% clause 1:  shadowed_(V0,V1,V2,V3,V4,V5,V6,V7,V8):-shadowed(V1,V2,V3,V4,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p22 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p22_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p22_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  shadowed_(V0,V1,V2,V3,V4,V5,V6,V7,1):-inf(V8),V0<V8,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: 1 *)
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (1)) then p22_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p22_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (`Int (Z.of_int (1)) : plTerm) alt
  then flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: inf(V8) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk35 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0<V8 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v0) (Jit.int_of v8) with
 | true -> kk35 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v0 v8 then kk35 alt else plFail alt)))) alt) alt else plFail alt)

(* clause 1:  shadowed_(V0,V1,V2,V3,V4,V5,V6,V7,V8):-shadowed(V1,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p22_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 v8 alt
  then flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: shadowed(V1,V2,V3,V4,V5,V6,V7,V8) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:dim/3

   %% clause 0:  dim(0,V0,V0).
   %% clause 1:  dim(1,V0,V1):-V1 is V0//4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p25_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p25_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p25_c0_k a0 a1 a2 ctx cc alt | (1) -> p25_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  dim(0,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok38 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok38 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok38 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p25_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p25_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  dim(1,V0,V1):-V1 is V0//4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok39 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok39 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok39 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p25_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups (fun alt -> p25_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p25_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: V1 is V0//4 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.int_of v0) (Z.of_int (4))) with
 | z -> if pl_unify v1 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o3 Jit.me_is v0 (`Int (Z.of_int (4)) : plTerm)) in if pl_unify v1 (n :> plTerm) ctx alt then cc alt else plFail alt))


(* ==========================================================================
   user:tile/2

   %% clause 0:  tile(0,720).
   %% clause 1:  tile(1,220).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p27_c1_k a0 a1 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p27_c0_k a0 a1 ctx cc alt)
  | #is_var -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p27_c0_k a0 a1 ctx cc alt | (1) -> p27_c1_k a0 a1 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  tile(0,720). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c0_slow a0 a1 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok40 () =
  (* arg 2: 720 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (720)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (720)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok40 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok40 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p27_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c0_slow a0 a1 ctx cc alt in
  (* arg 2: 720 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (720)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (720)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (720)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  tile(1,220). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c1_slow a0 a1 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok41 () =
  (* arg 2: 220 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (220)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (220)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok41 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok41 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p27_c1_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p27_c1_slow a0 a1 ctx cc alt in
  (* arg 2: 220 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (220)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (220)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (220)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:spheres/1

   %% clause 0:  spheres([s(0,1000,1200,1000,0),s(-1750,650,400,650,0),s(1550,450,-300,450,0)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let ah = k43 and at = k44 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p28_c0_k a0 ah at ctx cc alt)
  | #is_var -> p28_c0 a0 ctx cc alt
  | `Cons (ah, at) -> p28_c0_k a0 ah at ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p28_c0_k a0 ah at ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p28_c0_k a0 ah at ctx cc alt)
  | _ -> plFail alt

(* clause 0:  spheres([s(0,1000,1200,1000,0),s(-1750,650,400,650,0),s(1550,450,-300,450,0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c0_slow a0 ctx cc alt in
  (* arg 1: [s(0,1000,1200,1000,0),s(-1750,650,400,650,0),s(1550,450,-300,450,0)] *)
  match Jit.match_ground a0 k42 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [s(0,1000,1200,1000,0),s(-1750,650,400,650,0),s(1550,450,-300,450,0)] *)
and p28_c0_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p28_c0_slow a0 ctx cc alt in
  (* arg 1, head: s(0,1000,1200,1000,0) *)
  match Jit.match_ground ah k43 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: [s(-1750,650,400,650,0),s(1550,450,-300,450,0)] *)
  match Jit.match_ground at k44 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 k42 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:light/3

   %% clause 0:  light(-473,567,-709).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Int (Z.of_int (-473)) : plTerm); p4_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p4_c0 a0 a1 a2 ctx cc alt
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (-473) -> p4_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  light(-473,567,-709). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: -473 *)
  let[@local] ok12 () =
  (* arg 2: 567 *)
  let[@local] ok11 () =
  (* arg 3: -709 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (-709)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (-709)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (567)) then ok11 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (567)) : plTerm); ok11 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (-473)) then ok12 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (-473)) : plTerm); ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: -473 *)
and p4_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p4_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: 567 *)
  let[@local] ok13 () =
  (* arg 3: -709 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (-709)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (-709)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (567)) then ok13 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (567)) : plTerm); ok13 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 (`Int (Z.of_int (-473)) : plTerm) alt
     && Jit.unify_b a1 (`Int (Z.of_int (567)) : plTerm) alt
     && Jit.unify_b a2 (`Int (Z.of_int (-709)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:floor_t/3

   %% clause 0:  floor_t(V0,V1,V2):-V1< -2,V0>8,!,V2 is V0*1024// -V1.
   %% clause 1:  floor_t(V0,V1,V2):-inf(V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_lt (Jit.int_of v1) (Z.of_int (-2)) && Jit.z_gt (Jit.int_of v0) (Z.of_int (8)) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: V2 is V0*1024// -V1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Z.of_int (1024))) (Jit.z_neg (Jit.int_of v1))) with
 | z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o17 ~me:Jit.me_is n1) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())
    | false -> p21_c1 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p21_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  floor_t(V0,V1,V2):-V1< -2,V0>8,!,V2 is V0*1024// -V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p21_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p21_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk34 = (fun alt ->
      (let kk33 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V2 is V0*1024// -V1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Z.of_int (1024))) (Jit.z_neg (Jit.int_of v1))) with
 | z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o17 ~me:Jit.me_is n1) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V2 is V0*1024// -V1 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Z.of_int (1024))) (Jit.z_neg (Jit.int_of v1))) with
 | z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o17 ~me:Jit.me_is n1) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())), cp)))) in (* jit: V0>8 => inline_compare(int_fast_path) *)
      (match Jit.z_gt (Jit.int_of v0) (Z.of_int (8)) with
 | true -> kk33 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GT_2 (>) v0 (`Int (Z.of_int (8)) : plTerm) then kk33 alt else plFail alt)))) in (* jit: V1< -2 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v1) (Z.of_int (-2)) with
 | true -> kk34 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v1 (`Int (Z.of_int (-2)) : plTerm) then kk34 alt else plFail alt)))

(* clause 1:  floor_t(V0,V1,V2):-inf(V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p21_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p21_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: inf(V2) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:specular/3

   %% clause 0:  specular(V0,V1,0):-V0=<0,!.
   %% clause 1:  specular(V0,V1,0):-V1=<0,!.
   %% clause 2:  specular(V0,V1,V2):-V6 is V0*V0//1024,V5 is V6*V6//1024,V4 is V5*V5//1024,V3 is V4*V4//1024,V2 is V3*V3//1024.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p23_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  specular(V0,V1,0):-V0=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: 0 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then p23_c0_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p23_c0_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups (fun alt -> p23_c0_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let kk36 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0=<0 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v0) (Z.of_int (0)) with
 | true -> kk36 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v0 (`Int (Z.of_int (0)) : plTerm) then kk36 alt else plFail alt)))

(* clause 1:  specular(V0,V1,0):-V1=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: 0 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then p23_c1_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p23_c1_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups (fun alt -> p23_c1_body v0 v1 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let kk37 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V1=<0 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v1) (Z.of_int (0)) with
 | true -> kk37 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v1 (`Int (Z.of_int (0)) : plTerm) then kk37 alt else plFail alt)))

(* clause 2:  specular(V0,V1,V2):-V6 is V0*V0//1024,V5 is V6*V6//1024,V4 is V5*V5//1024,V3 is V4*V4//1024,V2 is V3*V3//1024. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p23_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p23_c2_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V6 is V0*V0//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Jit.int_of v0)) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V5 is V6*V6//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v6) (Jit.int_of v6)) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v6) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V4 is V5*V5//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v5) (Jit.int_of v5)) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v5) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V3 is V4*V4//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v4) (Jit.int_of v4)) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v4) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V2 is V3*V3//1024 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v3) (Jit.int_of v3)) (Z.of_int (1024))) with
 | z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt)) alt)) alt)) alt)


(* ==========================================================================
   user:unshadowed/3

   %% clause 0:  unshadowed(0,V0,V0).
   %% clause 1:  unshadowed(1,V0,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); p2_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p2_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> (if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p2_c0_k a0 a1 a2 ctx cc alt | (1) -> p2_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
    else plFail alt)
  | _ -> plFail alt

(* clause 0:  unshadowed(0,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok7 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok7 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok7 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p2_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  unshadowed(1,V0,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 1 *)
  let[@local] ok8 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 0 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (1)) then ok8 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (1)) : plTerm); ok8 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 1 *)
and p2_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 0 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (`Int (Z.of_int (1)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:lit/9

   %% clause 0:  lit(V0,V1,V2,V3,V4,V5,V6,V7,0):-V0=<0,!.
   %% clause 1:  lit(V0,V1,V2,V3,V4,V5,V6,V7,V8):-shadowed(V1,V2,V3,V4,V5,V6,V7,V9),unshadowed(V9,V0,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p7_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p7_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  lit(V0,V1,V2,V3,V4,V5,V6,V7,0):-V0=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: 0 *)
  (match pl_deref a8 with
   | `Int y -> if y == (Z.of_int (0)) then p7_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p7_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk19 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0=<0 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v0) (Z.of_int (0)) with
 | true -> kk19 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v0 (`Int (Z.of_int (0)) : plTerm) then kk19 alt else plFail alt)))

(* clause 1:  lit(V0,V1,V2,V3,V4,V5,V6,V7,V8):-shadowed(V1,V2,V3,V4,V5,V6,V7,V9),unshadowed(V9,V0,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  p7_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 v8 alt
  then flush_wakeups (fun alt -> p7_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (* jit: shadowed(V1,V2,V3,V4,V5,V6,V7,V9) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: unshadowed(V9,V0,V8) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) (v0) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:shade/11

   %% clause 0:  shade(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10):-inf(V11),V1>=V11,V2>=V11,!,V10 is V7//5.
   %% clause 1:  shade(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10):-V1<V2,!,sphere_shade(V0,V1,V3,V4,V5,V6,V7,V8,V9,V10).
   %% clause 2:  shade(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10):-floor_shade(V2,V3,V5,V6,V7,V8,V9,V10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p1_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> (let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in let v9 = a9 in let v10 = a10 in (match Jit.z_lt (Jit.int_of v1) (Jit.int_of v2) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      (* jit: sphere_shade(V0,V1,V3,V4,V5,V6,V7,V8,V9,V10) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v1) (v3) (v4) (v5) (v6) (v7) (v8) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)
    | false -> p1_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
    | exception Jit.Not_int -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)))) alt)

(* clause 0:  shade(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10):-inf(V11),V1>=V11,V2>=V11,!,V10 is V7//5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 v8 alt
     && Jit.unify_b a9 v9 alt
     && Jit.unify_b a10 v10 alt
  then flush_wakeups (fun alt -> p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in 
  (* jit: inf(V11) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk5 = (fun alt ->
      (let kk4 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V10 is V7//5 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.int_of v7) (Z.of_int (5))) with
 | z -> if pl_unify v10 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o3 Jit.me_is v7 (`Int (Z.of_int (5)) : plTerm)) in if pl_unify v10 (n :> plTerm) ctx alt then cc alt else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V10 is V7//5 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.int_of v7) (Z.of_int (5))) with
 | z -> if pl_unify v10 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o3 Jit.me_is v7 (`Int (Z.of_int (5)) : plTerm)) in if pl_unify v10 (n :> plTerm) ctx alt then cc alt else plFail alt))), cp)))) in (* jit: V2>=V11 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v2) (Jit.int_of v11) with
 | true -> kk4 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v2 v11 then kk4 alt else plFail alt)))) in (* jit: V1>=V11 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v1) (Jit.int_of v11) with
 | true -> kk5 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v1 v11 then kk5 alt else plFail alt)))) alt) alt else plFail alt)

(* clause 1:  shade(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10):-V1<V2,!,sphere_shade(V0,V1,V3,V4,V5,V6,V7,V8,V9,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 v8 alt
     && Jit.unify_b a9 v9 alt
     && Jit.unify_b a10 v10 alt
  then flush_wakeups (fun alt -> p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  (let kk6 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: sphere_shade(V0,V1,V3,V4,V5,V6,V7,V8,V9,V10) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v1) (v3) (v4) (v5) (v6) (v7) (v8) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: sphere_shade(V0,V1,V3,V4,V5,V6,V7,V8,V9,V10) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v1) (v3) (v4) (v5) (v6) (v7) (v8) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (* jit: V1<V2 => inline_compare(int_fast_path) *)
      (match Jit.z_lt (Jit.int_of v1) (Jit.int_of v2) with
 | true -> kk6 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LT_2 (<) v1 v2 then kk6 alt else plFail alt)))

(* clause 2:  shade(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10):-floor_shade(V2,V3,V5,V6,V7,V8,V9,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p1_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 11 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 v8 alt
     && Jit.unify_b a9 v9 alt
     && Jit.unify_b a10 v10 alt
  then flush_wakeups (fun alt -> p1_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  (* jit: floor_shade(V2,V3,V5,V6,V7,V8,V9,V10) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v3) (v5) (v6) (v7) (v8) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:floor_shade/8

   %% clause 0:  floor_shade(V0,V1,V2,V3,V4,V5,V6,V7):-V9 is V1+V0*V3//1024,V10 is V2+V0*V5//1024,V19 is(V9 div 1024+V10 div 1024)mod 2,tile(V19,V14),light(V16,V17,V18),spheres(V15),shadowed(V15,V9,1,V10,V16,V17,V18,V13),dim(V13,V14,V12),V11 is-V4,mirror(V6,300,V9,1,V10,V3,V11,V5,V12,V8),V7 is V8*9000//(9000+V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  floor_shade(V0,V1,V2,V3,V4,V5,V6,V7):-V9 is V1+V0*V3//1024,V10 is V2+V0*V5//1024,V19 is(V9 div 1024+V10 div 1024)mod 2,tile(V19,V14),light(V16,V17,V18),spheres(V15),shadowed(V15,V9,1,V10,V16,V17,V18,V13),dim(V13,V14,V12),V11 is-V4,mirror(V6,300,V9,1,V10,V3,V11,V5,V12,V8),V7 is V8*9000//(9000+V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
  then flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v8 = plFreeVarWithID id and v12 = plFreeVarWithID (id + 1) and v13 = plFreeVarWithID (id + 2) and v15 = plFreeVarWithID (id + 3) and v18 = plFreeVarWithID (id + 4) and v17 = plFreeVarWithID (id + 5) and v16 = plFreeVarWithID (id + 6) and v14 = plFreeVarWithID (id + 7) in 
  (* jit: V9 is V1+V0*V3//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (Jit.z_add (Jit.int_of v1) (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Jit.int_of v3)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V10 is V2+V0*V5//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (Jit.z_add (Jit.int_of v2) (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Jit.int_of v5)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v5) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V19 is(V9 div 1024+V10 div 1024)mod 2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v19 = (match (Jit.z_floormod (Jit.z_add (Jit.z_floordiv (Jit.int_of v9) (Z.of_int (1024))) (Jit.z_floordiv (Jit.int_of v10) (Z.of_int (1024)))) (Z.of_int (2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v9) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o26 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v10) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o26 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (2)) : is_number) in o25 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: tile(V19,V14) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v19) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: light(V16,V17,V18) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v16) (v17) (v18) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: spheres(V15) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: shadowed(V15,V9,1,V10,V16,V17,V18,V13) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v15) (v9) ((`Int (Z.of_int (1)) : plTerm)) (v10) (v16) (v17) (v18) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: dim(V13,V14,V12) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v13) (v14) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V11 is-V4 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (Jit.z_neg (Jit.int_of v4)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op1_leaf o17 Jit.me_is v4)) :> plTerm)) in
      (fun alt ->
      (* jit: mirror(V6,300,V9,1,V10,V3,V11,V5,V12,V8) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v6) ((`Int (Z.of_int (300)) : plTerm)) (v9) ((`Int (Z.of_int (1)) : plTerm)) (v10) (v3) (v11) (v5) (v12) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V8*9000//(9000+V0) => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v8) (Z.of_int (9000))) (Jit.z_add (Z.of_int (9000)) (Jit.int_of v0))) with
 | z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = (`Int (Z.of_int (9000)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (`Int (Z.of_int (9000)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o10 ~me:Jit.me_is n1 n2) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt)

(* ==========================================================================
   user:mirror/10

   %% clause 0:  mirror(0,V0,V1,V2,V3,V4,V5,V6,V7,V7):-!.
   %% clause 1:  mirror(V0,0,V1,V2,V3,V4,V5,V6,V7,V7):-!.
   %% clause 2:  mirror(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V11 is V0-1,trace(V2,V3,V4,V5,V6,V7,V11,V10),V9 is(V8*(1024-V1)+V10*V1)//1024.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p8_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt)
  | #is_var -> p8_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | `Int z -> (let[@local] dflt () = p8_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt) in if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p8_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt) | _ -> dflt ())
    else dflt ())
  | _ -> p8_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)

(* clause 0:  mirror(0,V0,V1,V2,V3,V4,V5,V6,V7,V7):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok20 () =
  (* arg 2: V0 *)
  let v0 = a1 in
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
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V7 *)
  match Jit.unify_sync v7 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok20 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok20 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p8_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p8_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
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
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V7 *)
  match Jit.unify_sync v7 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a1 v0 alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v5 alt
     && Jit.unify_b a7 v6 alt
     && Jit.unify_b a8 v7 alt
     && Jit.unify_b a9 v7 alt
  then flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  mirror(V0,0,V1,V2,V3,V4,V5,V6,V7,V7):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 0 *)
  let[@local] ok21 () =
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
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V7 *)
  match Jit.unify_sync v7 a9 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt in
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (0)) then ok21 () else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); ok21 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (`Int (Z.of_int (0)) : plTerm) alt
     && Jit.unify_b a2 v1 alt
     && Jit.unify_b a3 v2 alt
     && Jit.unify_b a4 v3 alt
     && Jit.unify_b a5 v4 alt
     && Jit.unify_b a6 v5 alt
     && Jit.unify_b a7 v6 alt
     && Jit.unify_b a8 v7 alt
     && Jit.unify_b a9 v7 alt
  then flush_wakeups (fun alt -> p8_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  mirror(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V11 is V0-1,trace(V2,V3,V4,V5,V6,V7,V11,V10),V9 is(V8*(1024-V1)+V10*V1)//1024. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p8_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
     && Jit.unify_b a8 v8 alt
     && Jit.unify_b a9 v9 alt
  then flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in 
  (* jit: V11 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v11 = (match (Jit.z_sub (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o16 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: trace(V2,V3,V4,V5,V6,V7,V11,V10) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v3) (v4) (v5) (v6) (v7) (v11) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9 is(V8*(1024-V1)+V10*V1)//1024 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_add (Jit.z_mul (Jit.int_of v8) (Jit.z_sub (Z.of_int (1024)) (Jit.int_of v1))) (Jit.z_mul (Jit.int_of v10) (Jit.int_of v1))) (Z.of_int (1024))) with
 | z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = (let n1 = (`Int (Z.of_int (1024)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o16 ~me:Jit.me_is n1 n2) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v10) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)) alt)

(* ==========================================================================
   user:trace/8

   %% clause 0:  trace(V0,V1,V2,V3,V4,V5,V6,V7):-spheres(V11),inf(V12),nearest(V11,V0,V1,V2,V3,V4,V5,V12,none,V9,V8),floor_t(V1,V4,V10),shade(V8,V9,V10,V0,V1,V2,V3,V4,V5,V6,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt

(* clause 0:  trace(V0,V1,V2,V3,V4,V5,V6,V7):-spheres(V11),inf(V12),nearest(V11,V0,V1,V2,V3,V4,V5,V12,none,V9,V8),floor_t(V1,V4,V10),shade(V8,V9,V10,V0,V1,V2,V3,V4,V5,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p12_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
     && Jit.unify_b a6 v6 alt
     && Jit.unify_b a7 v7 alt
  then flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v10 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) in 
  (* jit: spheres(V11) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: inf(V12) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: nearest(V11,V0,V1,V2,V3,V4,V5,V12,none,V9,V8) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v11) (v0) (v1) (v2) (v3) (v4) (v5) (v12) ((`Atom "none" : plTerm)) (v9) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: floor_t(V1,V4,V10) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v1) (v4) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: shade(V8,V9,V10,V0,V1,V2,V3,V4,V5,V6,V7) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v8) (v9) (v10) (v0) (v1) (v2) (v3) (v4) (v5) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:sphere_shade/10

   %% clause 0:  sphere_shade(s(V0,V1,V2,V3,V4),V5,V6,V7,V8,V9,V10,V11,V12,V13):-V36 is V6+V5*V9//1024,V35 is V7+V5*V10//1024,V34 is V8+V5*V11//1024,V31 is(V36-V0)*1024//V3,V30 is(V35-V1)*1024//V3,V28 is(V34-V2)*1024//V3,V16 is V36+V31//64,V17 is V35+V30//64,V18 is V34+V28//64,light(V27,V26,V25),V32 is(V31*V27+V30*V26+V28*V25)//1024,spheres(V33),lit(V32,V33,V16,V17,V18,V27,V26,V25,V23),V29 is(V9*V31+V10*V30+V1 ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p29 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p29_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("s", 5) -> p29_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  sphere_shade(s(V0,V1,V2,V3,V4),V5,V6,V7,V8,V9,V10,V11,V12,V13):-V36 is V6+V5*V9//1024,V35 is V7+V5*V10//1024,V34 is V8+V5*V11//1024,V31 is(V36-V0)*1024//V3,V30 is(V35-V1)*1024//V3,V28 is(V34-V2)*1024//V3,V16 is V36+V31//64,V17 is V35+V30//64,V18 is V34+V28//64,light(V27,V26,V25),V32 is(V31*V27+V30*V26+V28*V25)//1024,spheres(V33),lit(V32,V33,V16,V17,V18,V27,V26,V25,V23),V29 is(V9*V31+V10*V30+V1 ... *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let[@local] slow () = p29_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt in
  (* arg 1: s(V0,V1,V2,V3,V4) *)
  let st, v0, v1, v2, v3, v4 = match pl_deref a0 with
    | `CompoundN ("s", xs) when Array.length xs = 5 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in let v4 = xs.(4) in
        (Ok, v0, v1, v2, v3, v4)
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in Jit.bind_plain v ((pl_callable "s" [| v0; v1; v2; v3; v4 |]) :> plTerm); (Ok, v0, v1, v2, v3, v4)
    | t -> (Jit.compound_mismatch t "s" 5, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  (* arg 4: V7 *)
  let v7 = a3 in
  (* arg 5: V8 *)
  let v8 = a4 in
  (* arg 6: V9 *)
  let v9 = a5 in
  (* arg 7: V10 *)
  let v10 = a6 in
  (* arg 8: V11 *)
  let v11 = a7 in
  (* arg 9: V12 *)
  let v12 = a8 in
  (* arg 10: V13 *)
  let v13 = a9 in
  p29_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 14 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) and v12 = plFreeVarWithID (id + 12) and v13 = plFreeVarWithID (id + 13) in 
  if Jit.unify_b a0 ((pl_callable "s" [| v0; v1; v2; v3; v4 |]) :> plTerm) alt
     && Jit.unify_b a1 v5 alt
     && Jit.unify_b a2 v6 alt
     && Jit.unify_b a3 v7 alt
     && Jit.unify_b a4 v8 alt
     && Jit.unify_b a5 v9 alt
     && Jit.unify_b a6 v10 alt
     && Jit.unify_b a7 v11 alt
     && Jit.unify_b a8 v12 alt
     && Jit.unify_b a9 v13 alt
  then flush_wakeups (fun alt -> p29_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p29_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v15 = plFreeVarWithID id and v14 = plFreeVarWithID (id + 1) and v23 = plFreeVarWithID (id + 2) and v33 = plFreeVarWithID (id + 3) and v25 = plFreeVarWithID (id + 4) and v26 = plFreeVarWithID (id + 5) and v27 = plFreeVarWithID (id + 6) in 
  (* jit: V36 is V6+V5*V9//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v36 = (match (Jit.z_add (Jit.int_of v6) (Jit.z_tdiv (Jit.z_mul (Jit.int_of v5) (Jit.int_of v9)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v6) in let n2 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v9) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V35 is V7+V5*V10//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v35 = (match (Jit.z_add (Jit.int_of v7) (Jit.z_tdiv (Jit.z_mul (Jit.int_of v5) (Jit.int_of v10)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v7) in let n2 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v10) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V34 is V8+V5*V11//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v34 = (match (Jit.z_add (Jit.int_of v8) (Jit.z_tdiv (Jit.z_mul (Jit.int_of v5) (Jit.int_of v11)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v11) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V31 is(V36-V0)*1024//V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v31 = (match (Jit.z_tdiv (Jit.z_mul (Jit.z_sub (Jit.int_of v36) (Jit.int_of v0)) (Z.of_int (1024))) (Jit.int_of v3)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v36) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o16 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V30 is(V35-V1)*1024//V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v30 = (match (Jit.z_tdiv (Jit.z_mul (Jit.z_sub (Jit.int_of v35) (Jit.int_of v1)) (Z.of_int (1024))) (Jit.int_of v3)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v35) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o16 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V28 is(V34-V2)*1024//V3 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v28 = (match (Jit.z_tdiv (Jit.z_mul (Jit.z_sub (Jit.int_of v34) (Jit.int_of v2)) (Z.of_int (1024))) (Jit.int_of v3)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v34) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o16 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V16 is V36+V31//64 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v16 = (match (Jit.z_add (Jit.int_of v36) (Jit.z_tdiv (Jit.int_of v31) (Z.of_int (64)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v36) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v31) in let n2 = (`Int (Z.of_int (64)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V17 is V35+V30//64 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v17 = (match (Jit.z_add (Jit.int_of v35) (Jit.z_tdiv (Jit.int_of v30) (Z.of_int (64)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v35) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v30) in let n2 = (`Int (Z.of_int (64)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V18 is V34+V28//64 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v18 = (match (Jit.z_add (Jit.int_of v34) (Jit.z_tdiv (Jit.int_of v28) (Z.of_int (64)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v34) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v28) in let n2 = (`Int (Z.of_int (64)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: light(V27,V26,V25) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v27) (v26) (v25) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V32 is(V31*V27+V30*V26+V28*V25)//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v32 = (match (Jit.z_tdiv (Jit.z_add (Jit.z_add (Jit.z_mul (Jit.int_of v31) (Jit.int_of v27)) (Jit.z_mul (Jit.int_of v30) (Jit.int_of v26))) (Jit.z_mul (Jit.int_of v28) (Jit.int_of v25))) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v31) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v27) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v30) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v26) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v28) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v25) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: spheres(V33) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v33) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lit(V32,V33,V16,V17,V18,V27,V26,V25,V23) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v32) (v33) (v16) (v17) (v18) (v27) (v26) (v25) (v23) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V29 is(V9*V31+V10*V30+V11*V28)//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v29 = (match (Jit.z_tdiv (Jit.z_add (Jit.z_add (Jit.z_mul (Jit.int_of v9) (Jit.int_of v31)) (Jit.z_mul (Jit.int_of v10) (Jit.int_of v30))) (Jit.z_mul (Jit.int_of v11) (Jit.int_of v28))) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v9) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v31) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v10) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v30) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v11) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v28) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V19 is V9-2*V29*V31//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v19 = (match (Jit.z_sub (Jit.int_of v9) (Jit.z_tdiv (Jit.z_mul (Jit.z_mul (Z.of_int (2)) (Jit.int_of v29)) (Jit.int_of v31)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v9) in let n2 = (let n1 = (let n1 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v29) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v31) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o16 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V20 is V10-2*V29*V30//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v20 = (match (Jit.z_sub (Jit.int_of v10) (Jit.z_tdiv (Jit.z_mul (Jit.z_mul (Z.of_int (2)) (Jit.int_of v29)) (Jit.int_of v30)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v10) in let n2 = (let n1 = (let n1 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v29) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v30) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o16 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V21 is V11-2*V29*V28//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v21 = (match (Jit.z_sub (Jit.int_of v11) (Jit.z_tdiv (Jit.z_mul (Jit.z_mul (Z.of_int (2)) (Jit.int_of v29)) (Jit.int_of v28)) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v11) in let n2 = (let n1 = (let n1 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v29) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v28) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o16 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V24 is(V19*V27+V20*V26+V21*V25)//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v24 = (match (Jit.z_tdiv (Jit.z_add (Jit.z_add (Jit.z_mul (Jit.int_of v19) (Jit.int_of v27)) (Jit.z_mul (Jit.int_of v20) (Jit.int_of v26))) (Jit.z_mul (Jit.int_of v21) (Jit.int_of v25))) (Z.of_int (1024))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v19) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v27) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v20) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v26) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v21) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v25) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: specular(V24,V23,V14) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v24) (v23) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V22 is 120+V23*760//1024 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v22 = (match (Jit.z_add (Z.of_int (120)) (Jit.z_tdiv (Jit.z_mul (Jit.int_of v23) (Z.of_int (760))) (Z.of_int (1024)))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (`Int (Z.of_int (120)) : is_number) in let n2 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v23) in let n2 = (`Int (Z.of_int (760)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: mirror(V12,V4,V16,V17,V18,V19,V20,V21,V22,V15) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v12) (v4) (v16) (v17) (v18) (v19) (v20) (v21) (v22) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V13 is V15+V14 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_add (Jit.int_of v15) (Jit.int_of v14)) with
 | z -> if pl_unify v13 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> (let n = (Jit.op2_leaves o10 Jit.me_is v15 v14) in if pl_unify v13 (n :> plTerm) ctx alt then cc alt else plFail alt))) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt)) alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)


(* ==========================================================================
   user:level/2

   %% clause 0:  level(V0,9):-V0>=1024,!.
   %% clause 1:  level(V0,0):-V0=<0,!.
   %% clause 2:  level(V1,V0):-V0 is V1*10//1024.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p17_c1_slow a0 a1 ctx cc (plPushAlt (fun alt -> p17_c2_slow a0 a1 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p17_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p17_c2 a0 a1 ctx cc alt) alt)) alt)

(* clause 0:  level(V0,9):-V0>=1024,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 9 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (9)) then p17_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (9)) : plTerm); p17_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (`Int (Z.of_int (9)) : plTerm) alt
  then flush_wakeups (fun alt -> p17_c0_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 (ctx:pl_context) cc alt =
  (let kk27 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=1024 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Z.of_int (1024)) with
 | true -> kk27 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 (`Int (Z.of_int (1024)) : plTerm) then kk27 alt else plFail alt)))

(* clause 1:  level(V0,0):-V0=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 0 *)
  (match pl_deref a1 with
   | `Int y -> if y == (Z.of_int (0)) then p17_c1_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p17_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (`Int (Z.of_int (0)) : plTerm) alt
  then flush_wakeups (fun alt -> p17_c1_body v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p17_c1_body v0 (ctx:pl_context) cc alt =
  (let kk28 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0=<0 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v0) (Z.of_int (0)) with
 | true -> kk28 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v0 (`Int (Z.of_int (0)) : plTerm) then kk28 alt else plFail alt)))

(* clause 2:  level(V1,V0):-V0 is V1*10//1024. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c2 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p17_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v1 alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p17_c2_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p17_c2_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: V0 is V1*10//1024 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v1) (Z.of_int (10))) (Z.of_int (1024))) with
 | z -> if pl_unify v0 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (10)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v0 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


(* ==========================================================================
   user:normalize/6

   %% clause 0:  normalize(V0,V1,V2,V3,V4,V5):-V7 is V0*V0+V1*V1+V2*V2,isqrt(V7,V6),V3 is V0*1024//V6,V4 is V1*1024//V6,V5 is V2*1024//V6.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p19_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  normalize(V0,V1,V2,V3,V4,V5):-V7 is V0*V0+V1*V1+V2*V2,isqrt(V7,V6),V3 is V0*1024//V6,V4 is V1*1024//V6,V5 is V2*1024//V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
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
  p19_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
  then flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: V7 is V0*V0+V1*V1+V2*V2 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_add (Jit.z_add (Jit.z_mul (Jit.int_of v0) (Jit.int_of v0)) (Jit.z_mul (Jit.int_of v1) (Jit.int_of v1))) (Jit.z_mul (Jit.int_of v2) (Jit.int_of v2))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o18 ~me:Jit.me_is n1 n2) in o10 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: isqrt(V7,V6) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk31 = (fun alt ->
      (let kk30 = (fun alt ->
      (* jit: V5 is V2*1024//V6 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v2) (Z.of_int (1024))) (Jit.int_of v6)) with
 | z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v6) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (* jit: V4 is V1*1024//V6 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v1) (Z.of_int (1024))) (Jit.int_of v6)) with
 | z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk30 alt | _ -> flush_wakeups kk30 alt) else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v6) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk30 alt | _ -> flush_wakeups kk30 alt) else plFail alt) in general ()))) in (* jit: V3 is V0*1024//V6 => inline_is(int_fast_path,unified) *)
      (match (Jit.z_tdiv (Jit.z_mul (Jit.int_of v0) (Z.of_int (1024))) (Jit.int_of v6)) with
 | z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt
 | exception Jit.Not_int -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v6) in o3 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:pixel/5

   %% clause 0:  pixel(V0,V1,V2,V3,V4):-V9 is(2*V0-V2)*1024//(2*V3),V10 is(V3-2*V1)*1024//V3-420,normalize(V9,V10,1536,V6,V7,V8),trace(0,1500,-2900,V6,V7,V8,2,V5),level(V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p10_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  pixel(V0,V1,V2,V3,V4):-V9 is(2*V0-V2)*1024//(2*V3),V10 is(V3-2*V1)*1024//V3-420,normalize(V9,V10,1536,V6,V7,V8),trace(0,1500,-2900,V6,V7,V8,2,V5),level(V5,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  p10_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
  then flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v5 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v7 = plFreeVarWithID (id + 2) and v6 = plFreeVarWithID (id + 3) in 
  (* jit: V9 is(2*V0-V2)*1024//(2*V3) => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (Jit.z_tdiv (Jit.z_mul (Jit.z_sub (Jit.z_mul (Z.of_int (2)) (Jit.int_of v0)) (Jit.int_of v2)) (Z.of_int (1024))) (Jit.z_mul (Z.of_int (2)) (Jit.int_of v3))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v2) in o16 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o18 ~me:Jit.me_is n1 n2) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: V10 is(V3-2*V1)*1024//V3-420 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v10 = (match (Jit.z_sub (Jit.z_tdiv (Jit.z_mul (Jit.z_sub (Jit.int_of v3) (Jit.z_mul (Z.of_int (2)) (Jit.int_of v1))) (Z.of_int (1024))) (Jit.int_of v3)) (Z.of_int (420))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> let[@inline never] general () = (((let n1 = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (let n1 = (`Int (Z.of_int (2)) : is_number) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o18 ~me:Jit.me_is n1 n2) in o16 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (1024)) : is_number) in o18 ~me:Jit.me_is n1 n2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v3) in o3 ~me:Jit.me_is n1 n2) in let n2 = (`Int (Z.of_int (420)) : is_number) in o16 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: normalize(V9,V10,1536,V6,V7,V8) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v9) (v10) ((`Int (Z.of_int (1536)) : plTerm)) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: trace(0,1500,-2900,V6,V7,V8,2,V5) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 ((`Int (Z.of_int (0)) : plTerm)) ((`Int (Z.of_int (1500)) : plTerm)) ((`Int (Z.of_int (-2900)) : plTerm)) (v6) (v7) (v8) ((`Int (Z.of_int (2)) : plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: level(V5,V4) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)


(* ==========================================================================
   user:cols/6

   %% clause 0:  cols(V0,V1,V2,V3,V4,V4):-V0>=V2,!.
   %% clause 1:  cols(V0,V1,V2,V3,V4,V5):-pixel(V0,V1,V2,V3,V8),V7 is V4+V8,V6 is V0+1,cols(V6,V1,V2,V3,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  cols(V0,V1,V2,V3,V4,V4):-V0>=V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v4 alt
  then flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk22 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V2 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v2) with
 | true -> kk22 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v2 then kk22 alt else plFail alt)))

(* clause 1:  cols(V0,V1,V2,V3,V4,V5):-pixel(V0,V1,V2,V3,V8),V7 is V4+V8,V6 is V0+1,cols(V6,V1,V2,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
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
  p9_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
     && Jit.unify_b a5 v5 alt
  then flush_wakeups (fun alt -> p9_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in 
  (* jit: pixel(V0,V1,V2,V3,V8) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V7 is V4+V8 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (Jit.z_add (Jit.int_of v4) (Jit.int_of v8)) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o10 Jit.me_is v4 v8)) :> plTerm)) in
      (fun alt ->
      (* jit: V6 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o10 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: cols(V6,V1,V2,V3,V7,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:rows/5

   %% clause 0:  rows(V0,V1,V2,V3,V3):-V0>=V2,!.
   %% clause 1:  rows(V0,V1,V2,V3,V4):-cols(0,V0,V1,V2,V3,V6),V5 is V0+1,rows(V5,V1,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  rows(V0,V1,V2,V3,V3):-V0>=V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v3 alt
  then flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk9 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V2 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v2) with
 | true -> kk9 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v2 then kk9 alt else plFail alt)))

(* clause 1:  rows(V0,V1,V2,V3,V4):-cols(0,V0,V1,V2,V3,V6),V5 is V0+1,rows(V5,V1,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  p3_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
     && Jit.unify_b a4 v4 alt
  then flush_wakeups (fun alt -> p3_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (* jit: cols(0,V0,V1,V2,V3,V6) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 ((`Int (Z.of_int (0)) : plTerm)) (v0) (v1) (v2) (v3) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o10 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: rows(V5,V1,V2,V6,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v5) (v1) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(img(V2,V1),V0):-rows(0,V2,V1,0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("img", 2) -> p11_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(img(V2,V1),V0):-rows(0,V2,V1,0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p11_c0_slow a0 a1 ctx cc alt in
  (* arg 1: img(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("img", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v ((pl_callable "img" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "img" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 ((pl_callable "img" [| v2; v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p11_c0_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p11_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: rows(0,V2,V1,0,V0) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 ((`Int (Z.of_int (0)) : plTerm)) (v2) (v1) ((`Int (Z.of_int (0)) : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:show_cols/4

   %% clause 0:  show_cols(V0,V1,V2,V3):-V0>=V2,!.
   %% clause 1:  show_cols(V0,V1,V2,V3):-pixel(V0,V1,V2,V3,V6),sub_atom(' .:-=+*#%@',V6,1,V7,V5),put_char(V5),V4 is V0+1,show_cols(V4,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p31 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p31_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v2) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | false -> p31_c1 a0 a1 a2 a3 ctx cc alt
    | exception Jit.Not_int -> p31_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 ctx cc alt) alt)))

(* clause 0:  show_cols(V0,V1,V2,V3):-V0>=V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p31_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk46 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V2 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v2) with
 | true -> kk46 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v2 then kk46 alt else plFail alt)))

(* clause 1:  show_cols(V0,V1,V2,V3):-pixel(V0,V1,V2,V3,V6),sub_atom(' .:-=+*#%@',V6,1,V7,V5),put_char(V5),V4 is V0+1,show_cols(V4,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p31_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
     && Jit.unify_b a3 v3 alt
  then flush_wakeups (fun alt -> p31_c1_body v0 v1 v2 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p31_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v5 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v6 = plFreeVarWithID (id + 2) in 
  (* jit: pixel(V0,V1,V2,V3,V6) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sub_atom(' .:-=+*#%@',V6,1,V7,V5) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| (`Atom " .:-=+*#%@" : plTerm); v6; (`Int (Z.of_int (1)) : plTerm); v7; v5 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk47 = (fun alt ->
      (* jit: V4 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o10 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: show_cols(V4,V1,V2,V3) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v4) (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: put_char(V5) => positional_det(plDx__put_char_1) *)
      (plDx__put_char_1 (v5) (ctx_in m2 ctx) alt; (match !pending_wakeups with [] -> kk47 alt | _ -> flush_wakeups kk47 alt)))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:show_rows/3

   %% clause 0:  show_rows(V0,V1,V2):-V0>=V2,!.
   %% clause 1:  show_rows(V0,V1,V2):-show_cols(0,V0,V1,V2),nl,V3 is V0+1,show_rows(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v2) with
    | true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | false -> p13_c1 a0 a1 a2 ctx cc alt
    | exception Jit.Not_int -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  show_rows(V0,V1,V2):-V0>=V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p13_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p13_c0_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk23 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>=V2 => inline_compare(int_fast_path) *)
      (match Jit.z_ge (Jit.int_of v0) (Jit.int_of v2) with
 | true -> kk23 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_GEQ_2 (>=) v0 v2 then kk23 alt else plFail alt)))

(* clause 1:  show_rows(V0,V1,V2):-show_cols(0,V0,V1,V2),nl,V3 is V0+1,show_rows(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p13_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 v1 alt
     && Jit.unify_b a2 v2 alt
  then flush_wakeups (fun alt -> p13_c1_body v0 v1 v2 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: show_cols(0,V0,V1,V2) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 ((`Int (Z.of_int (0)) : plTerm)) (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk24 = (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (Jit.z_add (Jit.int_of v0) (Z.of_int (1))) with
 | z -> plIntTerm_of_z z
 | exception Jit.Not_int -> (((Jit.op2_leaves o10 Jit.me_is v0 (`Int (Z.of_int (1)) : plTerm))) :> plTerm)) in
      (fun alt ->
      (* jit: show_rows(V3,V1,V2) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (* jit: nl => positional_det(plDx__nl_0) *)
      (plDx__nl_0  (ctx_in m2 ctx) alt; (match !pending_wakeups with [] -> kk24 alt | _ -> flush_wakeups kk24 alt)))) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(img(78,36)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p30_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("img", 2) -> p30_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(img(78,36)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p30_c0_slow a0 ctx cc alt in
  (* arg 1: img(78,36) *)
  match Jit.match_ground a0 k45 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 k45 alt
  then flush_wakeups cc alt
  else plFail alt


(* ==========================================================================
   user:ray_show/0

   %% clause 0:  ray_show:-data(img(V0,V1)),show_rows(0,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow  ctx cc alt | [] ->
  (* jit: entry => no_indexing -- arity 0 *)
      p15_c0  ctx cc alt

(* clause 0:  ray_show:-data(img(V0,V1)),show_rows(0,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 (ctx:pl_context) cc alt =
  p15_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow (ctx:pl_context) cc alt =
  flush_wakeups (fun alt -> p15_c0_body ctx cc alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  (* jit: data(img(V0,V1)) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (((pl_callable "img" [| v0; v1 |]) :> plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: show_rows(0,V0,V1) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 ((`Int (Z.of_int (0)) : plTerm)) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

let () = Jit.register "9917f2352e592839a88ef2a470a9acb4" (fun () ->
  let batch = "9917f2352e592839a88ef2a470a9acb4" in
  Jit.install batch "user" "nearest" 11 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "shade" 11 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "unshadowed" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "rows" 5 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "light" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "newton_" 4 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "root" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lit" 9 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "mirror" 10 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "cols" 6 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "pixel" 5 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "trace" 8 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "show_rows" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "sphere_t" 8 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "ray_show" 0 (fun args ctx cc alt -> p15  ctx cc alt);
  Jit.install batch "user" "floor_shade" 8 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "level" 2 (fun args ctx cc alt -> p17 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "shadowed" 8 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "normalize" 6 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "front" 2 (fun args ctx cc alt -> p20 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "floor_t" 3 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "shadowed_" 9 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "specular" 3 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "newton" 3 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "dim" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "inf" 1 (fun args ctx cc alt -> p26 args.(0) ctx cc alt);
  Jit.install batch "user" "tile" 2 (fun args ctx cc alt -> p27 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "spheres" 1 (fun args ctx cc alt -> p28 args.(0) ctx cc alt);
  Jit.install batch "user" "sphere_shade" 10 (fun args ctx cc alt -> p29 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p30 args.(0) ctx cc alt);
  Jit.install batch "user" "show_cols" 4 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "closer" 6 (fun args ctx cc alt -> p32 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "isqrt" 2 (fun args ctx cc alt -> p33 args.(0) args.(1) ctx cc alt);
  ())
