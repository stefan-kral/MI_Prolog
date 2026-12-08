[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let o4 = Jit.op2 "mod"
let o7 = Jit.op2 "+"



(* ==========================================================================
   user:remove/3

   %% clause 0:  remove(V0,[],[]).
   %% clause 1:  remove(V0,[V2|V1],V3):-V2 mod V0=\=0,!,V3=[V2|V4],remove(V0,V1,V4).
   %% clause 2:  remove(V0,[V2|V1],V3):-remove(V0,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  remove(V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  remove(V0,[V2|V1],V3):-V2 mod V0=\=0,!,V3=[V2|V4],remove(V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  p2_c1_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk3 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk2 = (fun alt ->
      (* jit: remove(V0,V1,V4) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=[V2|V4] => inline_unify *)
      (if pl_unify v3 (Jit.cons v2 v4) ctx alt then (match !pending_wakeups with [] -> kk2 alt | _ -> flush_wakeups kk2 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk2 = (fun alt ->
      (* jit: remove(V0,V1,V4) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=[V2|V4] => inline_unify *)
      (if pl_unify v3 (Jit.cons v2 v4) ctx alt then (match !pending_wakeups with [] -> kk2 alt | _ -> flush_wakeups kk2 alt) else plFail alt))), cp)))) in (* jit: V2 mod V0=\=0 => inline_compare(general) *)
      (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (let n1 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v2) in let n2 = (BasicArithmetic.num ~me:k__Arith_NEQ_2 v0) in o4 ~me:k__Arith_NEQ_2 n1 n2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_NEQ_2 n1 (<>) n2 then kk3 alt else plFail alt))

(* clause 2:  remove(V0,[V2|V1],V3):-remove(V0,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  p2_c2_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (* jit: remove(V0,V1,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:sift/2

   %% clause 0:  sift([],[]).
   %% clause 1:  sift([V1|V2],[V1|V0]):-remove(V1,V2,V3),sift(V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p3_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p3_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p3_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p3_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  sift([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p3_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  sift([V1|V2],[V1|V0]):-remove(V1,V2,V3),sift(V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h5 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h5), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  p3_c1_body v1 v2 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V2] *)
and p3_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h6 = head_of_CONS c and v0 = tail_of_CONS c in
        ((Jit.unify_sync v1 h6), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 ctx cc alt | Ok ->
  p3_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: remove(V1,V2,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sift(V3,V0) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:integers/3

   %% clause 0:  integers(V0,V1,[V0|V2]):-V0=<V1,!,V3 is V0+1,integers(V3,V1,V2).
   %% clause 1:  integers(V0,V1,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  integers(V0,V1,[V0|V2]):-V0=<V1,!,V3 is V0+1,integers(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V0|V2] *)
  let st, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h9 = head_of_CONS c and v2 = tail_of_CONS c in
        ((Jit.unify_sync v0 h9), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v2), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v0 v2) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk8 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o7 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: integers(V3,V1,V2) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o7 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: integers(V3,V1,V2) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk8 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk8 alt else plFail alt) in general ()))

(* clause 1:  integers(V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:primes/2

   %% clause 0:  primes(V1,V0):-integers(2,V1,V2),sift(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  primes(V1,V0):-integers(2,V1,V2),sift(V2,V0). *)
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
  let v2 = plFreshVar () in 
  (* jit: integers(2,V1,V2) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 ((`Int (Z.of_int (2)) : plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sift(V2,V0) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-primes(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p0_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-primes(V1,V0). *)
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
  (* jit: primes(V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(98).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | `Int z -> if Z.equal z (Z.of_int (98)) then p4_c0_k a0 ctx cc alt else plFail alt
  | _ -> plFail alt

(* clause 0:  data(98). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: 98 *)
  match Jit.match_atomic a0 (`Int (Z.of_int (98)) : plTerm) with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: 98 *)
and p4_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Int (Z.of_int (98)) : plTerm) (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "35961f9b97a55ce02f9db62d5996d162" (fun () ->
  let batch = "35961f9b97a55ce02f9db62d5996d162" in
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "primes" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "remove" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "sift" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "integers" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  ())
