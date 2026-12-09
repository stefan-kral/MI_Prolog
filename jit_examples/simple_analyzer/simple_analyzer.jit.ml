[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let r10 = Jit.find_ref "user" "sort" 2
(* part/4 *)
let k12 : plTerm = (`Compound2 ("/", (`Atom "part" : plTerm), (`Int (Z.of_int (4)) : plTerm)) : plTerm)
(* '$cut_part/4_1'/5 *)
let k13 : plTerm = (`Compound2 ("/", (`Atom "$cut_part/4_1" : plTerm), (`Int (Z.of_int (5)) : plTerm)) : plTerm)
(* '$fac_$cut_part/4_1/5_2'/6 *)
let k14 : plTerm = (`Compound2 ("/", (`Atom "$fac_$cut_part/4_1/5_2" : plTerm), (`Int (Z.of_int (6)) : plTerm)) : plTerm)
(* qsort/3 *)
let k15 : plTerm = (`Compound2 ("/", (`Atom "qsort" : plTerm), (`Int (Z.of_int (3)) : plTerm)) : plTerm)
(* main/0 *)
let k16 : plTerm = (`Compound2 ("/", (`Atom "main" : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm)
(* [1,2] *)
let k17 : plTerm = (`List ((`Int (Z.of_int (1)) : plTerm), [(`Int (Z.of_int (2)) : plTerm)]) : plTerm)
(* main:-true *)
let k18 : plTerm = (`Compound2 (":-", (`Atom "main" : plTerm), (`Atom "true" : plTerm)) : plTerm)
let o22 = Jit.op2 "+"
let o123 = Jit.op2 "-"



(* ==========================================================================
   user:make_key/2

   %% clause 0:  make_key([],[]).
   %% clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p0_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  make_key([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_nil a1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: [] *)
  match Jit.match_nil a1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify_nil a1 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1-dummy|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h2 = head_of_CONS c and v0 = tail_of_CONS c in
        ((match pl_deref h2 with
          | `Pair (x3, x4) ->
              (match Jit.unify_sync v1 x3 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x4 (`Atom "dummy" : plTerm) "dummy")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "-" 2), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm) v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V2] *)
and p0_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1-dummy|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h5 = head_of_CONS c and v0 = tail_of_CONS c in
        ((match pl_deref h5 with
          | `Pair (x6, x7) ->
              (match Jit.unify_sync v1 x6 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x7 (`Atom "dummy" : plTerm) "dummy")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "-" 2), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm) v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 ctx cc alt | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (* jit: make_key(V2,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p51 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p51_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p51_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p51_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p51_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p51_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let kk60 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk59 = (fun alt ->
      (* jit: V3=[V0|V2] => inline_unify *)
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk59 = (fun alt ->
      (* jit: V3=[V0|V2] => inline_unify *)
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk59 alt | _ -> flush_wakeups kk59 alt) else plFail alt))), cp)))) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk60 alt | _ -> flush_wakeups kk60 alt) else plFail alt))) alt else plFail alt)

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p51_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p51_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p51_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: nonvar(V0) => inline_test *)
      (if pl_is_nonvar (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: functor(V0,V5,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (let kk61 = (fun alt ->
      (* jit: varbag(V0,1,V3,V4,V2) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk61 alt | _ -> flush_wakeups kk61 alt) else plFail alt))) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: functor(V0,V5,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (let kk61 = (fun alt ->
      (* jit: varbag(V0,1,V3,V4,V2) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk61 alt | _ -> flush_wakeups kk61 alt) else plFail alt))) alt)), cp)))) alt else plFail alt)

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5 is V1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p48 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p48_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p48_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p48_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p48_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk50 = (fun alt ->
      (let kk49 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk49 alt | _ -> flush_wakeups kk49 alt) else plFail alt))) in (* jit: V1>V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk50 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk50 alt else plFail alt) in general ()))

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5 is V1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p48_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p48_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p48_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let kk55 = (fun alt ->
      (let kk54 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk53 = (fun alt ->
      (* jit: arg(V1,V0,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v1) (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk52 = (fun alt ->
      (* jit: varbag(V8,V9,V7) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk51 = (fun alt ->
      (* jit: varbag(V0,V5,V2,V6,V4) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk51 alt | _ -> flush_wakeups kk51 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk53 alt | _ -> flush_wakeups kk53 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk53 = (fun alt ->
      (* jit: arg(V1,V0,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v1) (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk52 = (fun alt ->
      (* jit: varbag(V8,V9,V7) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk51 = (fun alt ->
      (* jit: varbag(V0,V5,V2,V6,V4) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk51 alt | _ -> flush_wakeups kk51 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk52 alt | _ -> flush_wakeups kk52 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk53 alt | _ -> flush_wakeups kk53 alt) else plFail alt))), cp)))) in (* jit: V3=V11 => inline_unify *)
      (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk55 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk55 alt else plFail alt) in general ()))


(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  varbag(V1,V0):-varbag(V1,V0,[]). *)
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
  (* jit: varbag(V1,V0,[]) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:get_entry_modes/6

   %% clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!.
   %% clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7 is V1+1,get_entry_modes(V0,V7,V2,V3,V4,V5).
   %% clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6 is V1+1,get_entry_modes(V0,V6,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  (* arg 6: [] *)
  match Jit.match_nil a5 with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p22_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify_nil a5 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk21 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V1>V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk21 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk21 alt else plFail alt) in general ()))

(* clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7 is V1+1,get_entry_modes(V0,V7,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  (* arg 6: [V6|V5] *)
  let st, v6, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p22_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v6 v5 (ctx:pl_context) cc alt =
  (let kk27 = (fun alt ->
      (* jit: arg(V1,V4,V0) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo25 = fn__arg_3_iio ~me:k__arg_3 (v1) (v4) ctx alt in
      if fo25 == pl_null then plFail alt else (let kk26 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V1,V3,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo23 = fn__arg_3_iio ~me:k__arg_3 (v1) (v3) ctx alt in
      if fo23 == pl_null then plFail alt else (let kk24 = (fun alt ->
      (* jit: V7 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V7,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v6 fo23 ctx alt then (match !pending_wakeups with [] -> kk24 alt | _ -> flush_wakeups kk24 alt) else plFail alt)))) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V1,V3,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo23 = fn__arg_3_iio ~me:k__arg_3 (v1) (v3) ctx alt in
      if fo23 == pl_null then plFail alt else (let kk24 = (fun alt ->
      (* jit: V7 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V7,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v6 fo23 ctx alt then (match !pending_wakeups with [] -> kk24 alt | _ -> flush_wakeups kk24 alt) else plFail alt)))), cp)))) in (if pl_unify v0 fo25 ctx alt then (match !pending_wakeups with [] -> kk26 alt | _ -> flush_wakeups kk26 alt) else plFail alt)))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk27 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk27 alt else plFail alt) in general ()))

(* clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6 is V1+1,get_entry_modes(V0,V6,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p22_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (let kk28 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V6 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V6,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V6 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V6,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)), cp)))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk28 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk28 alt else plFail alt) in general ()))


(* ==========================================================================
   user:get_entry_modes/4

   %% clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p18_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p18_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: functor(V1,V6,V5) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v6, v5) = fn__functor_3_ioo ~me:k__functor_3 (v1) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: get_entry_modes(V0,1,V5,V1,V2,V4) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v5) (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V4,V3) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p29_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: varbag(V1,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V2,V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p30_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p30_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p30_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p30_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p30_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p30_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p30_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p30_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p30_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p30_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p30_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p30_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p30_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p30_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p30_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V2,V1,V0,V3) => direct_call(p69) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p69 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p69_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p69_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p69_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p69_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p69_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h130 = head_of_CONS c and t131 = tail_of_CONS c in
        match Jit.unify_sync v0 h130 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t131)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p69_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h132 = head_of_CONS c and t133 = tail_of_CONS c in
        match Jit.unify_sync v0 h132 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t133)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p69_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p69_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p69_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p69_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p69_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  p69_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p69_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p69_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: unionv_3(V5,V2,V3,V1,V0,V4) => direct_call(p58) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p58 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p58_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p58_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p58_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p58_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atom a0 (`Atom "<" : plTerm) "<" with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h103 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h103), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p58_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h104 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h104), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p58_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V1,V2,V3,V4) => direct_call(p69) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h105 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h105), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p58_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h106 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h106), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p58_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv(V1,V3,V4) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V2|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h107 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h107), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p58_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V2|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h108 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h108), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p58_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p58_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V3,V0,V1,V4) => direct_call(p69) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p45 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p45_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p45_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p45_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p45_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p45_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p45_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p45_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_nil a2 with
  | Fail -> plFail alt | Slow -> p45_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p45_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p45_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_nil a2 with
  | Fail -> plFail alt | Slow -> p45_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p45_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p45_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p45_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p45_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p45_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p45_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p45_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V2,V1,V0,V3) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p32 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p32_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p32_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p32_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p32_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p32_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h34 = head_of_CONS c and t35 = tail_of_CONS c in
        match Jit.unify_sync v0 h34 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t35)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p32_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h36 = head_of_CONS c and t37 = tail_of_CONS c in
        match Jit.unify_sync v0 h36 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t37)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p32_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p32_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p32_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p32_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  p32_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: diffv_3(V5,V2,V3,V1,V0,V4) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p33_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p33_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p33_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p33_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atom a0 (`Atom "<" : plTerm) "<" with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h38 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h38), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p33_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p33_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h39 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h39), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p33_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p33_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V2|V3],V4) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
  p33_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p33_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p33_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p33_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V3,V4) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
  p33_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p33_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p33_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p33_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V3,V0,V1,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:includev_2/3

   %% clause 0:  includev_2([],V0,[V0]).
   %% clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p23_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p23_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p23_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p23_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  includev_2([],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and t30 = tail_of_CONS c in
        match Jit.unify_sync v0 h29 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t30)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p23_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h31 = head_of_CONS c and t32 = tail_of_CONS c in
        match Jit.unify_sync v0 h31 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t32)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p23_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p23_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p23_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p23_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: includev_3(V4,V2,V1,V0,V3) => direct_call(p57) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v4) (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:includev_3/5

   %% clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]).
   %% clause 1:  includev_3(=,V0,V1,V2,[V1|V2]).
   %% clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p57 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p57_c0_k a0 a1 a2 a3 a4 ctx cc alt | "=" -> p57_c1_k a0 a1 a2 a3 a4 ctx cc alt | ">" -> p57_c2_k a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atom a0 (`Atom "<" : plTerm) "<" with
  | Fail -> plFail alt | Slow -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h89 = head_of_CONS c and t90 = tail_of_CONS c in
        match Jit.unify_sync v0 h89 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t90 with
          | #is_CONS as c ->
              (let h91 = head_of_CONS c and t92 = tail_of_CONS c in
              match Jit.unify_sync v1 h91 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t92)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: < *)
and p57_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h93 = head_of_CONS c and t94 = tail_of_CONS c in
        match Jit.unify_sync v0 h93 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t94 with
          | #is_CONS as c ->
              (let h95 = head_of_CONS c and t96 = tail_of_CONS c in
              match Jit.unify_sync v1 h95 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t96)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 1:  includev_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h97 = head_of_CONS c and t98 = tail_of_CONS c in
        match Jit.unify_sync v1 h97 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 t98)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: = *)
and p57_c1_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h99 = head_of_CONS c and t100 = tail_of_CONS c in
        match Jit.unify_sync v1 h99 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 t100)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h101 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h101), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p57_c2_body v0 v1 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p57_c2_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h102 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h102), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p57_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p57_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p57_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: includev_2(V2,V0,V3) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v2) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:includev/3

   %% clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p46 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p46_c0 a0 a1 a2 ctx cc alt

(* clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p46_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p46_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p46_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p46_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: includev_2(V1,V0,V2) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:set_command/3

   %% clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2).
   %% clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2).
   %% clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2).
   %% clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add", 1) -> p14_c1 a0 a1 a2 ctx cc alt | ("add_set", 1) -> p14_c3 a0 a1 a2 ctx cc alt | ("sub", 1) -> p14_c0 a0 a1 a2 ctx cc alt | ("sub_set", 1) -> p14_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: sub(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("sub", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sub" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sub" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sub" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V0],V2) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) ((Jit.cons v0 Jit.nil)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: includev(V0,V1,V2) => direct_call(p46) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p46 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: sub_set(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("sub_set", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sub_set" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sub_set" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sub_set" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V0,V2) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add_set(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add_set", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add_set" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add_set" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add_set" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: unionv(V0,V1,V2) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:lub/3

   %% clause 0:  lub(unknown,V0,V0):-!.
   %% clause 1:  lub(V0,unknown,V0):-!.
   %% clause 2:  lub(any,V0,any):-!.
   %% clause 3:  lub(V0,any,any):-!.
   %% clause 4:  lub(uninit,uninit,uninit):-!.
   %% clause 5:  lub(ground,ground,ground):-!.
   %% clause 6:  lub(uninit,ground,any):-!.
   %% clause 7:  lub(ground,uninit,any):-!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "any" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)) alt) | "ground" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "uninit" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "unknown" -> p21_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt))
  | _ -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  lub(unknown,V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: unknown *)
  match Jit.match_atom a0 (`Atom "unknown" : plTerm) "unknown" with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c0_body v0 ctx cc alt
(* fast path, the first argument known from the index: unknown *)
and p21_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "unknown" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lub(V0,unknown,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: unknown *)
  match Jit.match_atom a1 (`Atom "unknown" : plTerm) "unknown" with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "unknown" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p21_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lub(any,V0,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: any *)
  match Jit.match_atom a0 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c2_body v0 ctx cc alt
(* fast path, the first argument known from the index: any *)
and p21_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p21_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "any" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c2_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lub(V0,any,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any *)
  match Jit.match_atom a1 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "any" : plTerm) (fun alt -> Jit.unify a2 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c3_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c3_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lub(uninit,uninit,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: uninit *)
  match Jit.match_atom a0 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: uninit *)
  match Jit.match_atom a1 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: uninit *)
  match Jit.match_atom a2 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c4_body ctx cc alt
(* fast path, the first argument known from the index: uninit *)
and p21_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p21_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: uninit *)
  match Jit.match_atom a1 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: uninit *)
  match Jit.match_atom a2 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c4_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a1 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a2 (`Atom "uninit" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c4_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c4_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lub(ground,ground,ground):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: ground *)
  match Jit.match_atom a0 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: ground *)
  match Jit.match_atom a1 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: ground *)
  match Jit.match_atom a2 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c5_body ctx cc alt
(* fast path, the first argument known from the index: ground *)
and p21_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p21_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: ground *)
  match Jit.match_atom a1 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: ground *)
  match Jit.match_atom a2 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c5_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a1 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a2 (`Atom "ground" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c5_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c5_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lub(uninit,ground,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: uninit *)
  match Jit.match_atom a0 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: ground *)
  match Jit.match_atom a1 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c6_body ctx cc alt
(* fast path, the first argument known from the index: uninit *)
and p21_c6_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p21_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: ground *)
  match Jit.match_atom a1 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c6_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a1 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a2 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c6_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c6_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  lub(ground,uninit,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: ground *)
  match Jit.match_atom a0 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: uninit *)
  match Jit.match_atom a1 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c7_body ctx cc alt
(* fast path, the first argument known from the index: ground *)
and p21_c7_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p21_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: uninit *)
  match Jit.match_atom a1 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: any *)
  match Jit.match_atom a2 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p21_c7_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a1 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a2 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c7_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c7_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))


(* ==========================================================================
   user:lub_call/5

   %% clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!.
   %% clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5 is V0+1,lub_call(V5,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p64 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (match !pending_wakeups with _ :: _ -> p64_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p64_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p64_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p64_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk120 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk120 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk120 alt else plFail alt) in general ()))

(* clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5 is V0+1,lub_call(V5,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p64_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p64_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p64_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p64_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk121 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V3,V7) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v7 = fn__arg_3_iio ~me:k__arg_3 (v0) (v3) ctx alt in
      if v7 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V4,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v4) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (* jit: lub(V6,V7,V8) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lub_call(V5,V1,V2,V3,V4) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V2,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V3,V7) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v7 = fn__arg_3_iio ~me:k__arg_3 (v0) (v3) ctx alt in
      if v7 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V4,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v4) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (* jit: lub(V6,V7,V8) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lub_call(V5,V1,V2,V3,V4) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v5) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk121 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk121 alt else plFail alt) in general ()))


(* ==========================================================================
   user:lub_call/3

   %% clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p62 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p62_c0 a0 a1 a2 ctx cc alt

(* clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p62_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p62_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p62_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p62_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: functor(V0,V4,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v4, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk119 = (fun alt ->
      (let kk118 = (fun alt ->
      (* jit: lub_call(1,V3,V0,V1,V2) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V2,V4,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v2) (v4) (v3) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk118 alt | _ -> flush_wakeups kk118 alt) else plFail alt))) in (* jit: functor(V1,V4,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v4) (v3) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk119 alt | _ -> flush_wakeups kk119 alt) else plFail alt))) alt)


(* ==========================================================================
   user:get/3

   %% clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p31 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p31_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p31_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: get(V0,V1,V2,V3,V4,V5) => direct_call(p53) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p53 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:get/6

   %% clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!.
   %% clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p53 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p53_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  (* arg 6: V1 *)
  match Jit.unify_sync v1 a5 with
  | Fail -> plFail alt | Slow -> p53_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p53_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v1 (fun alt -> flush_wakeups (fun alt -> p53_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk64 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V4=V0 => inline_unify *)
      (if pl_unify v4 v0 ctx alt then (match !pending_wakeups with [] -> kk64 alt | _ -> flush_wakeups kk64 alt) else plFail alt))

(* clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p53_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p53_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: compare(V6,V4,V0) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v6 = fn__compare_3_oii ~me:k__compare_3 (v4) (v0) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: get(V6,V4,V5,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v6) (v4) (v5) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:get/5

   %% clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1).
   %% clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> (match s with "<" -> p15_c0_k a0 a1 a2 a3 a4 ctx cc alt | ">" -> p15_c1_k a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atom a0 (`Atom "<" : plTerm) "<" with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c0_body v0 v1 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p15_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: get(V2,V0,V1) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c1_body v0 v1 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p15_c1_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: get(V3,V0,V1) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v3) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:set/4

   %% clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)).
   %% clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p59 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p59_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p59_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "leaf" -> p59_c0_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p59_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: leaf *)
  match Jit.match_atom a0 (`Atom "leaf" : plTerm) "leaf" with
  | Fail -> plFail alt | Slow -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: node(V0,V1,leaf,leaf) *)
  let st = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x109 = xs.(0) in let x110 = xs.(1) in let x111 = xs.(2) in let x112 = xs.(3) in
        match Jit.unify_sync v0 x109 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x110 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x111 (`Atom "leaf" : plTerm) "leaf" with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x112 (`Atom "leaf" : plTerm) "leaf")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v1; (`Atom "leaf" : plTerm); (`Atom "leaf" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "node" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: leaf *)
and p59_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: node(V0,V1,leaf,leaf) *)
  let st = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x113 = xs.(0) in let x114 = xs.(1) in let x115 = xs.(2) in let x116 = xs.(3) in
        match Jit.unify_sync v0 x113 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x114 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x115 (`Atom "leaf" : plTerm) "leaf" with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x116 (`Atom "leaf" : plTerm) "leaf")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v1; (`Atom "leaf" : plTerm); (`Atom "leaf" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "node" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p59_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "leaf" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "node" [| v0; v1; (`Atom "leaf" : plTerm); (`Atom "leaf" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p59_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  (* arg 4: node(V0,V6,V7,V8) *)
  let st, v6, v7, v8 = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x117 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in
        ((Jit.unify_sync v0 x117), v6, v7, v8))
    | `V _ as v ->
        let v6 = plFreshVar () and v7 = plFreshVar () and v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm), v6, v7, v8)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p59_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> Jit.unify a3 ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: compare(V9,V4,V0) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v9 = fn__compare_3_oii ~me:k__compare_3 (v4) (v0) ctx alt in
      if v9 == pl_null then plFail alt else (fun alt ->
      (* jit: set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v9) (v4) (v5) (v1) (v2) (v3) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:set_2/9

   %% clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5).
   %% clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4).
   %% clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p12_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | "=" -> p12_c1_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | ">" -> p12_c2_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atom a0 (`Atom "<" : plTerm) "<" with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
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
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p12_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: set(V3,V0,V1,V5) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v3) (v0) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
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
  (* arg 7: V1 *)
  match Jit.unify_sync v1 a6 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: = *)
and p12_c1_k a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 7: V1 *)
  match Jit.unify_sync v1 a6 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v1 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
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
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p12_c2_k a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v5 (fun alt -> flush_wakeups (fun alt -> p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: set(V4,V0,V1,V5) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v4) (v0) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:table_command/3

   %% clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0).
   %% clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p63 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p63_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p63_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("get", 2) -> p63_c0 a0 a1 a2 ctx cc alt | ("set", 2) -> p63_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: get(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("get", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p63_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V2 *)
  match Jit.unify_sync v2 a2 with
  | Fail -> plFail alt | Slow -> p63_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p63_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "get" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p63_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (* jit: get(V2,V1,V0) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: set(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("set", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "set" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p63_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p63_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "set" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p63_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: set(V2,V1,V0,V3) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:update_table/6

   %% clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6 is V5+1,true.
   %% clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p28_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6 is V5+1,true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
  p28_c0_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: table_command(get(V1/V0,V9),V3,V8) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v9 |]) :> plTerm)) (v3) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lub_call(V9,V2,V7) => direct_call(p62) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v9) (v2) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9\==V7 => inline_test *)
      (if (plTermCompare (v9) (v7) <> 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: table_command(set(V1/V0,V7),V8,V4) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V5+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: table_command(set(V1/V0,V7),V8,V4) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V5+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)), cp)))) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V3 *)
  match Jit.unify_sync v3 a3 with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt


(* ==========================================================================
   user:filter_dups/3

   %% clause 0:  filter_dups([],V0,V1):-!,V0=V1.
   %% clause 1:  filter_dups([V6-V5,V4-V3,V2-V1|V0],V7,V8):-((V6==V4,V4==V2),V7=V12),(!,V12=V11),filter_dups([V4-V10,V2-V9|V0],V11,V8).
   %% clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6).
   %% clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p55 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p55_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p55_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p55_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_k a0 ah at a1 a2 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p55_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_k a0 ah at a1 a2 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p55_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_k a0 ah at a1 a2 ctx cc alt) alt)) alt))
  | _ -> plFail alt

(* clause 0:  filter_dups([],V0,V1):-!,V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p55_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p55_c0_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: [] *)
and p55_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p55_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p55_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p55_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V0=V1 => inline_unify *)
      (if pl_unify v0 v1 ctx alt then cc alt else plFail alt)), cp)))

(* clause 1:  filter_dups([V6-V5,V4-V3,V2-V1|V0],V7,V8):-((V6==V4,V4==V2),V7=V12),(!,V12=V11),filter_dups([V4-V10,V2-V9|V0],V11,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V6-V5,V4-V3,V2-V1|V0] *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h71 = head_of_CONS c and t72 = tail_of_CONS c in
        let st, v6, v5 = match pl_deref h71 with
          | `Pair (v6, v5) ->
              (Ok, v6, v5)
          | `V _ as v ->
              let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v6; v5 |]) :> plTerm); (Ok, v6, v5)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v4, v3, v2, v1, v0 = match pl_deref t72 with
          | #is_CONS as c ->
              (let h73 = head_of_CONS c and t74 = tail_of_CONS c in
              let st, v4, v3 = match pl_deref h73 with
                | `Pair (v4, v3) ->
                    (Ok, v4, v3)
                | `V _ as v ->
                    let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v2, v1, v0 = match pl_deref t74 with
                | #is_CONS as c ->
                    (let h75 = head_of_CONS c and v0 = tail_of_CONS c in
                    let st, v2, v1 = match pl_deref h75 with
                      | `Pair (v2, v1) ->
                          (Ok, v2, v1)
                      | `V _ as v ->
                          let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                      | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
                    (st, v2, v1, v0))
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
              (st, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V7 *)
  let v7 = a1 in
  (* arg 3: V8 *)
  let v8 = a2 in
  p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt
(* fast path, the first argument known from the index: [V6-V5,V4-V3,V2-V1|V0] *)
and p55_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p55_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V6-V5 *)
  let st, v6, v5 = match pl_deref ah with
    | `Pair (v6, v5) ->
        (Ok, v6, v5)
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v6; v5 |]) :> plTerm); (Ok, v6, v5)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 1, tail: [V4-V3,V2-V1|V0] *)
  let st, v4, v3, v2, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h76 = head_of_CONS c and t77 = tail_of_CONS c in
        let st, v4, v3 = match pl_deref h76 with
          | `Pair (v4, v3) ->
              (Ok, v4, v3)
          | `V _ as v ->
              let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2, v1, v0 = match pl_deref t77 with
          | #is_CONS as c ->
              (let h78 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h78 with
                | `Pair (v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V7 *)
  let v7 = a1 in
  (* arg 3: V8 *)
  let v8 = a2 in
  p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))) (fun alt -> Jit.unify a1 v7 (fun alt -> Jit.unify a2 v8 (fun alt -> flush_wakeups (fun alt -> p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (* jit: V6==V4 => inline_test *)
      (if (plTermCompare (v6) (v4) = 0) then (fun alt ->
      (* jit: V4==V2 => inline_test *)
      (if (plTermCompare (v4) (v2) = 0) then (fun alt ->
      (let kk70 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk69 = (fun alt ->
      (* jit: filter_dups([V4-V10,V2-V9|V0],V11,V8) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk69 = (fun alt ->
      (* jit: filter_dups([V4-V10,V2-V9|V0],V11,V8) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt))), cp)))) in (* jit: V7=V12 => inline_unify *)
      (if pl_unify v7 v12 ctx alt then (match !pending_wakeups with [] -> kk70 alt | _ -> flush_wakeups kk70 alt) else plFail alt))) alt else plFail alt)) alt else plFail alt)

(* clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V4-V3,V2-V1|V0] *)
  let st, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h82 = head_of_CONS c and t83 = tail_of_CONS c in
        let st, v4, v3 = match pl_deref h82 with
          | `Pair (v4, v3) ->
              (Ok, v4, v3)
          | `V _ as v ->
              let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2, v1, v0 = match pl_deref t83 with
          | #is_CONS as c ->
              (let h84 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h84 with
                | `Pair (v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt
(* fast path, the first argument known from the index: [V4-V3,V2-V1|V0] *)
and p55_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p55_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V4-V3 *)
  let st, v4, v3 = match pl_deref ah with
    | `Pair (v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 1, tail: [V2-V1|V0] *)
  let st, v2, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h85 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h85 with
          | `Pair (v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)) (fun alt -> Jit.unify a1 v5 (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c2_body v4 v3 v2 v1 v0 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: V4==V2 => inline_test *)
      (if (plTermCompare (v4) (v2) = 0) then (fun alt ->
      (let kk81 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk80 = (fun alt ->
      (let kk79 = (fun alt ->
      (* jit: filter_dups(V0,V7,V6) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v7) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=[V4|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v4 v7) ctx alt then (match !pending_wakeups with [] -> kk79 alt | _ -> flush_wakeups kk79 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk80 alt | _ -> flush_wakeups kk80 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk80 = (fun alt ->
      (let kk79 = (fun alt ->
      (* jit: filter_dups(V0,V7,V6) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v7) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=[V4|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v4 v7) ctx alt then (match !pending_wakeups with [] -> kk79 alt | _ -> flush_wakeups kk79 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk80 alt | _ -> flush_wakeups kk80 alt) else plFail alt))), cp)))) in (* jit: V5=V9 => inline_unify *)
      (if pl_unify v5 v9 ctx alt then (match !pending_wakeups with [] -> kk81 alt | _ -> flush_wakeups kk81 alt) else plFail alt))) alt else plFail alt)

(* clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p55_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [V2-V1|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h87 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h87 with
          | `Pair (v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: V4 *)
  let v4 = a2 in
  p55_c3_body v2 v1 v0 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V2-V1|V0] *)
and p55_c3_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p55_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V2-V1 *)
  let st, v2, v1 = match pl_deref ah with
    | `Pair (v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p55_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: V4 *)
  let v4 = a2 in
  p55_c3_body v2 v1 v0 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p55_c3_body v2 v1 v0 v3 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c3_body v2 v1 v0 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk86 = (fun alt ->
      (* jit: filter_dups(V0,V5,V4) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk86 alt | _ -> flush_wakeups kk86 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk86 = (fun alt ->
      (* jit: filter_dups(V0,V5,V4) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk86 alt | _ -> flush_wakeups kk86 alt) else plFail alt))), cp)))


(* ==========================================================================
   user:filter_dups/2

   %% clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 a1 ctx cc alt

(* clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p8_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: filter_dups(V1,V0,[]) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:goal_dupset_varbag/3

   %% clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p41 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p41_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p41_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p41_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p41_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p41_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: varbag(V0,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_key(V2,V4) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk48 = (fun alt ->
      (* jit: filter_dups(V3,V1) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: keysort(V4,V3) => positional(plSx__keysort_2) *)
      (if plSx__keysort_2 (v4) (v3) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk48 alt | _ -> flush_wakeups kk48 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:goal_dupset/2

   %% clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 ctx cc alt

(* clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: goal_dupset_varbag(V1,V0,V2) => direct_call(p41) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:unify_p/1

   %% clause 0:  unify_p(V1=V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p35 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p35_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p35_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unify_p(V1=V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p66 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p66_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p66_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2 *)
  let v2 = a0 in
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
  | Fail -> plFail alt | Slow -> p66_c0_slow a0 a1 ctx cc alt | Ok ->
  p66_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p66_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p66_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: inv_2(V3,V2,V0) => direct_call(p43) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p43 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p43_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p43_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p43_c0_k a0 a1 a2 ctx cc alt | ">" -> p43_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p43_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* fast path, the first argument known from the index: = *)
and p43_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p43_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p43_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p43_c1_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p43_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p43_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p43_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p43_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p43_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V1) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:membership_flag/3

   %% clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!.
   %% clause 1:  membership_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: yes *)
  match Jit.match_atom a2 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "yes" : plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V1) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  membership_flag(V0,V1,no). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: no *)
  match Jit.match_atom a2 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "no" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p44 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p44_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p44_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p44_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p44_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p44_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p44_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p44_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* fast path, the first argument known from the index: [] *)
and p44_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p44_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p44_c1_slow a0 a1 ctx cc alt | Ok ->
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
  | Fail -> plFail alt | Slow -> p44_c1_slow a0 a1 ctx cc alt | Ok ->
  p44_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p44_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p44_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V3 *)
  let v3 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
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
  | Fail -> plFail alt | Slow -> p44_c1_slow a0 a1 ctx cc alt | Ok ->
  p44_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p44_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p44_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V3,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v3) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: subsetv_2(V4,V3,V2,V0) => direct_call(p65) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v4) (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p65 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p65_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p65_c0_k a0 a1 a2 a3 ctx cc alt | ">" -> p65_c1_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p65_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c0_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p65_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p65_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p65_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv(V1,V2) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p65_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c1_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p65_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p65_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p65_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv([V0|V1],V2) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 ((Jit.cons v0 v1)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:ground_flag/3

   %% clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!.
   %% clause 1:  ground_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p67 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p67_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p67_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: yes *)
  match Jit.match_atom a2 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p67_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p67_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "yes" : plTerm) (fun alt -> flush_wakeups (fun alt -> p67_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p67_c0_body v0 v1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: varset(V0,V2) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subsetv(V2,V1) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  ground_flag(V0,V1,no). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: no *)
  match Jit.match_atom a2 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p67_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "no" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:create_argument/6

   %% clause 0:  create_argument(yes,V0,V1,V2,V3,ground):-!.
   %% clause 1:  create_argument(no,yes,no,yes,V0,uninit):-!.
   %% clause 2:  create_argument(no,yes,no,V0,no,uninit):-!.
   %% clause 3:  create_argument(no,yes,V0,no,yes,any):-!.
   %% clause 4:  create_argument(no,yes,yes,V0,V1,any):-!.
   %% clause 5:  create_argument(no,no,V0,V1,V2,any):-!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "no" -> p9_c1_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5_k a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt) | "yes" -> p9_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  create_argument(yes,V0,V1,V2,V3,ground):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: yes *)
  match Jit.match_atom a0 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: ground *)
  match Jit.match_atom a5 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c0_body v0 v1 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: yes *)
and p9_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: ground *)
  match Jit.match_atom a5 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (`Atom "ground" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  create_argument(no,yes,no,yes,V0,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atom a0 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: no *)
  match Jit.match_atom a2 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: yes *)
  match Jit.match_atom a3 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V0 *)
  let v0 = a4 in
  (* arg 6: uninit *)
  match Jit.match_atom a5 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c1_body v0 ctx cc alt
(* fast path, the first argument known from the index: no *)
and p9_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: no *)
  match Jit.match_atom a2 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: yes *)
  match Jit.match_atom a3 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V0 *)
  let v0 = a4 in
  (* arg 6: uninit *)
  match Jit.match_atom a5 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a2 (`Atom "no" : plTerm) (fun alt -> Jit.unify a3 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a4 v0 (fun alt -> Jit.unify a5 (`Atom "uninit" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  create_argument(no,yes,no,V0,no,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atom a0 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: no *)
  match Jit.match_atom a2 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: no *)
  match Jit.match_atom a4 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 6: uninit *)
  match Jit.match_atom a5 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c2_body v0 ctx cc alt
(* fast path, the first argument known from the index: no *)
and p9_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: no *)
  match Jit.match_atom a2 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: no *)
  match Jit.match_atom a4 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 6: uninit *)
  match Jit.match_atom a5 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a2 (`Atom "no" : plTerm) (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 (`Atom "no" : plTerm) (fun alt -> Jit.unify a5 (`Atom "uninit" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c2_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  create_argument(no,yes,V0,no,yes,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atom a0 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: no *)
  match Jit.match_atom a3 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: yes *)
  match Jit.match_atom a4 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 6: any *)
  match Jit.match_atom a5 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c3_body v0 ctx cc alt
(* fast path, the first argument known from the index: no *)
and p9_c3_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: no *)
  match Jit.match_atom a3 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: yes *)
  match Jit.match_atom a4 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 6: any *)
  match Jit.match_atom a5 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 (`Atom "no" : plTerm) (fun alt -> Jit.unify a4 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a5 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c3_body v0 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c3_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  create_argument(no,yes,yes,V0,V1,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c4 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atom a0 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: yes *)
  match Jit.match_atom a2 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: any *)
  match Jit.match_atom a5 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c4_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: no *)
and p9_c4_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: yes *)
  match Jit.match_atom a1 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: yes *)
  match Jit.match_atom a2 (`Atom "yes" : plTerm) "yes" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: any *)
  match Jit.match_atom a5 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c4_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a2 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c4_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c4_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  create_argument(no,no,V0,V1,V2,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: no *)
  match Jit.match_atom a0 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: no *)
  match Jit.match_atom a1 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: any *)
  match Jit.match_atom a5 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c5_body v0 v1 v2 ctx cc alt
(* fast path, the first argument known from the index: no *)
and p9_c5_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: no *)
  match Jit.match_atom a1 (`Atom "no" : plTerm) "no" with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: any *)
  match Jit.match_atom a5 (`Atom "any" : plTerm) "any" with
  | Fail -> plFail alt | Slow -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p9_c5_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c5_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 (`Atom "no" : plTerm) (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c5_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c5_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))


(* ==========================================================================
   user:create_new_call/9

   %% clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!.
   %% clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9 is V0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p37 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (match !pending_wakeups with _ :: _ -> p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))

(* clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk40 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk40 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk40 alt else plFail alt) in general ()))

(* clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9 is V0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (let kk41 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V7,V16) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v16 = fn__arg_3_iio ~me:k__arg_3 (v0) (v7) ctx alt in
      if v16 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V8,V15) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v15 = fn__arg_3_iio ~me:k__arg_3 (v0) (v8) ctx alt in
      if v15 == pl_null then plFail alt else (fun alt ->
      (* jit: ground_flag(V16,V2,V10) => direct_call(p67) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v16) (v2) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V3,V11) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v3) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V4,V12) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V5,V13) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v5) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V6,V14) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v6) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: create_argument(V10,V11,V12,V13,V14,V15) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V7,V16) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v16 = fn__arg_3_iio ~me:k__arg_3 (v0) (v7) ctx alt in
      if v16 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V8,V15) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v15 = fn__arg_3_iio ~me:k__arg_3 (v0) (v8) ctx alt in
      if v15 == pl_null then plFail alt else (fun alt ->
      (* jit: ground_flag(V16,V2,V10) => direct_call(p67) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v16) (v2) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V3,V11) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v3) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V4,V12) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V5,V13) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v5) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V6,V14) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v6) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: create_argument(V10,V11,V12,V13,V14,V15) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk41 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk41 alt else plFail alt) in general ()))


(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p40 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p40_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p40_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p40_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p40_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p40_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p40_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_nil a2 with
  | Fail -> plFail alt | Slow -> p40_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p40_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_nil a2 with
  | Fail -> plFail alt | Slow -> p40_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p40_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p40_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p40_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p40_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p40_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p40_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V2,V1,V0,V3) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p16_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p16_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p16_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p16_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_nil a3 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p16_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_nil a3 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify_nil a3 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p16_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p16_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  p16_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: intersectv_3(V5,V2,V3,V1,V0,V4) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p5_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p5_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p5_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atom a0 (`Atom "<" : plTerm) "<" with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
  p5_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: < *)
and p5_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p5_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V1,V2,V3,V4) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atom a0 (`Atom "=" : plTerm) "=" with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h8), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p5_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: = *)
and p5_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h9 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h9), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p5_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv(V1,V3,V4) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atom a0 (`Atom ">" : plTerm) ">" with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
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
  p5_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: > *)
and p5_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p5_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V3,V0,V1,V4) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:filter_vars/4

   %% clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3.
   %% clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p39 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p39_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p39_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p39_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk43 = (fun alt ->
      (let kk42 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V2=V4 => inline_unify *)
      (if pl_unify v2 v4 ctx alt then (match !pending_wakeups with [] -> kk42 alt | _ -> flush_wakeups kk42 alt) else plFail alt))) in (* jit: V0=<0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk43 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk43 alt else plFail alt) in general ()))

(* clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p39_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (let kk47 = (fun alt ->
      (let kk46 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk45 = (fun alt ->
      (* jit: arg(V0,V1,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v4 = fn__arg_3_iio ~me:k__arg_3 (v0) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk44 = (fun alt ->
      (* jit: filter_vars_arg(V0,V1,V4,V5,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) (v1) (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt))) alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk45 alt | _ -> flush_wakeups kk45 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk45 = (fun alt ->
      (* jit: arg(V0,V1,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v4 = fn__arg_3_iio ~me:k__arg_3 (v0) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk44 = (fun alt ->
      (* jit: filter_vars_arg(V0,V1,V4,V5,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) (v1) (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt))) alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk45 alt | _ -> flush_wakeups kk45 alt) else plFail alt))), cp)))) in (* jit: V2=V7 => inline_unify *)
      (if pl_unify v2 v7 ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt))) in (* jit: V0>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk47 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk47 alt else plFail alt) in general ()))

(* ==========================================================================
   user:filter_vars_arg/5

   %% clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   %% clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p68 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p68_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p68_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p68_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p68_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: var(V2) => inline_test *)
      (if pl_is_var (v2) then (fun alt ->
      (let kk126 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk125 = (fun alt ->
      (let kk124 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o123 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk122 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk122 alt | _ -> flush_wakeups kk122 alt) else plFail alt))) alt)) in (* jit: V8=[V2|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v2 v7) ctx alt then (match !pending_wakeups with [] -> kk124 alt | _ -> flush_wakeups kk124 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk125 alt | _ -> flush_wakeups kk125 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk125 = (fun alt ->
      (let kk124 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o123 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk122 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk122 alt | _ -> flush_wakeups kk122 alt) else plFail alt))) alt)) in (* jit: V8=[V2|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v2 v7) ctx alt then (match !pending_wakeups with [] -> kk124 alt | _ -> flush_wakeups kk124 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk125 alt | _ -> flush_wakeups kk125 alt) else plFail alt))), cp)))) in (* jit: V3=V9 => inline_unify *)
      (if pl_unify v3 v9 ctx alt then (match !pending_wakeups with [] -> kk126 alt | _ -> flush_wakeups kk126 alt) else plFail alt))) alt else plFail alt)

(* clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p68_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p68_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (* jit: nonvar(V2) => inline_test *)
      (if pl_is_nonvar (v2) then (fun alt ->
      (let kk129 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk128 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o123 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk127 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk127 alt | _ -> flush_wakeups kk127 alt) else plFail alt))) alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk128 alt | _ -> flush_wakeups kk128 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk128 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o123 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk127 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk127 alt | _ -> flush_wakeups kk127 alt) else plFail alt))) alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk128 alt | _ -> flush_wakeups kk128 alt) else plFail alt))), cp)))) in (* jit: V3=V8 => inline_unify *)
      (if pl_unify v3 v8 ctx alt then (match !pending_wakeups with [] -> kk129 alt | _ -> flush_wakeups kk129 alt) else plFail alt))) alt else plFail alt)


(* ==========================================================================
   user:filter_vars/3

   %% clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p10_c0 a0 a1 a2 ctx cc alt

(* clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p10_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: filter_vars(V0,V1,V2,[]) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v0) (v1) (v2) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:var_args/2

   %% clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p42 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p42_c0 a0 a1 ctx cc alt

(* clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p42_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p42_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: functor(V1,V4,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v4, v3) = fn__functor_3_ioo ~me:k__functor_3 (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: filter_vars(V3,V1,V2) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V2,V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:call_p/1

   %% clause 0:  call_p(V0):- \+unify_p(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p49 a0 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p49_c0 a0 ctx cc alt

(* clause 0:  call_p(V0):- \+unify_p(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p49_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p49_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p49_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p49_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p49_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p49_c0_body v0 (ctx:pl_context) cc alt =
  (let alt57 = alt in let alt = plPushAlt cc alt57 in let cut56 = alt in (* jit: unify_p(V0) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt57; plFail alt57) alt) alt else plFail alt))


(* ==========================================================================
   user:split_unify/3

   %% clause 0:  split_unify(V1=V0,V1,V0).
   %% clause 1:  split_unify(V1=V0,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p60 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  split_unify(V1=V0,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p60_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  split_unify(V1=V0,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p60_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:update_goal/12

   %% clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true.
   %% clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true.
   %% clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true.
   %% clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true.
   %% clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p27_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  (* arg 12: V8 *)
  match Jit.unify_sync v8 a11 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> Jit.unify a11 v8 (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v11 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: split_unify(V0,V9,V11) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v9) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var(V9) => inline_test *)
      (if pl_is_var (v9) then (fun alt ->
      (* jit: nonvar(V11) => inline_test *)
      (if pl_is_nonvar (v11) then (fun alt ->
      (* jit: varset(V11,V10) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v11) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subsetv(V10,V4) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v10) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: set_command(add(V9),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V9),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: set_command(add(V9),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V9),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  (* arg 12: V7 *)
  match Jit.unify_sync v7 a11 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> Jit.unify a11 v7 (fun alt -> flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in 
  (* jit: split_unify(V0,V10,V14) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v10) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var(V10) => inline_test *)
      (if pl_is_var (v10) then (fun alt ->
      (* jit: nonvar(V14) => inline_test *)
      (if pl_is_nonvar (v14) then (fun alt ->
      (* jit: inv(V10,V5) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v10) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: diffv(V1,V7,V13) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: diffv(V13,V4,V12) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v13) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(add_set(V12),V5,V11) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V10),V11,V9) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersectv(V1,V7,V8) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V8),V9,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: diffv(V1,V7,V13) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v7) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: diffv(V13,V4,V12) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v13) (v4) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(add_set(V12),V5,V11) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V10),V11,V9) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersectv(V1,V7,V8) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V8),V9,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  (* arg 12: V8 *)
  match Jit.unify_sync v8 a11 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> Jit.unify a11 v8 (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: split_unify(V0,V9,V10) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v9) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var(V9) => inline_test *)
      (if pl_is_var (v9) then (fun alt ->
      (* jit: inv(V9,V4) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v9) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: set_command(add_set(V1),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: set_command(add_set(V1),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  (* arg 12: V7 *)
  match Jit.unify_sync v7 a11 with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> Jit.unify a11 v7 (fun alt -> flush_wakeups (fun alt -> p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: unify_p(V0) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: set_command(sub_set(V1),V5,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: set_command(sub_set(V1),V5,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | [] ->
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
  (* arg 8: V6 *)
  match Jit.unify_sync v6 a7 with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  (* arg 11: V9 *)
  let v9 = a10 in
  (* arg 12: V9 *)
  match Jit.unify_sync v9 a11 with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt | Ok ->
  p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> Jit.unify a10 v9 (fun alt -> Jit.unify a11 v9 (fun alt -> flush_wakeups (fun alt -> p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v13 = plFreshVar () in let v14 = plFreshVar () in 
  (* jit: call_p(V0) => direct_call(p49) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: goal_dupset(V0,V14) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var_args(V0,V13) => direct_call(p42) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: functor(V0,V11,V10) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v11, v10) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (* jit: functor(V12,V11,V10) => functional(fn__functor_3_oii) -- outputs: arg 1 let-bound *)
      (let v12 = fn__functor_3_oii ~me:k__functor_3 (v11) (v10) ctx alt in
      (fun alt ->
      (* jit: create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 ((`Int (Z.of_int (1)) : plTerm)) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: update_table(V11/V10,V12,V2,V3,V4,V5) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V7,V8) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: goal_dupset(V0,V14) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var_args(V0,V13) => direct_call(p42) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: functor(V0,V11,V10) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v11, v10) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (* jit: functor(V12,V11,V10) => functional(fn__functor_3_oii) -- outputs: arg 1 let-bound *)
      (let v12 = fn__functor_3_oii ~me:k__functor_3 (v11) (v10) ctx alt in
      (fun alt ->
      (* jit: create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 ((`Int (Z.of_int (1)) : plTerm)) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: update_table(V11/V10,V12,V2,V3,V4,V5) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V7,V8) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_conj/11

   %% clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4).
   %% clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p47 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p47_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: true *)
  match Jit.match_atom a0 (`Atom "true" : plTerm) "true" with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  let v3 = a7 in
  (* arg 9: V3 *)
  match Jit.unify_sync v3 a8 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V4 *)
  let v4 = a9 in
  (* arg 11: V4 *)
  match Jit.unify_sync v4 a10 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: true *)
and p47_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 8: V3 *)
  let v3 = a7 in
  (* arg 9: V3 *)
  match Jit.unify_sync v3 a8 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V4 *)
  let v4 = a9 in
  (* arg 11: V4 *)
  match Jit.unify_sync v4 a10 with
  | Fail -> plFail alt | Slow -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (`Atom "true" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v3 (fun alt -> Jit.unify a9 v4 (fun alt -> Jit.unify a10 v4 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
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
  p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 v11 (fun alt -> flush_wakeups (fun alt -> p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  let v16 = plFreshVar () in let v18 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in 
  (* jit: varset(V1,V17) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v1) (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v1) (v17) (v2) (v12) (v4) (v13) (v6) (v14) (v8) (v15) (v10) (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: unionv(V17,V18,V16) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v17) (v18) (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11) => direct_call(p47) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v0) (v12) (v3) (v13) (v5) (v14) (v7) (v15) (v9) (v16) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_conj/6

   %% clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p26_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p26_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v10 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v6 = plFreshVar () in let v13 = plFreshVar () in let v11 = plFreshVar () in 
  (* jit: varset(V0,V11) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: functor(V0,V15,V14) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v15, v14) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v15 == pl_null then plFail alt else (fun alt ->
      (* jit: table_command(get(V15/V14,V13),V2,V6) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v15; v14 |]) :> plTerm); v13 |]) :> plTerm)) (v2) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: get_entry_modes(uninit,V0,V13,V9) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 ((`Atom "uninit" : plTerm)) (v0) (v13) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: get_entry_modes(ground,V0,V13,V7) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 ((`Atom "ground" : plTerm)) (v0) (v13) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12) => direct_call(p47) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v1) (v6) (v3) (v4) (v5) (v7) (v8) (v9) (v10) (v11) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_disj/6

   %% clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2).
   %% clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p17_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: fail *)
  match Jit.match_atom a1 (`Atom "fail" : plTerm) "fail" with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "fail" : plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v2 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V2;V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 (";", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  p17_c1_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p17_c1_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v0 v2 v1 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: traverse_conj(V0,V2,V3,V7,V5,V8) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v0) (v2) (v3) (v7) (v5) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_disj(V0,V1,V7,V4,V8,V6) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) (v1) (v7) (v4) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_strees/5

   %% clause 0:  traverse_strees([],V0,V0,V1,V1).
   %% clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p24_c0_k a0 a1 a2 a3 a4 ctx cc alt
  | `Cons (ah, at) -> p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  traverse_strees([],V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p24_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  p24_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p24_c1_k a0 ah at a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p24_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v14 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in 
  (let kk33 = (fun alt ->
      (* jit: traverse_disj(V11,V12,V2,V9,V4,V10) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v11) (v12) (v2) (v9) (v4) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_strees(V8,V9,V6,V10,V7) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v8) (v9) (v6) (v10) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_strees(V0,V6,V3,V7,V5) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v6) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V1=stree(V13,(V11:-V12),V14,V8,V15) => inline_unify *)
      (if pl_unify v1 ((pl_callable "stree" [| v13; ((pl_callable ":-" [| v11; v12 |]) :> plTerm); v14; v8; v15 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk33 alt | _ -> flush_wakeups kk33 alt) else plFail alt))


(* ==========================================================================
   user:analyze_closure/3

   %% clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 a2 ctx cc alt

(* clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p2_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (* jit: traverse_strees(V0,V1,V3,0,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v3) ((`Int (Z.of_int (0)) : plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: analyze_closure(V0,V3,V2,V4) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) (v3) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:analyze_closure/4

   %% clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!.
   %% clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p19_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  p19_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk19 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V2=<0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk19 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk19 alt else plFail alt) in general ()))

(* clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p19_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk20 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: analyze_closure(V0,V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: analyze_closure(V0,V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (* jit: V3>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk20 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk20 alt else plFail alt) in general ()))


(* ==========================================================================
   user:bottom/1

   %% clause 0:  bottom(unknown).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p25_c0 a0 ctx cc alt
  | `Atom s -> (match s with "unknown" -> p25_c0_k a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom(unknown). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: unknown *)
  match Jit.match_atom a0 (`Atom "unknown" : plTerm) "unknown" with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: unknown *)
and p25_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p25_c0_slow a0 ctx cc alt | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "unknown" : plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:bottom_call/3

   %% clause 0:  bottom_call(V0,V1,V2):-V0>V1,!.
   %% clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3 is V0+1,bottom_call(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p54 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (match !pending_wakeups with _ :: _ -> p54_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1 a0 a1 a2 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p54_c1 a0 a1 a2 ctx cc alt
    | None -> p54_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  bottom_call(V0,V1,V2):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p54_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p54_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk65 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk65 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk65 alt else plFail alt) in general ()))

(* clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3 is V0+1,bottom_call(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p54_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p54_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p54_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk68 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: bottom(V4) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: arg(V0,V2,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo66 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if fo66 == pl_null then plFail alt else (let kk67 = (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: bottom_call(V3,V1,V2) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v4 fo66 ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: bottom(V4) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: arg(V0,V2,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo66 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if fo66 == pl_null then plFail alt else (let kk67 = (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: bottom_call(V3,V1,V2) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v4 fo66 ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt)))) alt) alt else plFail alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk68 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk68 alt else plFail alt) in general ()))


(* ==========================================================================
   user:bottom_call/2

   %% clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p7_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2/V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("/", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk11 = (fun alt ->
      (* jit: bottom_call(1,V1,V0) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 ((`Int (Z.of_int (1)) : plTerm)) (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V0,V2,V1) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v0) (v2) (v1) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk11 alt | _ -> flush_wakeups kk11 alt) else plFail alt))


(* ==========================================================================
   user:init_goal/3

   %% clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true.
   %% clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p61 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p61_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p61_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p61_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: call_p(V0) => direct_call(p49) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: functor(V0,V5,V4) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v4) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: bottom_call(V5/V4,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: table_command(get(V5/V4,V3),V1,V2) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: functor(V0,V5,V4) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v4) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: bottom_call(V5/V4,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: table_command(get(V5/V4,V3),V1,V2) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)), cp)))) alt) alt else plFail alt)

(* clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p61_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p61_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p61_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: unify_p(V0) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:init_conj/3

   %% clause 0:  init_conj(true,V0,V0).
   %% clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p4_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p4_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_conj(true,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: true *)
  match Jit.match_atom a0 (`Atom "true" : plTerm) "true" with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: true *)
and p4_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "true" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p4_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: init_goal(V1,V2,V4) => direct_call(p61) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_conj(V0,V4,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:goal_dupset_varset/3

   %% clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p6_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: goal_dupset_varbag(V0,V1,V3) => direct_call(p41) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V3,V2) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:seal/1

   %% clause 0:  seal(leaf).
   %% clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p38_c0 a0 ctx cc (plPushAlt (fun alt -> p38_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "leaf" -> p38_c0_k a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p38_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  seal(leaf). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: leaf *)
  match Jit.match_atom a0 (`Atom "leaf" : plTerm) "leaf" with
  | Fail -> plFail alt | Slow -> p38_c0_slow a0 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: leaf *)
and p38_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p38_c0_slow a0 ctx cc alt | [] ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "leaf" : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c1_slow a0 ctx cc alt | [] ->
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p38_c1_slow a0 ctx cc alt | Ok ->
  p38_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p38_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: seal(V2) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: seal(V3) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init_disj/3

   %% clause 0:  init_disj(fail,V0,V0).
   %% clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "fail" -> p13_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p13_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_disj(fail,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: fail *)
  match Jit.match_atom a0 (`Atom "fail" : plTerm) "fail" with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: fail *)
and p13_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "fail" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p13_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: init_conj(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_disj(V0,V4,V3) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init_strees/3

   %% clause 0:  init_strees([],V0,V0).
   %% clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p56 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p56_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p56_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p56_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p56_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p56_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p56_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  init_strees([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_nil a0 with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p56_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p56_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p56_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p56_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p56_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p56_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p56_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p56_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p56_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p56_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v5 = plFreshVar () in let v12 = plFreshVar () in let v7 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  (let kk88 = (fun alt ->
      (* jit: bottom_call(V10,V9) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v10) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: table_command(get(V10,V9),V2,V8) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| v10; v9 |]) :> plTerm)) (v2) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_disj(V7,V8,V6) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v7) (v8) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_strees(V5,V6,V4) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_strees(V0,V4,V3) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V1=stree(V10,(V11:-V7),V12,V5,V13) => inline_unify *)
      (if pl_unify v1 ((pl_callable "stree" [| v10; ((pl_callable ":-" [| v11; v7 |]) :> plTerm); v12; v5; v13 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt))


(* ==========================================================================
   user:analyze_strees/2

   %% clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p36_c0 a0 a1 ctx cc alt

(* clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p36_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p36_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in 
  (* jit: init_strees(V1,V3,V2) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v1) (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: seal(V2) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: analyze_closure(V1,V2,V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[ ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[ ... *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v47 = plFreshVar () in let v46 = plFreshVar () in let v45 = plFreshVar () in let v44 = plFreshVar () in let v43 = plFreshVar () in let v42 = plFreshVar () in let v37 = plFreshVar () in let v40 = plFreshVar () in let v38 = plFreshVar () in let v41 = plFreshVar () in let v39 = plFreshVar () in let v36 = plFreshVar () in let v35 = plFreshVar () in let v34 = plFreshVar () in let v33 = plFreshVar () in let v32 = plFreshVar () in let v31 = plFreshVar () in let v30 = plFreshVar () in let v29 = plFreshVar () in let v25 = plFreshVar () in let v28 = plFreshVar () in let v27 = plFreshVar () in let v22 = plFreshVar () in let v23 = plFreshVar () in let v26 = plFreshVar () in let v24 = plFreshVar () in let v21 = plFreshVar () in let v20 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v17 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v5 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v48 = plFreshVar () in 
  (* jit: analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]), ... => direct_call(p36) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 ((Jit.cons ((pl_callable "stree" [| k16; ((pl_callable ":-" [| (`Atom "main" : plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "qsort" [| k17; v48; Jit.nil |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm); k18; Jit.nil; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k15; ((pl_callable ":-" [| ((pl_callable "qsort" [| v4; v2; v3 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; (Jit.cons v7 v9) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v9; v7; v5; v8 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v8; v6; v3 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v5; v2; (Jit.cons v7 v6) |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v3; v2 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "qsort" [| v10; v11; v12 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); Jit.nil; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k12; ((pl_callable ":-" [| ((pl_callable "part" [| v13; v14; v15; v16 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "$cut_load" [| v17 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_part/4_1" [| v13; v14; v15; v16; v17 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "part" [| v18; v19; v20; v21 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k13; ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v24; v26; v23; v22; v27 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; (Jit.cons v28 v25) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v25; v26; v23; v22; v27; v28 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v23; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v22; Jit.nil |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v29; v30; v31; v32; v33 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k14; ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v34; v35; v36; v39; v41; v38 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v36; (Jit.cons v38 v40) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=<" [| v38; v35 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_shallow" [| v41 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v40; v39 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v39; (Jit.cons v38 v37) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v36; v37 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v42; v43; v44; v45; v46; v47 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); Jit.nil; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) Jit.nil); (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) Jit.nil); (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) Jit.nil)))) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p34 a0 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p34_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:lattice_modes_arg/4

   %% clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!.
   %% clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!.
   %% clause 2:  lattice_modes_arg(V0,V1,V2,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p70 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p70_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "ground" -> p70_c1_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) | "uninit" -> p70_c0_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p70_c2 a0 a1 a2 a3 ctx cc alt)
  | _ -> p70_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: uninit *)
  match Jit.match_atom a0 (`Atom "uninit" : plTerm) "uninit" with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: uninit(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x134, v1) ->
        (((match pl_deref x134 with
          | `Compound1 ("uninit", x135) ->
              (Jit.unify_sync v0 x135)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "uninit" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "uninit" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c0_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: uninit *)
and p70_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: uninit(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x136, v1) ->
        (((match pl_deref x136 with
          | `Compound1 ("uninit", x137) ->
              (Jit.unify_sync v0 x137)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "uninit" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "uninit" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p70_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p70_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: ground *)
  match Jit.match_atom a0 (`Atom "ground" : plTerm) "ground" with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: ground(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x138, v1) ->
        (((match pl_deref x138 with
          | `Compound1 ("ground", x139) ->
              (Jit.unify_sync v0 x139)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "ground" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "ground" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c1_body v0 v1 ctx cc alt
(* fast path, the first argument known from the index: ground *)
and p70_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: ground(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x140, v1) ->
        (((match pl_deref x140 with
          | `Compound1 ("ground", x141) ->
              (Jit.unify_sync v0 x141)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "ground" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "ground" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p70_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p70_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p70_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lattice_modes_arg(V0,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p70_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p70_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt


(* ==========================================================================
   user:lattice_modes_call/6

   %% clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!.
   %% clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6 is V0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p52 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p52_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p52_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p52_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p52_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p52_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk62 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk62 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk62 alt else plFail alt) in general ()))

(* clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6 is V0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p52_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p52_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk63 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V2,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V3,V9) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v9 = fn__arg_3_iio ~me:k__arg_3 (v0) (v3) ctx alt in
      if v9 == pl_null then plFail alt else (fun alt ->
      (* jit: lattice_modes_arg(V8,V9,V4,V7) => direct_call(p70) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v8) (v9) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lattice_modes_call(V6,V1,V2,V3,V7,V5) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V2,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V3,V9) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v9 = fn__arg_3_iio ~me:k__arg_3 (v0) (v3) ctx alt in
      if v9 == pl_null then plFail alt else (fun alt ->
      (* jit: lattice_modes_arg(V8,V9,V4,V7) => direct_call(p70) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v8) (v9) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o22 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lattice_modes_call(V6,V1,V2,V3,V7,V5) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk63 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk63 alt else plFail alt) in general ()))


(* ==========================================================================
   user:lattice_modes_call/3

   %% clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p50 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p50_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p50_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p50_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p50_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4:-V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 (":-", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t ":-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p50_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p50_c0_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable ":-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p50_c0_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p50_c0_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk58 = (fun alt ->
      (* jit: get(V2,V1/V0,V5) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (((pl_callable "/" [| v1; v0 |]) :> plTerm)) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lattice_modes_call(1,V0,V5,V4,V3,true) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 ((`Int (Z.of_int (1)) : plTerm)) (v0) (v5) (v4) (v3) ((`Atom "true" : plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: functor(V4,V1,V0) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v4) (v1) (v0) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk58 alt | _ -> flush_wakeups kk58 alt) else plFail alt))

let () = Jit.register "2fc0e402a20bc8dbe5100cd7d7db3008" (fun () ->
  let batch = "2fc0e402a20bc8dbe5100cd7d7db3008" in
  Jit.install batch "user" "make_key" 2 (fun args ctx cc alt -> p0 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "varbag" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "analyze_closure" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "goal_dupset" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "init_conj" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_3" 6 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "goal_dupset_varset" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "bottom_call" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "filter_dups" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "create_argument" 6 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "filter_vars" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "set_2" 9 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "init_disj" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "set_command" 3 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get" 5 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "intersectv_2" 4 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "traverse_disj" 6 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "get_entry_modes" 4 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "analyze_closure" 4 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "membership_flag" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lub" 3 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get_entry_modes" 6 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "includev_2" 3 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "traverse_strees" 5 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "bottom" 1 (fun args ctx cc alt -> p25 args.(0) ctx cc alt);
  Jit.install batch "user" "traverse_conj" 6 (fun args ctx cc alt -> p26 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "update_goal" 12 (fun args ctx cc alt -> p27 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) args.(11) ctx cc alt);
  Jit.install batch "user" "update_table" 6 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "varset" 2 (fun args ctx cc alt -> p29 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unionv" 3 (fun args ctx cc alt -> p30 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "get" 3 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "diffv_2" 4 (fun args ctx cc alt -> p32 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "diffv_3" 6 (fun args ctx cc alt -> p33 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p34 args.(0) ctx cc alt);
  Jit.install batch "user" "unify_p" 1 (fun args ctx cc alt -> p35 args.(0) ctx cc alt);
  Jit.install batch "user" "analyze_strees" 2 (fun args ctx cc alt -> p36 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "create_new_call" 9 (fun args ctx cc alt -> p37 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "seal" 1 (fun args ctx cc alt -> p38 args.(0) ctx cc alt);
  Jit.install batch "user" "filter_vars" 4 (fun args ctx cc alt -> p39 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "intersectv" 3 (fun args ctx cc alt -> p40 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "goal_dupset_varbag" 3 (fun args ctx cc alt -> p41 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "var_args" 2 (fun args ctx cc alt -> p42 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "inv_2" 3 (fun args ctx cc alt -> p43 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "subsetv" 2 (fun args ctx cc alt -> p44 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "diffv" 3 (fun args ctx cc alt -> p45 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "includev" 3 (fun args ctx cc alt -> p46 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "traverse_conj" 11 (fun args ctx cc alt -> p47 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "varbag" 5 (fun args ctx cc alt -> p48 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "call_p" 1 (fun args ctx cc alt -> p49 args.(0) ctx cc alt);
  Jit.install batch "user" "lattice_modes_call" 3 (fun args ctx cc alt -> p50 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "varbag" 3 (fun args ctx cc alt -> p51 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lattice_modes_call" 6 (fun args ctx cc alt -> p52 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "get" 6 (fun args ctx cc alt -> p53 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "bottom_call" 3 (fun args ctx cc alt -> p54 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "filter_dups" 3 (fun args ctx cc alt -> p55 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init_strees" 3 (fun args ctx cc alt -> p56 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "includev_3" 5 (fun args ctx cc alt -> p57 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unionv_3" 6 (fun args ctx cc alt -> p58 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "set" 4 (fun args ctx cc alt -> p59 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "split_unify" 3 (fun args ctx cc alt -> p60 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init_goal" 3 (fun args ctx cc alt -> p61 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lub_call" 3 (fun args ctx cc alt -> p62 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "table_command" 3 (fun args ctx cc alt -> p63 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lub_call" 5 (fun args ctx cc alt -> p64 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "subsetv_2" 4 (fun args ctx cc alt -> p65 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "inv" 2 (fun args ctx cc alt -> p66 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "ground_flag" 3 (fun args ctx cc alt -> p67 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "filter_vars_arg" 5 (fun args ctx cc alt -> p68 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unionv_2" 4 (fun args ctx cc alt -> p69 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "lattice_modes_arg" 4 (fun args ctx cc alt -> p70 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
