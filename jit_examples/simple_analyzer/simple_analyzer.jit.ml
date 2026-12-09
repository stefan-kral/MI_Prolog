[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let r15 = Jit.find_ref "user" "sort" 2
(* part/4 *)
let k47 : plTerm = (`Compound2 ("/", (`Atom "part" : plTerm), (`Int (Z.of_int (4)) : plTerm)) : plTerm)
(* '$cut_part/4_1'/5 *)
let k48 : plTerm = (`Compound2 ("/", (`Atom "$cut_part/4_1" : plTerm), (`Int (Z.of_int (5)) : plTerm)) : plTerm)
(* '$fac_$cut_part/4_1/5_2'/6 *)
let k49 : plTerm = (`Compound2 ("/", (`Atom "$fac_$cut_part/4_1/5_2" : plTerm), (`Int (Z.of_int (6)) : plTerm)) : plTerm)
(* qsort/3 *)
let k50 : plTerm = (`Compound2 ("/", (`Atom "qsort" : plTerm), (`Int (Z.of_int (3)) : plTerm)) : plTerm)
(* main/0 *)
let k51 : plTerm = (`Compound2 ("/", (`Atom "main" : plTerm), (`Int (Z.of_int (0)) : plTerm)) : plTerm)
(* [1,2] *)
let k52 : plTerm = (`List ((`Int (Z.of_int (1)) : plTerm), [(`Int (Z.of_int (2)) : plTerm)]) : plTerm)
(* main:-true *)
let k53 : plTerm = (`Compound2 (":-", (`Atom "main" : plTerm), (`Atom "true" : plTerm)) : plTerm)
let o81 = Jit.op2 "+"
let o206 = Jit.op2 "-"



(* ==========================================================================
   user:make_key/2

   %% clause 0:  make_key([],[]).
   %% clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p0_c0_k a0 a1 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p0_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  make_key([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok1 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok1 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify_nil a0 (fun alt -> Jit.unify_nil a1 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  make_key([V1|V2],[V1-dummy|V0]):-make_key(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V1|V2] *)
  let st, v1, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v1, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v2); (Ok, v1, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1-dummy|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h3 = head_of_CONS c and v0 = tail_of_CONS c in
        ((match pl_deref h3 with
          | `Pair (x4, x5) ->
              (match Jit.unify_sync v1 x4 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x5 (`Atom "dummy" : plTerm) "dummy")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "-" 2), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm) v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* fast path, the first argument known from the index: [V1|V2] *)
and p0_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p0_c1_slow a0 a1 ctx cc alt in
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V2 *)
  let v2 = at in
  (* arg 2: [V1-dummy|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h6 = head_of_CONS c and v0 = tail_of_CONS c in
        ((match pl_deref h6 with
          | `Pair (x7, x8) ->
              (match Jit.unify_sync v1 x7 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_atom x8 (`Atom "dummy" : plTerm) "dummy")
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "-" 2), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm) v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c1_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (Jit.cons v1 v2) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "-" [| v1; (`Atom "dummy" : plTerm) |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v2 v0 (ctx:pl_context) cc alt =
  (* jit: make_key(V2,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p51 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p51_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p51_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p51_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p51_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p51_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p51_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p51_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let kk132 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk131 = (fun alt ->
      (* jit: V3=[V0|V2] => inline_unify *)
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk131 alt | _ -> flush_wakeups kk131 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk131 = (fun alt ->
      (* jit: V3=[V0|V2] => inline_unify *)
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk131 alt | _ -> flush_wakeups kk131 alt) else plFail alt))), cp)))) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk132 alt | _ -> flush_wakeups kk132 alt) else plFail alt))) alt else plFail alt)

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p51_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p51_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p51_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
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
      (let kk133 = (fun alt ->
      (* jit: varbag(V0,1,V3,V4,V2) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk133 alt | _ -> flush_wakeups kk133 alt) else plFail alt))) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: functor(V0,V5,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (let kk133 = (fun alt ->
      (* jit: varbag(V0,1,V3,V4,V2) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v3) (v4) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk133 alt | _ -> flush_wakeups kk133 alt) else plFail alt))) alt)), cp)))) alt else plFail alt)

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5 is V1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p48 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p48_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p48_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p48_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p48_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p48_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk122 = (fun alt ->
      (let kk121 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk121 alt | _ -> flush_wakeups kk121 alt) else plFail alt))) in (* jit: V1>V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk122 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk122 alt else plFail alt) in general ()))

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5 is V1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p48_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p48_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p48_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) and v10 = plFreeVarWithID (id + 3) and v11 = plFreeVarWithID (id + 4) in 
  (let kk127 = (fun alt ->
      (let kk126 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk125 = (fun alt ->
      (* jit: arg(V1,V0,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v1) (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk124 = (fun alt ->
      (* jit: varbag(V8,V9,V7) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk123 = (fun alt ->
      (* jit: varbag(V0,V5,V2,V6,V4) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (v5) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk123 alt | _ -> flush_wakeups kk123 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk124 alt | _ -> flush_wakeups kk124 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk125 alt | _ -> flush_wakeups kk125 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk125 = (fun alt ->
      (* jit: arg(V1,V0,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v1) (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk124 = (fun alt ->
      (* jit: varbag(V8,V9,V7) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v8) (v9) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk123 = (fun alt ->
      (* jit: varbag(V0,V5,V2,V6,V4) => direct_call(p48) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p48 (v0) (v5) (v2) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk123 alt | _ -> flush_wakeups kk123 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk124 alt | _ -> flush_wakeups kk124 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk125 alt | _ -> flush_wakeups kk125 alt) else plFail alt))), cp)))) in (* jit: V3=V11 => inline_unify *)
      (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk126 alt | _ -> flush_wakeups kk126 alt) else plFail alt))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk127 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk127 alt else plFail alt) in general ()))


(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  varbag(V1,V0):-varbag(V1,V0,[]). *)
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
  (* jit: varbag(V1,V0,[]) => direct_call(p51) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p51 (v1) (v0) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:get_entry_modes/6

   %% clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!.
   %% clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7 is V1+1,get_entry_modes(V0,V7,V2,V3,V4,V5).
   %% clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6 is V1+1,get_entry_modes(V0,V6,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  get_entry_modes(V0,V1,V2,V3,V4,[]):-V1>V2,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  (match pl_deref a5 with
   | `Nil _ -> p22_c0_body v0 v1 v2 v3 v4 ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p22_c0_body v0 v1 v2 v3 v4 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify_nil a5 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk80 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V1>V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk80 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk80 alt else plFail alt) in general ()))

(* clause 1:  get_entry_modes(V0,V1,V2,V3,V4,[V6|V5]):-V1=<V2,arg(V1,V4,V0),!,arg(V1,V3,V6),V7 is V1+1,get_entry_modes(V0,V7,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p22_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v6 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v6 v5 (ctx:pl_context) cc alt =
  (let kk86 = (fun alt ->
      (* jit: arg(V1,V4,V0) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo84 = fn__arg_3_iio ~me:k__arg_3 (v1) (v4) ctx alt in
      if fo84 == pl_null then plFail alt else (let kk85 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V1,V3,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo82 = fn__arg_3_iio ~me:k__arg_3 (v1) (v3) ctx alt in
      if fo82 == pl_null then plFail alt else (let kk83 = (fun alt ->
      (* jit: V7 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V7,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v6 fo82 ctx alt then (match !pending_wakeups with [] -> kk83 alt | _ -> flush_wakeups kk83 alt) else plFail alt)))) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V1,V3,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo82 = fn__arg_3_iio ~me:k__arg_3 (v1) (v3) ctx alt in
      if fo82 == pl_null then plFail alt else (let kk83 = (fun alt ->
      (* jit: V7 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v7 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V7,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v7) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v6 fo82 ctx alt then (match !pending_wakeups with [] -> kk83 alt | _ -> flush_wakeups kk83 alt) else plFail alt)))), cp)))) in (if pl_unify v0 fo84 ctx alt then (match !pending_wakeups with [] -> kk85 alt | _ -> flush_wakeups kk85 alt) else plFail alt)))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk86 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk86 alt else plFail alt) in general ()))

(* clause 2:  get_entry_modes(V0,V1,V2,V3,V4,V5):-V1=<V2,!,V6 is V1+1,get_entry_modes(V0,V6,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (let kk87 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V6 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V6,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V6 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: get_entry_modes(V0,V6,V2,V3,V4,V5) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v6) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)), cp)))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk87 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk87 alt else plFail alt) in general ()))


(* ==========================================================================
   user:get_entry_modes/4

   %% clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p18_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  get_entry_modes(V0,V1,V2,V3):-functor(V1,V6,V5),get_entry_modes(V0,1,V5,V1,V2,V4),sort(V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: functor(V1,V6,V5) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v6, v5) = fn__functor_3_ioo ~me:k__functor_3 (v1) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: get_entry_modes(V0,1,V5,V1,V2,V4) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v5) (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V4,V3) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r15 [| v4; v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p29_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: varbag(V1,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V2,V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r15 [| v2; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p30_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p30_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p30_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p30_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p30_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p30_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p30_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p30_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p30_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p30_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok95 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok95 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok95 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p30_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p30_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p30_c1_slow a0 a1 a2 ctx cc alt in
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
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p30_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p30_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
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
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p30_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V2,V1,V0,V3) => direct_call(p69) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p69 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p69_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p69_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p69_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p69_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p69_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p69_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p69_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p69_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p69_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p69_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok215 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h213 = head_of_CONS c and t214 = tail_of_CONS c in
        match Jit.unify_sync v0 h213 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t214)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok215 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok215 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p69_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p69_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h216 = head_of_CONS c and t217 = tail_of_CONS c in
        match Jit.unify_sync v0 h216 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v1 t217)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p69_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p69_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p69_c1_slow a0 a1 a2 a3 ctx cc alt in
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
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p69_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p69_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: unionv_3(V5,V2,V3,V1,V0,V4) => direct_call(p58) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p58 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p58 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p58_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p58_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p58_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p58_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p58_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p58_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p58_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p58_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok181 () =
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
        (let h180 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h180), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p58_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok181 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok181 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p58_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p58_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
        (let h182 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h182), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p58_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p58_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V1,V2,V3,V4) => direct_call(p69) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok184 () =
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
        (let h183 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h183), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p58_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok184 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok184 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p58_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p58_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
        (let h185 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h185), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p58_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p58_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv(V1,V3,V4) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p58_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok187 () =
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
        (let h186 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h186), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p58_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok187 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok187 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p58_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p58_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
        (let h188 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v2 h188), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p58_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p58_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p58_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p58_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: unionv_2(V3,V0,V1,V4) => direct_call(p69) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p69 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p45 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p45_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p45_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p45_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p45_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p45_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p45_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p45_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p45_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p45_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p45_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p45_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok119 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok119 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok119 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p45_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p45_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p45_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p45_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p45_c1_slow a0 a1 a2 ctx cc alt in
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
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p45_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p45_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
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
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p45_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p45_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V2,V1,V0,V3) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p32 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p32_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p32_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p32_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p32_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p32_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p32_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p32_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p32_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p32_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok98 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h96 = head_of_CONS c and t97 = tail_of_CONS c in
        match Jit.unify_sync v0 h96 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t97)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok98 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok98 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p32_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p32_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h99 = head_of_CONS c and t100 = tail_of_CONS c in
        match Jit.unify_sync v0 h99 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t100)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p32_c1_slow a0 a1 a2 a3 ctx cc alt in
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
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: diffv_3(V5,V2,V3,V1,V0,V4) => direct_call(p33) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p33_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p33_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p33_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p33_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p33_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p33_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p33_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p33_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok102 () =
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
        (let h101 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h101), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p33_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok102 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok102 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p33_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p33_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p33_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p33_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V2|V3],V4) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p33_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok104 () =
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
  p33_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok104 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok104 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p33_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p33_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V3,V4) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p33_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok105 () =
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
  p33_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok105 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok105 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p33_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p33_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: diffv_2(V3,V0,V1,V4) => direct_call(p32) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:includev_2/3

   %% clause 0:  includev_2([],V0,[V0]).
   %% clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p23_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p23_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p23_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p23_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p23_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p23_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p23_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  includev_2([],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok90 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h88 = head_of_CONS c and t89 = tail_of_CONS c in
        match Jit.unify_sync v0 h88 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t89)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok90 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok90 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p23_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p23_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h91 = head_of_CONS c and t92 = tail_of_CONS c in
        match Jit.unify_sync v0 h91 with (Fail | Slow) as st -> st | Ok ->
        Jit.match_nil t92)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  includev_2([V1|V0],V2,V3):-compare(V4,V2,V1),includev_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p23_c1_slow a0 a1 a2 ctx cc alt in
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
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p23_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p23_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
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
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: includev_3(V4,V2,V1,V0,V3) => direct_call(p57) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p57 (v4) (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:includev_3/5

   %% clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]).
   %% clause 1:  includev_3(=,V0,V1,V2,[V1|V2]).
   %% clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p57 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p57_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p57_c2_k a0 a1 a2 a3 a4 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p57_c1_k a0 a1 a2 a3 a4 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p57_c0_k a0 a1 a2 a3 a4 ctx cc alt)
  | #is_var -> p57_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p57_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p57_c0_k a0 a1 a2 a3 a4 ctx cc alt | "=" -> p57_c1_k a0 a1 a2 a3 a4 ctx cc alt | ">" -> p57_c2_k a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  includev_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok167 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h163 = head_of_CONS c and t164 = tail_of_CONS c in
        match Jit.unify_sync v0 h163 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t164 with
          | #is_CONS as c ->
              (let h165 = head_of_CONS c and t166 = tail_of_CONS c in
              match Jit.unify_sync v1 h165 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t166)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok167 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok167 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p57_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p57_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h168 = head_of_CONS c and t169 = tail_of_CONS c in
        match Jit.unify_sync v0 h168 with (Fail | Slow) as st -> st | Ok ->
        match pl_deref t169 with
          | #is_CONS as c ->
              (let h170 = head_of_CONS c and t171 = tail_of_CONS c in
              match Jit.unify_sync v1 h170 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 t171)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 1:  includev_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok174 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h172 = head_of_CONS c and t173 = tail_of_CONS c in
        match Jit.unify_sync v1 h172 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 t173)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok174 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok174 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p57_c1_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p57_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h175 = head_of_CONS c and t176 = tail_of_CONS c in
        match Jit.unify_sync v1 h175 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v2 t176)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 2:  includev_3(>,V0,V1,V2,[V1|V3]):-includev_2(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p57_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok178 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h177 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h177), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p57_c2_body v0 v1 v2 v3 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok178 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok178 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p57_c2_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p57_c2_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h179 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h179), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p57_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p57_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p57_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p57_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: includev_2(V2,V0,V3) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v2) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:includev/3

   %% clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p46 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p46_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p46_c0 a0 a1 a2 ctx cc alt

(* clause 0:  includev(V0,V1,V2):-includev_2(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p46_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p46_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p46_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p46_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p46_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: includev_2(V1,V0,V2) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:set_command/3

   %% clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2).
   %% clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2).
   %% clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2).
   %% clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p14_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add", 1) -> p14_c1 a0 a1 a2 ctx cc alt | ("add_set", 1) -> p14_c3 a0 a1 a2 ctx cc alt | ("sub", 1) -> p14_c0 a0 a1 a2 ctx cc alt | ("sub_set", 1) -> p14_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_command(sub(V0),V1,V2):-diffv(V1,[V0],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: sub(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("sub", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sub" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sub" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "sub" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,[V0],V2) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) ((Jit.cons v0 Jit.nil)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  set_command(add(V0),V1,V2):-includev(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: add(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "add" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: includev(V0,V1,V2) => direct_call(p46) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p46 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  set_command(sub_set(V0),V1,V2):-diffv(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: sub_set(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("sub_set", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sub_set" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sub_set" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "sub_set" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: diffv(V1,V0,V2) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  set_command(add_set(V0),V1,V2):-unionv(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p14_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: add_set(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add_set", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add_set" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add_set" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p14_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "add_set" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p14_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: unionv(V0,V1,V2) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "ground" : plTerm); p21_c7_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "uninit" : plTerm); p21_c6_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "ground" : plTerm); p21_c5_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "uninit" : plTerm); p21_c4_k a0 a1 a2 ctx cc alt)) alt)) alt) in Jit.bind_plain v (`Atom "any" : plTerm); p21_c2_k a0 a1 a2 ctx cc alt)) alt)) alt) in Jit.bind_plain v (`Atom "unknown" : plTerm); p21_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p21_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "any" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c2_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)) alt) | "ground" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c5_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c7_k a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "uninit" -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c4_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c6_k a0 a1 a2 ctx cc alt) alt)) alt)) alt) | "unknown" -> p21_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt))
  | _ -> p21_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  lub(unknown,V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: unknown *)
  let[@local] ok64 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "unknown" || Stdlib.String.equal a "unknown" then ok64 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "unknown" : plTerm); ok64 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: unknown *)
and p21_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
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
  let[@local] slow () = p21_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: unknown *)
  let[@local] ok65 () =
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p21_c1_body v0 ctx cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "unknown" || Stdlib.String.equal a "unknown" then ok65 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "unknown" : plTerm); ok65 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  let[@local] slow () = p21_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: any *)
  let[@local] ok66 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c2_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c2_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then ok66 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); ok66 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: any *)
and p21_c2_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c2_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c2_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  let[@local] slow () = p21_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: any *)
  let[@local] ok67 () =
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c3_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c3_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then ok67 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); ok67 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  let[@local] slow () = p21_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: uninit *)
  let[@local] ok69 () =
  (* arg 2: uninit *)
  let[@local] ok68 () =
  (* arg 3: uninit *)
  (match pl_deref a2 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then p21_c4_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); p21_c4_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok68 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok68 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok69 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok69 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: uninit *)
and p21_c4_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 2: uninit *)
  let[@local] ok70 () =
  (* arg 3: uninit *)
  (match pl_deref a2 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then p21_c4_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); p21_c4_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok70 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok70 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a1 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a2 (`Atom "uninit" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c4_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c4_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lub(ground,ground,ground):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: ground *)
  let[@local] ok72 () =
  (* arg 2: ground *)
  let[@local] ok71 () =
  (* arg 3: ground *)
  (match pl_deref a2 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then p21_c5_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); p21_c5_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok71 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok71 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok72 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok72 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ground *)
and p21_c5_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 2: ground *)
  let[@local] ok73 () =
  (* arg 3: ground *)
  (match pl_deref a2 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then p21_c5_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); p21_c5_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok73 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok73 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a1 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a2 (`Atom "ground" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c5_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c5_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lub(uninit,ground,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: uninit *)
  let[@local] ok75 () =
  (* arg 2: ground *)
  let[@local] ok74 () =
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c6_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c6_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok74 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok74 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok75 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok75 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: uninit *)
and p21_c6_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 2: ground *)
  let[@local] ok76 () =
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c6_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c6_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok76 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok76 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a1 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a2 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c6_body ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c6_body (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  lub(ground,uninit,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p21_c7_slow a0 a1 a2 ctx cc alt in
  (* arg 1: ground *)
  let[@local] ok78 () =
  (* arg 2: uninit *)
  let[@local] ok77 () =
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c7_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c7_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok77 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok77 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok78 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok78 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ground *)
and p21_c7_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p21_c7_slow a0 a1 a2 ctx cc alt in
  (* arg 2: uninit *)
  let[@local] ok79 () =
  (* arg 3: any *)
  (match pl_deref a2 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p21_c7_body ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p21_c7_body ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok79 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok79 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  match !pending_wakeups with _ :: _ -> p64_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p64_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p64_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p64_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  lub_call(V0,V1,V2,V3,V4):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p64_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk201 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk201 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk201 alt else plFail alt) in general ()))

(* clause 1:  lub_call(V0,V1,V2,V3,V4):-V0=<V1,!,arg(V0,V2,V6),arg(V0,V3,V7),arg(V0,V4,V8),lub(V6,V7,V8),V5 is V0+1,lub_call(V5,V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p64_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p64_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p64_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk202 = (fun alt ->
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
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lub_call(V5,V1,V2,V3,V4) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v5) (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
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
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lub_call(V5,V1,V2,V3,V4) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 (v5) (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk202 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk202 alt else plFail alt) in general ()))


(* ==========================================================================
   user:lub_call/3

   %% clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p62 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p62_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p62_c0 a0 a1 a2 ctx cc alt

(* clause 0:  lub_call(V0,V1,V2):-functor(V0,V4,V3),functor(V1,V4,V3),functor(V2,V4,V3),lub_call(1,V3,V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p62_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p62_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p62_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p62_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p62_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: functor(V0,V4,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v4, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk200 = (fun alt ->
      (let kk199 = (fun alt ->
      (* jit: lub_call(1,V3,V0,V1,V2) => direct_call(p64) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p64 ((`Int (Z.of_int (1)) : plTerm)) (v3) (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V2,V4,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v2) (v4) (v3) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk199 alt | _ -> flush_wakeups kk199 alt) else plFail alt))) in (* jit: functor(V1,V4,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v4) (v3) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk200 alt | _ -> flush_wakeups kk200 alt) else plFail alt))) alt)


(* ==========================================================================
   user:get/3

   %% clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p31 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p31_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(node(V0,V1,V2,V3),V4,V5):-get(V0,V1,V2,V3,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p31_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: get(V0,V1,V2,V3,V4,V5) => direct_call(p53) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p53 (v0) (v1) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:get/6

   %% clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!.
   %% clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p53 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p53_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p53_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p53_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p53_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  get(V0,V1,V2,V3,V4,V1):-V4=V0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p53_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p53_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p53_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v1 (fun alt -> flush_wakeups (fun alt -> p53_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk136 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V4=V0 => inline_unify *)
      (if pl_unify v4 v0 ctx alt then (match !pending_wakeups with [] -> kk136 alt | _ -> flush_wakeups kk136 alt) else plFail alt))

(* clause 1:  get(V0,V1,V2,V3,V4,V5):-compare(V6,V4,V0),get(V6,V4,V5,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p53_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p53_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p53_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: compare(V6,V4,V0) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v6 = fn__compare_3_oii ~me:k__compare_3 (v4) (v0) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: get(V6,V4,V5,V2,V3) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v6) (v4) (v5) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:get/5

   %% clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1).
   %% clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p15_c1_k a0 a1 a2 a3 a4 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p15_c0_k a0 a1 a2 a3 a4 ctx cc alt)
  | #is_var -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> (match s with "<" -> p15_c0_k a0 a1 a2 a3 a4 ctx cc alt | ">" -> p15_c1_k a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  get(<,V0,V1,V2,V3):-get(V2,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok58 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c0_body v0 v1 v2 v3 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok58 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok58 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p15_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: get(V2,V0,V1) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  get(>,V0,V1,V2,V3):-get(V3,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok59 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  p15_c1_body v0 v1 v2 v3 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok59 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok59 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p15_c1_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: get(V3,V0,V1) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v3) (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:set/4

   %% clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)).
   %% clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p59 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p59_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p59_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p59_c1 a0 a1 a2 a3 ctx cc alt) alt) in Jit.bind_plain v (`Atom "leaf" : plTerm); p59_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p59_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p59_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "leaf" -> p59_c0_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p59_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set(leaf,V0,V1,node(V0,V1,leaf,leaf)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p59_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: leaf *)
  let[@local] ok193 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: node(V0,V1,leaf,leaf) *)
  let st = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x189 = xs.(0) in let x190 = xs.(1) in let x191 = xs.(2) in let x192 = xs.(3) in
        match Jit.unify_sync v0 x189 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x190 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x191 (`Atom "leaf" : plTerm) "leaf" with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x192 (`Atom "leaf" : plTerm) "leaf")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v1; (`Atom "leaf" : plTerm); (`Atom "leaf" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "node" 4 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "leaf" || Stdlib.String.equal a "leaf" then ok193 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "leaf" : plTerm); ok193 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: leaf *)
and p59_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p59_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: node(V0,V1,leaf,leaf) *)
  let st = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x194 = xs.(0) in let x195 = xs.(1) in let x196 = xs.(2) in let x197 = xs.(3) in
        match Jit.unify_sync v0 x194 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x195 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atom x196 (`Atom "leaf" : plTerm) "leaf" with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atom x197 (`Atom "leaf" : plTerm) "leaf")
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v1; (`Atom "leaf" : plTerm); (`Atom "leaf" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "node" 4 in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "leaf" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 ((pl_callable "node" [| v0; v1; (`Atom "leaf" : plTerm); (`Atom "leaf" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  set(node(V0,V1,V2,V3),V4,V5,node(V0,V6,V7,V8)):-compare(V9,V4,V0),set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p59_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p59_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V4 *)
  let v4 = a1 in
  (* arg 3: V5 *)
  let v5 = a2 in
  (* arg 4: node(V0,V6,V7,V8) *)
  let st, v6, v7, v8 = match pl_deref a3 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        (let x198 = xs.(0) in let v6 = xs.(1) in let v7 = xs.(2) in let v8 = xs.(3) in
        ((Jit.unify_sync v0 x198), v6, v7, v8))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in (Jit.bind_checked (v :> plTerm) ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm), v6, v7, v8)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p59_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v4 (fun alt -> Jit.unify a2 v5 (fun alt -> Jit.unify a3 ((pl_callable "node" [| v0; v6; v7; v8 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p59_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (* jit: compare(V9,V4,V0) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v9 = fn__compare_3_oii ~me:k__compare_3 (v4) (v0) ctx alt in
      if v9 == pl_null then plFail alt else (fun alt ->
      (* jit: set_2(V9,V4,V5,V1,V2,V3,V6,V7,V8) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v9) (v4) (v5) (v1) (v2) (v3) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:set_2/9

   %% clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5).
   %% clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4).
   %% clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p12_c2_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p12_c1_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p12_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt)
  | #is_var -> p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p12_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | "=" -> p12_c1_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | ">" -> p12_c2_k a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  set_2(<,V0,V1,V2,V3,V4,V2,V5,V4):-set(V3,V0,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok54 () =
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok54 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok54 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p12_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: set(V3,V0,V1,V5) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v3) (v0) (v1) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  set_2(=,V0,V1,V2,V3,V4,V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok55 () =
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok55 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok55 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p12_c1_k a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V4 *)
  match Jit.unify_sync v4 a8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v1 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v4 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  set_2(>,V0,V1,V2,V3,V4,V2,V3,V5):-set(V4,V0,V1,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let[@local] slow () = p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok56 () =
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok56 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok56 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p12_c2_k a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt in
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V3 *)
  match Jit.unify_sync v3 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v5 (fun alt -> flush_wakeups (fun alt -> p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (* jit: set(V4,V0,V1,V5) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v4) (v0) (v1) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:table_command/3

   %% clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0).
   %% clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p63 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p63_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p63_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p63_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p63_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("get", 2) -> p63_c0 a0 a1 a2 ctx cc alt | ("set", 2) -> p63_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  table_command(get(V1,V0),V2,V2):-get(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p63_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: get(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("get", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V2 *)
  match Jit.unify_sync v2 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p63_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "get" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p63_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (* jit: get(V2,V1,V0) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  table_command(set(V1,V0),V2,V3):-set(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p63_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p63_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: set(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("set", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "set" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p63_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p63_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "set" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p63_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p63_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: set(V2,V1,V0,V3) => direct_call(p59) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p59 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:update_table/6

   %% clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6 is V5+1,true.
   %% clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p28_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  update_table(V1/V0,V2,V3,V4,V5,V6):-table_command(get(V1/V0,V9),V3,V8),lub_call(V9,V2,V7),V9\==V7,!,table_command(set(V1/V0,V7),V8,V4),V6 is V5+1,true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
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
  p28_c0_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v1 v0 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v1 v0 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) in 
  (* jit: table_command(get(V1/V0,V9),V3,V8) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v9 |]) :> plTerm)) (v3) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lub_call(V9,V2,V7) => direct_call(p62) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p62 (v9) (v2) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9\==V7 => inline_test *)
      (if (plTermCompare (v9) (v7) <> 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: table_command(set(V1/V0,V7),V8,V4) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V5+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: table_command(set(V1/V0,V7),V8,V4) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "set" [| ((pl_callable "/" [| v1; v0 |]) :> plTerm); v7 |]) :> plTerm)) (v8) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V5+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) alt) alt else plFail alt)), cp)))) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  update_table(V1/V0,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p28_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V3 *)
  match Jit.unify_sync v3 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V4 *)
  match Jit.unify_sync v4 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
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
  match !pending_wakeups with _ :: _ -> p55_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = ((pl_callable "-" [| v2; v1 |]) :> plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p55_c3_k a0 ah at a1 a2 ctx cc alt)) alt) in let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in  let ah = ((pl_callable "-" [| v4; v3 |]) :> plTerm) and at = (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p55_c2_k a0 ah at a1 a2 ctx cc alt)) alt) in let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) in  let ah = ((pl_callable "-" [| v6; v5 |]) :> plTerm) and at = (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p55_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p55_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p55_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p55_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p55_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_k a0 ah at a1 a2 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p55_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_k a0 ah at a1 a2 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p55_c1_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p55_c3_k a0 ah at a1 a2 ctx cc alt) alt)) alt))
  | _ -> plFail alt

(* clause 0:  filter_dups([],V0,V1):-!,V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p55_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok141 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p55_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok141 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok141 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p55_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p55_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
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
  let[@local] slow () = p55_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V6-V5,V4-V3,V2-V1|V0] *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h144 = head_of_CONS c and t145 = tail_of_CONS c in
        let st, v6, v5 = match pl_deref h144 with
          | `Pair (v6, v5) ->
              (Ok, v6, v5)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v6; v5 |]) :> plTerm); (Ok, v6, v5)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v4, v3, v2, v1, v0 = match pl_deref t145 with
          | #is_CONS as c ->
              (let h146 = head_of_CONS c and t147 = tail_of_CONS c in
              let st, v4, v3 = match pl_deref h146 with
                | `Pair (v4, v3) ->
                    (Ok, v4, v3)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v2, v1, v0 = match pl_deref t147 with
                | #is_CONS as c ->
                    (let h148 = head_of_CONS c and v0 = tail_of_CONS c in
                    let st, v2, v1 = match pl_deref h148 with
                      | `Pair (v2, v1) ->
                          (Ok, v2, v1)
                      | `V _ as v ->
                          let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                      | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
                    (st, v2, v1, v0))
                | `V _ as v ->
                    let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
              (st, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 7 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V7 *)
  let v7 = a1 in
  (* arg 3: V8 *)
  let v8 = a2 in
  p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt
(* fast path, the first argument known from the index: [V6-V5,V4-V3,V2-V1|V0] *)
and p55_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p55_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V6-V5 *)
  let st, v6, v5 = match pl_deref ah with
    | `Pair (v6, v5) ->
        (Ok, v6, v5)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v6; v5 |]) :> plTerm); (Ok, v6, v5)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: [V4-V3,V2-V1|V0] *)
  let st, v4, v3, v2, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h149 = head_of_CONS c and t150 = tail_of_CONS c in
        let st, v4, v3 = match pl_deref h149 with
          | `Pair (v4, v3) ->
              (Ok, v4, v3)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2, v1, v0 = match pl_deref t150 with
          | #is_CONS as c ->
              (let h151 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h151 with
                | `Pair (v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V7 *)
  let v7 = a1 in
  (* arg 3: V8 *)
  let v8 = a2 in
  p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) and v4 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v2 = plFreeVarWithID (id + 4) and v1 = plFreeVarWithID (id + 5) and v0 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v6; v5 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0))) (fun alt -> Jit.unify a1 v7 (fun alt -> Jit.unify a2 v8 (fun alt -> flush_wakeups (fun alt -> p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c1_body v6 v5 v4 v3 v2 v1 v0 v7 v8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v9 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) in 
  (* jit: V6==V4 => inline_test *)
      (if (plTermCompare (v6) (v4) = 0) then (fun alt ->
      (* jit: V4==V2 => inline_test *)
      (if (plTermCompare (v4) (v2) = 0) then (fun alt ->
      (let kk143 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk142 = (fun alt ->
      (* jit: filter_dups([V4-V10,V2-V9|V0],V11,V8) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk142 alt | _ -> flush_wakeups kk142 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk142 = (fun alt ->
      (* jit: filter_dups([V4-V10,V2-V9|V0],V11,V8) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 ((Jit.cons ((pl_callable "-" [| v4; v10 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v9 |]) :> plTerm) v0))) (v11) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V12=V11 => inline_unify *)
      (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk142 alt | _ -> flush_wakeups kk142 alt) else plFail alt))), cp)))) in (* jit: V7=V12 => inline_unify *)
      (if pl_unify v7 v12 ctx alt then (match !pending_wakeups with [] -> kk143 alt | _ -> flush_wakeups kk143 alt) else plFail alt))) alt else plFail alt)) alt else plFail alt)

(* clause 2:  filter_dups([V4-V3,V2-V1|V0],V5,V6):-(V4==V2,V5=V9),(!,V9=V8),V8=[V4|V7],filter_dups(V0,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p55_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V4-V3,V2-V1|V0] *)
  let st, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h155 = head_of_CONS c and t156 = tail_of_CONS c in
        let st, v4, v3 = match pl_deref h155 with
          | `Pair (v4, v3) ->
              (Ok, v4, v3)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2, v1, v0 = match pl_deref t156 with
          | #is_CONS as c ->
              (let h157 = head_of_CONS c and v0 = tail_of_CONS c in
              let st, v2, v1 = match pl_deref h157 with
                | `Pair (v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
              (st, v2, v1, v0))
          | `V _ as v ->
              let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        (st, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)); (Ok, v4, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt
(* fast path, the first argument known from the index: [V4-V3,V2-V1|V0] *)
and p55_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p55_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V4-V3 *)
  let st, v4, v3 = match pl_deref ah with
    | `Pair (v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: [V2-V1|V0] *)
  let st, v2, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        (let h158 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h158 with
          | `Pair (v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V5 *)
  let v5 = a1 in
  (* arg 3: V6 *)
  let v6 = a2 in
  p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v0 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v4; v3 |]) :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0)) (fun alt -> Jit.unify a1 v5 (fun alt -> Jit.unify a2 v6 (fun alt -> flush_wakeups (fun alt -> p55_c2_body v4 v3 v2 v1 v0 v5 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c2_body v4 v3 v2 v1 v0 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v8 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) in 
  (* jit: V4==V2 => inline_test *)
      (if (plTermCompare (v4) (v2) = 0) then (fun alt ->
      (let kk154 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk153 = (fun alt ->
      (let kk152 = (fun alt ->
      (* jit: filter_dups(V0,V7,V6) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=[V4|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v4 v7) ctx alt then (match !pending_wakeups with [] -> kk152 alt | _ -> flush_wakeups kk152 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk153 alt | _ -> flush_wakeups kk153 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk153 = (fun alt ->
      (let kk152 = (fun alt ->
      (* jit: filter_dups(V0,V7,V6) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v7) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V8=[V4|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v4 v7) ctx alt then (match !pending_wakeups with [] -> kk152 alt | _ -> flush_wakeups kk152 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk153 alt | _ -> flush_wakeups kk153 alt) else plFail alt))), cp)))) in (* jit: V5=V9 => inline_unify *)
      (if pl_unify v5 v9 ctx alt then (match !pending_wakeups with [] -> kk154 alt | _ -> flush_wakeups kk154 alt) else plFail alt))) alt else plFail alt)

(* clause 3:  filter_dups([V2-V1|V0],V3,V4):-(!,V3=V5),filter_dups(V0,V5,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p55_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p55_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [V2-V1|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h160 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h160 with
          | `Pair (v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: V4 *)
  let v4 = a2 in
  p55_c3_body v2 v1 v0 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V2-V1|V0] *)
and p55_c3_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p55_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: V2-V1 *)
  let st, v2, v1 = match pl_deref ah with
    | `Pair (v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: V4 *)
  let v4 = a2 in
  p55_c3_body v2 v1 v0 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p55_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (Jit.cons ((pl_callable "-" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p55_c3_body v2 v1 v0 v3 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p55_c3_body v2 v1 v0 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk159 = (fun alt ->
      (* jit: filter_dups(V0,V5,V4) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk159 alt | _ -> flush_wakeups kk159 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk159 = (fun alt ->
      (* jit: filter_dups(V0,V5,V4) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v0) (v5) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk159 alt | _ -> flush_wakeups kk159 alt) else plFail alt))), cp)))


(* ==========================================================================
   user:filter_dups/2

   %% clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p8_c0 a0 a1 ctx cc alt

(* clause 0:  filter_dups(V1,V0):-filter_dups(V1,V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p8_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: filter_dups(V1,V0,[]) => direct_call(p55) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p55 (v1) (v0) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:goal_dupset_varbag/3

   %% clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p41 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p41_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p41_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varbag(V0,V1,V2):-varbag(V0,V2),make_key(V2,V4),keysort(V4,V3),filter_dups(V3,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p41_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p41_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p41_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p41_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p41_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: varbag(V0,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_key(V2,V4) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk115 = (fun alt ->
      (* jit: filter_dups(V3,V1) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: keysort(V4,V3) => positional(plSx__keysort_2) *)
      (if plSx__keysort_2 (v4) (v3) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk115 alt | _ -> flush_wakeups kk115 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:goal_dupset/2

   %% clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 ctx cc alt

(* clause 0:  goal_dupset(V1,V0):-goal_dupset_varbag(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p3_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: goal_dupset_varbag(V1,V0,V2) => direct_call(p41) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v1) (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:unify_p/1

   %% clause 0:  unify_p(V1=V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p35 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p35_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p35_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unify_p(V1=V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p35_c0_slow a0 ctx cc alt in
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt


(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p66 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p66_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p66_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p66_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p66_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p66_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p66_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p66_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p66_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V3,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v3 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v3 == pl_null then plFail alt else (fun alt ->
      (* jit: inv_2(V3,V2,V0) => direct_call(p43) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p43 (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p43 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p43_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p43_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p43_c1_k a0 a1 a2 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p43_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p43_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p43_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p43_c0_k a0 a1 a2 ctx cc alt | ">" -> p43_c1_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p43_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok116 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok116 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok116 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p43_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p43_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p43_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok117 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p43_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok117 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok117 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p43_c1_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p43_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p43_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p43_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p43_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V1) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:membership_flag/3

   %% clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!.
   %% clause 1:  membership_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  membership_flag(V0,V1,yes):-inv(V0,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: yes *)
  (match pl_deref a2 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then p20_c0_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); p20_c0_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "yes" : plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: inv(V0,V1) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)

(* clause 1:  membership_flag(V0,V1,no). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p20_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: no *)
  (match pl_deref a2 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "no" : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p44 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p44_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p44_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in  let ah = v3 and at = v2 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p44_c1_k a0 ah at a1 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p44_c0_k a0 a1 ctx cc alt)
  | #is_var -> p44_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p44_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p44_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p44_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p44_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p44_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p44_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p44_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok118 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok118 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok118 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p44_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let[@local] slow () = p44_c1_slow a0 a1 ctx cc alt in
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p44_c1_body v3 v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V3|V2] *)
and p44_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p44_c1_slow a0 a1 ctx cc alt in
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
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p44_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p44_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v0 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p44_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p44_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: compare(V4,V3,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v4 = fn__compare_3_oii ~me:k__compare_3 (v3) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: subsetv_2(V4,V3,V2,V0) => direct_call(p65) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p65 (v4) (v3) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p65 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p65_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p65_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p65_c1_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p65_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p65_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p65_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p65_c0_k a0 a1 a2 a3 ctx cc alt | ">" -> p65_c1_k a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p65_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok203 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c0_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok203 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok203 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p65_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p65_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv(V1,V2) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p65_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p65_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok204 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c1_body v0 v1 v2 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok204 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok204 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p65_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p65_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p65_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p65_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p65_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: subsetv([V0|V1],V2) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 ((Jit.cons v0 v1)) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:ground_flag/3

   %% clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!.
   %% clause 1:  ground_flag(V0,V1,no).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p67 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p67_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p67_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p67_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p67_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  ground_flag(V0,V1,yes):-varset(V0,V2),subsetv(V2,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p67_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: yes *)
  (match pl_deref a2 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then p67_c0_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); p67_c0_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Atom "yes" : plTerm) (fun alt -> flush_wakeups (fun alt -> p67_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p67_c0_body v0 v1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: varset(V0,V2) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subsetv(V2,V1) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v2) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  ground_flag(V0,V1,no). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p67_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p67_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: no *)
  (match pl_deref a2 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p67_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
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
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom "no" : plTerm); p9_c5_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "no" : plTerm); p9_c4_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "no" : plTerm); p9_c3_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "no" : plTerm); p9_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "no" : plTerm); p9_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "yes" : plTerm); p9_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "no" -> p9_c1_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c2_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c3_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c4_k a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c5_k a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)) alt) | "yes" -> p9_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  create_argument(yes,V0,V1,V2,V3,ground):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: yes *)
  let[@local] ok17 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: ground *)
  (match pl_deref a5 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then p9_c0_body v0 v1 v2 v3 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); p9_c0_body v0 v1 v2 v3 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok17 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok17 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: yes *)
and p9_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: ground *)
  (match pl_deref a5 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then p9_c0_body v0 v1 v2 v3 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); p9_c0_body v0 v1 v2 v3 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (`Atom "ground" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  create_argument(no,yes,no,yes,V0,uninit):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: no *)
  let[@local] ok21 () =
  (* arg 2: yes *)
  let[@local] ok20 () =
  (* arg 3: no *)
  let[@local] ok19 () =
  (* arg 4: yes *)
  let[@local] ok18 () =
  (* arg 5: V0 *)
  let v0 = a4 in
  (* arg 6: uninit *)
  (match pl_deref a5 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then p9_c1_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); p9_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a3 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok18 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok18 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a2 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok19 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok19 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok20 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok20 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok21 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok21 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: no *)
and p9_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: yes *)
  let[@local] ok24 () =
  (* arg 3: no *)
  let[@local] ok23 () =
  (* arg 4: yes *)
  let[@local] ok22 () =
  (* arg 5: V0 *)
  let v0 = a4 in
  (* arg 6: uninit *)
  (match pl_deref a5 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then p9_c1_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); p9_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a3 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok22 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok22 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a2 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok23 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok23 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok24 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok24 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  let[@local] slow () = p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: no *)
  let[@local] ok28 () =
  (* arg 2: yes *)
  let[@local] ok27 () =
  (* arg 3: no *)
  let[@local] ok26 () =
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: no *)
  let[@local] ok25 () =
  (* arg 6: uninit *)
  (match pl_deref a5 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then p9_c2_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); p9_c2_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a4 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok25 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok25 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a2 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok26 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok26 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok27 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok27 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok28 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok28 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: no *)
and p9_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: yes *)
  let[@local] ok31 () =
  (* arg 3: no *)
  let[@local] ok30 () =
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: no *)
  let[@local] ok29 () =
  (* arg 6: uninit *)
  (match pl_deref a5 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then p9_c2_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); p9_c2_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a4 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok29 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok29 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a2 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok30 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok30 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok31 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok31 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  let[@local] slow () = p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: no *)
  let[@local] ok35 () =
  (* arg 2: yes *)
  let[@local] ok34 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: no *)
  let[@local] ok33 () =
  (* arg 5: yes *)
  let[@local] ok32 () =
  (* arg 6: any *)
  (match pl_deref a5 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p9_c3_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p9_c3_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a4 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok32 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok32 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a3 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok33 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok33 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok34 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok34 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok35 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok35 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: no *)
and p9_c3_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: yes *)
  let[@local] ok38 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: no *)
  let[@local] ok37 () =
  (* arg 5: yes *)
  let[@local] ok36 () =
  (* arg 6: any *)
  (match pl_deref a5 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p9_c3_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p9_c3_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a4 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok36 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok36 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a3 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok37 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok37 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok38 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok38 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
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
  let[@local] slow () = p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: no *)
  let[@local] ok41 () =
  (* arg 2: yes *)
  let[@local] ok40 () =
  (* arg 3: yes *)
  let[@local] ok39 () =
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: any *)
  (match pl_deref a5 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p9_c4_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p9_c4_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a2 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok39 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok39 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok40 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok40 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok41 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok41 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: no *)
and p9_c4_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c4_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: yes *)
  let[@local] ok43 () =
  (* arg 3: yes *)
  let[@local] ok42 () =
  (* arg 4: V0 *)
  let v0 = a3 in
  (* arg 5: V1 *)
  let v1 = a4 in
  (* arg 6: any *)
  (match pl_deref a5 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p9_c4_body v0 v1 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p9_c4_body v0 v1 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a2 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok42 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok42 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "yes" || Stdlib.String.equal a "yes" then ok43 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "yes" : plTerm); ok43 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "no" : plTerm) (fun alt -> Jit.unify a1 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a2 (`Atom "yes" : plTerm) (fun alt -> Jit.unify a3 v0 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 (`Atom "any" : plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c4_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c4_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  create_argument(no,no,V0,V1,V2,any):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: no *)
  let[@local] ok45 () =
  (* arg 2: no *)
  let[@local] ok44 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: any *)
  (match pl_deref a5 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p9_c5_body v0 v1 v2 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p9_c5_body v0 v1 v2 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok44 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok44 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok45 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok45 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: no *)
and p9_c5_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p9_c5_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 2: no *)
  let[@local] ok46 () =
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: any *)
  (match pl_deref a5 with
   | `Atom a -> if a == "any" || Stdlib.String.equal a "any" then p9_c5_body v0 v1 v2 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "any" : plTerm); p9_c5_body v0 v1 v2 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Atom a -> if a == "no" || Stdlib.String.equal a "no" then ok46 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "no" : plTerm); ok46 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c5_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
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
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p37_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in let v5 = a5 in let v6 = a6 in let v7 = a7 in let v8 = a8 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
    | None -> p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)))

(* clause 0:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk106 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk106 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk106 alt else plFail alt) in general ()))

(* clause 1:  create_new_call(V0,V1,V2,V3,V4,V5,V6,V7,V8):-V0=<V1,!,arg(V0,V7,V16),arg(V0,V8,V15),ground_flag(V16,V2,V10),membership_flag(V16,V3,V11),membership_flag(V16,V4,V12),membership_flag(V16,V5,V13),membership_flag(V16,V6,V14),create_argument(V10,V11,V12,V13,V14,V15),V9 is V0+1,create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> flush_wakeups (fun alt -> p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v14 = plFreeVarWithID id and v13 = plFreeVarWithID (id + 1) and v12 = plFreeVarWithID (id + 2) and v11 = plFreeVarWithID (id + 3) and v10 = plFreeVarWithID (id + 4) in 
  (let kk107 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V7,V16) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v16 = fn__arg_3_iio ~me:k__arg_3 (v0) (v7) ctx alt in
      if v16 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V8,V15) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v15 = fn__arg_3_iio ~me:k__arg_3 (v0) (v8) ctx alt in
      if v15 == pl_null then plFail alt else (fun alt ->
      (* jit: ground_flag(V16,V2,V10) => direct_call(p67) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v16) (v2) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V3,V11) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v3) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V4,V12) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V5,V13) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v5) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V6,V14) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v6) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: create_argument(V10,V11,V12,V13,V14,V15) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V7,V16) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v16 = fn__arg_3_iio ~me:k__arg_3 (v0) (v7) ctx alt in
      if v16 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V8,V15) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v15 = fn__arg_3_iio ~me:k__arg_3 (v0) (v8) ctx alt in
      if v15 == pl_null then plFail alt else (fun alt ->
      (* jit: ground_flag(V16,V2,V10) => direct_call(p67) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p67 (v16) (v2) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V3,V11) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v3) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V4,V12) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V5,V13) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v5) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: membership_flag(V16,V6,V14) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v16) (v6) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: create_argument(V10,V11,V12,V13,V14,V15) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v10) (v11) (v12) (v13) (v14) (v15) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V9 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v9 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: create_new_call(V9,V1,V2,V3,V4,V5,V6,V7,V8) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v9) (v1) (v2) (v3) (v4) (v5) (v6) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk107 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk107 alt else plFail alt) in general ()))


(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p40 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p40_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p40_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p40_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p40_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p40_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p40_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p40_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p40_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p40_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p40_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok114 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok114 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok114 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p40_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p40_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p40_c1_slow a0 a1 a2 ctx cc alt in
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
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p40_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p40_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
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
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p40_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V2,V1,V0,V3) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p16_c1_k a0 ah at a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p16_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p16_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p16_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p16_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p16_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p16_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok60 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  (match pl_deref a3 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok60 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok60 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p16_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p16_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  (match pl_deref a3 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify_nil a3 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p16_c1_slow a0 a1 a2 a3 ctx cc alt in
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
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: compare(V5,V2,V1) => functional(fn__compare_3_oii) -- outputs: arg 1 let-bound *)
      (let v5 = fn__compare_3_oii ~me:k__compare_3 (v2) (v1) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: intersectv_3(V5,V2,V3,V1,V0,V4) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (Jit.bind_plain v (`Atom ">" : plTerm); p5_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "=" : plTerm); p5_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "<" : plTerm); p5_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt)
  | #is_var -> p5_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p5_c0_k a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p5_c1_k a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p5_c2_k a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: < *)
  let[@local] ok10 () =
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
  p5_c0_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "<" || Stdlib.String.equal a "<" then ok10 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "<" : plTerm); ok10 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: < *)
and p5_c0_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "<" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V1,V2,V3,V4) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v1) (v2) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: = *)
  let[@local] ok12 () =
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
        (let h11 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h11), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "=" || Stdlib.String.equal a "=" then ok12 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "=" : plTerm); ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: = *)
and p5_c1_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
        (let h13 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v0 h13), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "=" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv(V1,V3,V4) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: > *)
  let[@local] ok14 () =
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
  p5_c2_body v0 v1 v2 v3 v4 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == ">" || Stdlib.String.equal a ">" then ok14 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom ">" : plTerm); ok14 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: > *)
and p5_c2_k a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom ">" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: intersectv_2(V3,V0,V1,V4) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:filter_vars/4

   %% clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3.
   %% clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p39 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p39_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  filter_vars(V0,V1,V2,V3):-(V0=<0,V2=V4),!,V4=V3. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p39_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk109 = (fun alt ->
      (let kk108 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V2=V4 => inline_unify *)
      (if pl_unify v2 v4 ctx alt then (match !pending_wakeups with [] -> kk108 alt | _ -> flush_wakeups kk108 alt) else plFail alt))) in (* jit: V0=<0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk109 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk109 alt else plFail alt) in general ()))

(* clause 1:  filter_vars(V0,V1,V2,V3):-(V0>0,V2=V7),(!,V7=V6),(arg(V0,V1,V4),V6=V5),filter_vars_arg(V0,V1,V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v5 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v7 = plFreeVarWithID (id + 2) in 
  (let kk113 = (fun alt ->
      (let kk112 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk111 = (fun alt ->
      (* jit: arg(V0,V1,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v4 = fn__arg_3_iio ~me:k__arg_3 (v0) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk110 = (fun alt ->
      (* jit: filter_vars_arg(V0,V1,V4,V5,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk110 alt | _ -> flush_wakeups kk110 alt) else plFail alt))) alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk111 alt | _ -> flush_wakeups kk111 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk111 = (fun alt ->
      (* jit: arg(V0,V1,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v4 = fn__arg_3_iio ~me:k__arg_3 (v0) (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk110 = (fun alt ->
      (* jit: filter_vars_arg(V0,V1,V4,V5,V3) => direct_call(p68) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p68 (v0) (v1) (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V6=V5 => inline_unify *)
      (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk110 alt | _ -> flush_wakeups kk110 alt) else plFail alt))) alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk111 alt | _ -> flush_wakeups kk111 alt) else plFail alt))), cp)))) in (* jit: V2=V7 => inline_unify *)
      (if pl_unify v2 v7 ctx alt then (match !pending_wakeups with [] -> kk112 alt | _ -> flush_wakeups kk112 alt) else plFail alt))) in (* jit: V0>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk113 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk113 alt else plFail alt) in general ()))

(* ==========================================================================
   user:filter_vars_arg/5

   %% clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   %% clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p68 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p68_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p68_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p68_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p68_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  filter_vars_arg(V0,V1,V2,V3,V4):-(var(V2),V3=V9),(!,V9=V8),V8=[V2|V7],(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) in 
  (* jit: var(V2) => inline_test *)
      (if pl_is_var (v2) then (fun alt ->
      (let kk209 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk208 = (fun alt ->
      (let kk207 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o206 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk205 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk205 alt | _ -> flush_wakeups kk205 alt) else plFail alt))) alt)) in (* jit: V8=[V2|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v2 v7) ctx alt then (match !pending_wakeups with [] -> kk207 alt | _ -> flush_wakeups kk207 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk208 alt | _ -> flush_wakeups kk208 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk208 = (fun alt ->
      (let kk207 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o206 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk205 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk205 alt | _ -> flush_wakeups kk205 alt) else plFail alt))) alt)) in (* jit: V8=[V2|V7] => inline_unify *)
      (if pl_unify v8 (Jit.cons v2 v7) ctx alt then (match !pending_wakeups with [] -> kk207 alt | _ -> flush_wakeups kk207 alt) else plFail alt))) in (* jit: V9=V8 => inline_unify *)
      (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk208 alt | _ -> flush_wakeups kk208 alt) else plFail alt))), cp)))) in (* jit: V3=V9 => inline_unify *)
      (if pl_unify v3 v9 ctx alt then (match !pending_wakeups with [] -> kk209 alt | _ -> flush_wakeups kk209 alt) else plFail alt))) alt else plFail alt)

(* clause 1:  filter_vars_arg(V0,V1,V2,V3,V4):-(nonvar(V2),V3=V8),(!,V8=V7),(V5 is V0-1,V7=V6),filter_vars(V5,V1,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p68_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p68_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p68_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v6 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) in 
  (* jit: nonvar(V2) => inline_test *)
      (if pl_is_nonvar (v2) then (fun alt ->
      (let kk212 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk211 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o206 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk210 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt))) alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk211 alt | _ -> flush_wakeups kk211 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk211 = (fun alt ->
      (* jit: V5 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o206 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk210 = (fun alt ->
      (* jit: filter_vars(V5,V1,V6,V4) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v5) (v1) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt))) alt)) in (* jit: V8=V7 => inline_unify *)
      (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk211 alt | _ -> flush_wakeups kk211 alt) else plFail alt))), cp)))) in (* jit: V3=V8 => inline_unify *)
      (if pl_unify v3 v8 ctx alt then (match !pending_wakeups with [] -> kk212 alt | _ -> flush_wakeups kk212 alt) else plFail alt))) alt else plFail alt)


(* ==========================================================================
   user:filter_vars/3

   %% clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p10_c0 a0 a1 a2 ctx cc alt

(* clause 0:  filter_vars(V0,V1,V2):-filter_vars(V0,V1,V2,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p10_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: filter_vars(V0,V1,V2,[]) => direct_call(p39) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v0) (v1) (v2) (Jit.nil) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:var_args/2

   %% clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p42 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p42_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p42_c0 a0 a1 ctx cc alt

(* clause 0:  var_args(V1,V0):-functor(V1,V4,V3),filter_vars(V3,V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p42_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p42_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p42_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p42_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p42_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: functor(V1,V4,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v4, v3) = fn__functor_3_ioo ~me:k__functor_3 (v1) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (* jit: filter_vars(V3,V1,V2) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V2,V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r15 [| v2; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:call_p/1

   %% clause 0:  call_p(V0):- \+unify_p(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p49 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p49_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p49_c0 a0 ctx cc alt

(* clause 0:  call_p(V0):- \+unify_p(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p49_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p49_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p49_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p49_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p49_c0_body v0 (ctx:pl_context) cc alt =
  (let alt129 = alt in let alt = plPushAlt cc alt129 in let cut128 = alt in (* jit: unify_p(V0) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt129; plFail alt129) alt) alt else plFail alt))


(* ==========================================================================
   user:split_unify/3

   %% clause 0:  split_unify(V1=V0,V1,V0).
   %% clause 1:  split_unify(V1=V0,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p60 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p60_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=", 2) -> p60_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p60_c1 a0 a1 a2 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  split_unify(V1=V0,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p60_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 ((pl_callable "=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  split_unify(V1=V0,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p60_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p60_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p60_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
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
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p27_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V11),var(V9),nonvar(V11),varset(V11,V10),subsetv(V10,V4),!,set_command(add(V9),V4,V5),set_command(sub(V9),V6,V7),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> Jit.unify a11 v8 (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v10 = plFreeVarWithID id and v11 = plFreeVarWithID (id + 1) and v9 = plFreeVarWithID (id + 2) in 
  (* jit: split_unify(V0,V9,V11) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v9) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var(V9) => inline_test *)
      (if pl_is_var (v9) then (fun alt ->
      (* jit: nonvar(V11) => inline_test *)
      (if pl_is_nonvar (v11) then (fun alt ->
      (* jit: varset(V11,V10) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v11) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: subsetv(V10,V4) => direct_call(p44) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p44 (v10) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: set_command(add(V9),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V9),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: set_command(add(V9),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add" [| v9 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V9),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v9 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-split_unify(V0,V10,V14),var(V10),nonvar(V14),inv(V10,V5),!,diffv(V1,V7,V13),diffv(V13,V4,V12),set_command(add_set(V12),V5,V11),set_command(sub(V10),V11,V9),intersectv(V1,V7,V8),set_command(sub_set(V8),V9,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  (* arg 12: V7 *)
  match Jit.unify_sync v7 a11 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> Jit.unify a11 v7 (fun alt -> flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v8 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) and v11 = plFreeVarWithID (id + 2) and v12 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v14 = plFreeVarWithID (id + 5) and v10 = plFreeVarWithID (id + 6) in 
  (* jit: split_unify(V0,V10,V14) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v10) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var(V10) => inline_test *)
      (if pl_is_var (v10) then (fun alt ->
      (* jit: nonvar(V14) => inline_test *)
      (if pl_is_nonvar (v14) then (fun alt ->
      (* jit: inv(V10,V5) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v10) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: diffv(V1,V7,V13) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v7) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: diffv(V13,V4,V12) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v13) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(add_set(V12),V5,V11) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V10),V11,V9) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersectv(V1,V7,V8) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V8),V9,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: diffv(V1,V7,V13) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v1) (v7) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: diffv(V13,V4,V12) => direct_call(p45) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p45 (v13) (v4) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(add_set(V12),V5,V11) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v12 |]) :> plTerm)) (v5) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub(V10),V11,V9) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub" [| v10 |]) :> plTerm)) (v11) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersectv(V1,V7,V8) => direct_call(p40) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v1) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V8),V9,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v8 |]) :> plTerm)) (v9) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  update_goal(V0,V1,V2,V2,V3,V3,V4,V5,V6,V7,V8,V8):-split_unify(V0,V9,V10),var(V9),inv(V9,V4),!,set_command(add_set(V1),V4,V5),set_command(sub_set(V1),V6,V7),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 9 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> Jit.unify a11 v8 (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v10 = plFreeVarWithID id and v9 = plFreeVarWithID (id + 1) in 
  (* jit: split_unify(V0,V9,V10) => direct_call(p60) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p60 (v0) (v9) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var(V9) => inline_test *)
      (if pl_is_var (v9) then (fun alt ->
      (* jit: inv(V9,V4) => direct_call(p66) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p66 (v9) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: set_command(add_set(V1),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: set_command(add_set(V1),V4,V5) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "add_set" [| v1 |]) :> plTerm)) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V6,V7) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v6) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  update_goal(V0,V1,V2,V2,V3,V3,V4,V4,V5,V6,V7,V7):-unify_p(V0),!,set_command(sub_set(V1),V5,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V3 *)
  match Jit.unify_sync v3 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V5 *)
  let v5 = a8 in
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  (* arg 12: V7 *)
  match Jit.unify_sync v7 a11 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 v5 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> Jit.unify a11 v7 (fun alt -> flush_wakeups (fun alt -> p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c3_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (* jit: unify_p(V0) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: set_command(sub_set(V1),V5,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: set_command(sub_set(V1),V5,V6) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v5) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 4:  update_goal(V0,V1,V2,V3,V4,V5,V6,V6,V7,V8,V9,V9):-call_p(V0),!,goal_dupset(V0,V14),var_args(V0,V13),functor(V0,V11,V10),functor(V12,V11,V10),create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12),update_table(V11/V10,V12,V2,V3,V4,V5),set_command(sub_set(V1),V7,V8),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let[@local] slow () = p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ctx cc alt in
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
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  (* arg 11: V9 *)
  let v9 = a10 in
  (* arg 12: V9 *)
  match Jit.unify_sync v9 a11 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> Jit.unify a10 v9 (fun alt -> Jit.unify a11 v9 (fun alt -> flush_wakeups (fun alt -> p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c4_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v13 = plFreeVarWithID id and v14 = plFreeVarWithID (id + 1) in 
  (* jit: call_p(V0) => direct_call(p49) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: goal_dupset(V0,V14) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var_args(V0,V13) => direct_call(p42) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: functor(V0,V11,V10) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v11, v10) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (* jit: functor(V12,V11,V10) => functional(fn__functor_3_oii) -- outputs: arg 1 let-bound *)
      (let v12 = fn__functor_3_oii ~me:k__functor_3 (v11) (v10) ctx alt in
      (fun alt ->
      (* jit: create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 ((`Int (Z.of_int (1)) : plTerm)) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: update_table(V11/V10,V12,V2,V3,V4,V5) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V7,V8) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: goal_dupset(V0,V14) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v14) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: var_args(V0,V13) => direct_call(p42) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p42 (v0) (v13) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: functor(V0,V11,V10) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v11, v10) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v11 == pl_null then plFail alt else (fun alt ->
      (* jit: functor(V12,V11,V10) => functional(fn__functor_3_oii) -- outputs: arg 1 let-bound *)
      (let v12 = fn__functor_3_oii ~me:k__functor_3 (v11) (v10) ctx alt in
      (fun alt ->
      (* jit: create_new_call(1,V10,V6,V13,V14,V7,V9,V0,V12) => direct_call(p37) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 ((`Int (Z.of_int (1)) : plTerm)) (v10) (v6) (v13) (v14) (v7) (v9) (v0) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: update_table(V11/V10,V12,V2,V3,V4,V5) => direct_call(p28) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (((pl_callable "/" [| v11; v10 |]) :> plTerm)) (v12) (v2) (v3) (v4) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: set_command(sub_set(V1),V7,V8) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable "sub_set" [| v1 |]) :> plTerm)) (v7) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_conj/11

   %% clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4).
   %% clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p47 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt) in Jit.bind_plain v (`Atom "true" : plTerm); p47_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt)
  | #is_var -> p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p47_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  traverse_conj(true,V0,V0,V1,V1,V2,V2,V3,V3,V4,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: true *)
  let[@local] ok120 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V3 *)
  let v3 = a7 in
  (* arg 9: V3 *)
  match Jit.unify_sync v3 a8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 10: V4 *)
  let v4 = a9 in
  (* arg 11: V4 *)
  match Jit.unify_sync v4 a10 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then ok120 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); ok120 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: true *)
and p47_c0_k a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 6: V2 *)
  let v2 = a5 in
  (* arg 7: V2 *)
  match Jit.unify_sync v2 a6 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 8: V3 *)
  let v3 = a7 in
  (* arg 9: V3 *)
  match Jit.unify_sync v3 a8 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 10: V4 *)
  let v4 = a9 in
  (* arg 11: V4 *)
  match Jit.unify_sync v4 a10 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 (`Atom "true" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> Jit.unify a5 v2 (fun alt -> Jit.unify a6 v2 (fun alt -> Jit.unify a7 v3 (fun alt -> Jit.unify a8 v3 (fun alt -> Jit.unify a9 v4 (fun alt -> Jit.unify a10 v4 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_conj((V1,V0),V2,V3,V4,V5,V6,V7,V8,V9,V10,V11):-varset(V1,V17),update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18),unionv(V17,V18,V16),traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p47_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let[@local] slow () = p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt in
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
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
  p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p47_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 12 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v8 = plFreeVarWithID (id + 8) and v9 = plFreeVarWithID (id + 9) and v10 = plFreeVarWithID (id + 10) and v11 = plFreeVarWithID (id + 11) in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 v11 (fun alt -> flush_wakeups (fun alt -> p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p47_c1_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v16 = plFreeVarWithID id and v18 = plFreeVarWithID (id + 1) and v15 = plFreeVarWithID (id + 2) and v14 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v12 = plFreeVarWithID (id + 5) and v17 = plFreeVarWithID (id + 6) in 
  (* jit: varset(V1,V17) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v1) (v17) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: update_goal(V1,V17,V2,V12,V4,V13,V6,V14,V8,V15,V10,V18) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v1) (v17) (v2) (v12) (v4) (v13) (v6) (v14) (v8) (v15) (v10) (v18) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: unionv(V17,V18,V16) => direct_call(p30) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v17) (v18) (v16) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_conj(V0,V12,V3,V13,V5,V14,V7,V15,V9,V16,V11) => direct_call(p47) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v0) (v12) (v3) (v13) (v5) (v14) (v7) (v15) (v9) (v16) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_conj/6

   %% clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p26_c0 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  traverse_conj(V0,V1,V2,V3,V4,V5):-varset(V0,V11),functor(V0,V15,V14),table_command(get(V15/V14,V13),V2,V6),get_entry_modes(uninit,V0,V13,V9),get_entry_modes(ground,V0,V13,V7),traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v12 = plFreeVarWithID id and v10 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v7 = plFreeVarWithID (id + 3) and v9 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v13 = plFreeVarWithID (id + 6) and v11 = plFreeVarWithID (id + 7) in 
  (* jit: varset(V0,V11) => direct_call(p29) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v11) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: functor(V0,V15,V14) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v15, v14) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v15 == pl_null then plFail alt else (fun alt ->
      (* jit: table_command(get(V15/V14,V13),V2,V6) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v15; v14 |]) :> plTerm); v13 |]) :> plTerm)) (v2) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: get_entry_modes(uninit,V0,V13,V9) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 ((`Atom "uninit" : plTerm)) (v0) (v13) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: get_entry_modes(ground,V0,V13,V7) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 ((`Atom "ground" : plTerm)) (v0) (v13) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_conj(V1,V6,V3,V4,V5,V7,V8,V9,V10,V11,V12) => direct_call(p47) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p47 (v1) (v6) (v3) (v4) (v5) (v7) (v8) (v9) (v10) (v11) (v12) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_disj/6

   %% clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2).
   %% clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p17_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p17_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  traverse_disj(V0,fail,V1,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: fail *)
  let[@local] ok61 () =
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V2 *)
  match Jit.unify_sync v2 a5 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a1 with
   | `Atom a -> if a == "fail" || Stdlib.String.equal a "fail" then ok61 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "fail" : plTerm); ok61 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (`Atom "fail" : plTerm) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v2 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_disj(V0,(V2;V1),V3,V4,V5,V6):-traverse_conj(V0,V2,V3,V7,V5,V8),traverse_disj(V0,V1,V7,V4,V8,V6),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p17_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V2;V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 (";", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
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
  p17_c1_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> flush_wakeups (fun alt -> p17_c1_body v0 v2 v1 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v0 v2 v1 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v8 = plFreeVarWithID id and v7 = plFreeVarWithID (id + 1) in 
  (* jit: traverse_conj(V0,V2,V3,V7,V5,V8) => direct_call(p26) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v0) (v2) (v3) (v7) (v5) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_disj(V0,V1,V7,V4,V8,V6) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) (v1) (v7) (v4) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:traverse_strees/5

   %% clause 0:  traverse_strees([],V0,V0,V1,V1).
   %% clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p24_c0_k a0 a1 a2 a3 a4 ctx cc alt)
  | #is_var -> p24_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p24_c0_k a0 a1 a2 a3 a4 ctx cc alt
  | `Cons (ah, at) -> p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p24_c1_k a0 ah at a1 a2 a3 a4 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  traverse_strees([],V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok93 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok93 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok93 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p24_c0_k a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p24_c0_slow a0 a1 a2 a3 a4 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V1 *)
  match Jit.unify_sync v1 a4 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt

(* clause 1:  traverse_strees([V1|V0],V2,V3,V4,V5):-V1=stree(V13,(V11:-V12),V14,V8,V15),traverse_disj(V11,V12,V2,V9,V4,V10),traverse_strees(V8,V9,V6,V10,V7),traverse_strees(V0,V6,V3,V7,V5),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let[@local] slow () = p24_c1_slow a0 a1 a2 a3 a4 ctx cc alt in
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
  let id = Jit.fresh_ids 6 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v1 v0 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v1 v0 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v10 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) and v15 = plFreeVarWithID (id + 4) and v8 = plFreeVarWithID (id + 5) and v14 = plFreeVarWithID (id + 6) and v12 = plFreeVarWithID (id + 7) and v11 = plFreeVarWithID (id + 8) and v13 = plFreeVarWithID (id + 9) in 
  (let kk94 = (fun alt ->
      (* jit: traverse_disj(V11,V12,V2,V9,V4,V10) => direct_call(p17) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v11) (v12) (v2) (v9) (v4) (v10) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_strees(V8,V9,V6,V10,V7) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v8) (v9) (v6) (v10) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: traverse_strees(V0,V6,V3,V7,V5) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v6) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V1=stree(V13,(V11:-V12),V14,V8,V15) => inline_unify *)
      (if pl_unify v1 ((pl_callable "stree" [| v13; ((pl_callable ":-" [| v11; v12 |]) :> plTerm); v14; v8; v15 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk94 alt | _ -> flush_wakeups kk94 alt) else plFail alt))


(* ==========================================================================
   user:analyze_closure/3

   %% clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 a1 a2 ctx cc alt

(* clause 0:  analyze_closure(V0,V1,V2):-traverse_strees(V0,V1,V3,0,V4),analyze_closure(V0,V3,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p2_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in 
  (* jit: traverse_strees(V0,V1,V3,0,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v3) ((`Int (Z.of_int (0)) : plTerm)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: analyze_closure(V0,V3,V2,V4) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) (v3) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:analyze_closure/4

   %% clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!.
   %% clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p19_c1_slow a0 a1 a2 a3 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p19_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  analyze_closure(V0,V1,V1,V2):-V2=<0,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p19_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  p19_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk62 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V2=<0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk62 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk62 alt else plFail alt) in general ()))

(* clause 1:  analyze_closure(V0,V1,V2,V3):-V3>0,!,analyze_closure(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let kk63 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: analyze_closure(V0,V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: analyze_closure(V0,V1,V2) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (* jit: V3>0 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Z.of_int (0))) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk63 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk63 alt else plFail alt) in general ()))


(* ==========================================================================
   user:bottom/1

   %% clause 0:  bottom(unknown).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (Jit.bind_plain v (`Atom "unknown" : plTerm); p25_c0_k a0 ctx cc alt)
  | #is_var -> p25_c0 a0 ctx cc alt
  | `Atom s -> (match s with "unknown" -> p25_c0_k a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom(unknown). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p25_c0_slow a0 ctx cc alt in
  (* arg 1: unknown *)
  (match pl_deref a0 with
   | `Atom a -> if a == "unknown" || Stdlib.String.equal a "unknown" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "unknown" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: unknown *)
and p25_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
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
  match !pending_wakeups with _ :: _ -> p54_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      (let v0 = a0 in let v1 = a1 in let v2 = a2 in (match (try Some ((let c = Z.compare (Jit.int_of v0) (Jit.int_of v1) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p54_c1 a0 a1 a2 ctx cc alt
    | None -> p54_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p54_c1 a0 a1 a2 ctx cc alt) alt)))

(* clause 0:  bottom_call(V0,V1,V2):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p54_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p54_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk137 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk137 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk137 alt else plFail alt) in general ()))

(* clause 1:  bottom_call(V0,V1,V2):-V0=<V1,!,bottom(V4),arg(V0,V2,V4),V3 is V0+1,bottom_call(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p54_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p54_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p54_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p54_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p54_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let kk140 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: bottom(V4) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: arg(V0,V2,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo138 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if fo138 == pl_null then plFail alt else (let kk139 = (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: bottom_call(V3,V1,V2) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v4 fo138 ctx alt then (match !pending_wakeups with [] -> kk139 alt | _ -> flush_wakeups kk139 alt) else plFail alt)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: bottom(V4) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: arg(V0,V2,V4) => functional(fn__arg_3_iio) -- outputs: arg 3 unified *)
      (let fo138 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if fo138 == pl_null then plFail alt else (let kk139 = (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: bottom_call(V3,V1,V2) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 (v3) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) in (if pl_unify v4 fo138 ctx alt then (match !pending_wakeups with [] -> kk139 alt | _ -> flush_wakeups kk139 alt) else plFail alt)))) alt) alt else plFail alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk140 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk140 alt else plFail alt) in general ()))


(* ==========================================================================
   user:bottom_call/2

   %% clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p7_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  bottom_call(V2/V1,V0):-functor(V0,V2,V1),bottom_call(1,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p7_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V2/V1 *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("/", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "/" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk16 = (fun alt ->
      (* jit: bottom_call(1,V1,V0) => direct_call(p54) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p54 ((`Int (Z.of_int (1)) : plTerm)) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V0,V2,V1) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v0) (v2) (v1) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk16 alt | _ -> flush_wakeups kk16 alt) else plFail alt))


(* ==========================================================================
   user:init_goal/3

   %% clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true.
   %% clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p61 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p61_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p61_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p61_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  init_goal(V0,V1,V2):-call_p(V0),!,functor(V0,V5,V4),bottom_call(V5/V4,V3),table_command(get(V5/V4,V3),V1,V2),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p61_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p61_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: call_p(V0) => direct_call(p49) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p49 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: functor(V0,V5,V4) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v4) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: bottom_call(V5/V4,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: table_command(get(V5/V4,V3),V1,V2) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: functor(V0,V5,V4) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v4) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (* jit: bottom_call(V5/V4,V3) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "/" [| v5; v4 |]) :> plTerm)) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: table_command(get(V5/V4,V3),V1,V2) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| ((pl_callable "/" [| v5; v4 |]) :> plTerm); v3 |]) :> plTerm)) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)), cp)))) alt) alt else plFail alt)

(* clause 1:  init_goal(V0,V1,V1):-unify_p(V0),!,true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p61_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p61_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p61_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p61_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p61_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p61_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: unify_p(V0) => direct_call(p35) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)


(* ==========================================================================
   user:init_conj/3

   %% clause 0:  init_conj(true,V0,V0).
   %% clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt) in Jit.bind_plain v (`Atom "true" : plTerm); p4_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "true" -> p4_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p4_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_conj(true,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: true *)
  let[@local] ok9 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "true" || Stdlib.String.equal a "true" then ok9 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "true" : plTerm); ok9 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: true *)
and p4_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p4_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "true" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  init_conj((V1,V0),V2,V3):-init_goal(V1,V2,V4),init_conj(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p4_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: init_goal(V1,V2,V4) => direct_call(p61) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p61 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_conj(V0,V4,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:goal_dupset_varset/3

   %% clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 a1 a2 ctx cc alt

(* clause 0:  goal_dupset_varset(V0,V1,V2):-goal_dupset_varbag(V0,V1,V3),sort(V3,V2). *)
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
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: goal_dupset_varbag(V0,V1,V3) => direct_call(p41) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p41 (v0) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V3,V2) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r15 [| v3; v2 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:seal/1

   %% clause 0:  seal(leaf).
   %% clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 ctx cc (plPushAlt (fun alt -> p38_c1_slow a0 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p38_c1 a0 ctx cc alt) alt) in Jit.bind_plain v (`Atom "leaf" : plTerm); p38_c0_k a0 ctx cc alt)
  | #is_var -> p38_c0 a0 ctx cc (plPushAlt (fun alt -> p38_c1 a0 ctx cc alt) alt)
  | `Atom s -> (match s with "leaf" -> p38_c0_k a0 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("node", 4) -> p38_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  seal(leaf). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p38_c0_slow a0 ctx cc alt in
  (* arg 1: leaf *)
  (match pl_deref a0 with
   | `Atom a -> if a == "leaf" || Stdlib.String.equal a "leaf" then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "leaf" : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: leaf *)
and p38_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 (`Atom "leaf" : plTerm) (fun alt -> flush_wakeups cc alt) alt

(* clause 1:  seal(node(V0,V1,V2,V3)):-seal(V2),seal(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p38_c1_slow a0 ctx cc alt in
  (* arg 1: node(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("node", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "node" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p38_c1_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "node" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p38_c1_body v0 v1 v2 v3 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: seal(V2) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: seal(V3) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init_disj/3

   %% clause 0:  init_disj(fail,V0,V0).
   %% clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt) in Jit.bind_plain v (`Atom "fail" : plTerm); p13_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "fail" -> p13_c0_k a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p13_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  init_disj(fail,V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: fail *)
  let[@local] ok57 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "fail" || Stdlib.String.equal a "fail" then ok57 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "fail" : plTerm); ok57 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: fail *)
and p13_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p13_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Atom "fail" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  init_disj((V1;V0),V2,V3):-init_conj(V1,V2,V4),init_disj(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p13_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p13_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: init_conj(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_disj(V0,V4,V3) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:init_strees/3

   %% clause 0:  init_strees([],V0,V0).
   %% clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p56 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p56_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p56_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p56_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p56_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p56_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p56_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p56_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p56_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p56_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p56_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  init_strees([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p56_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok161 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok161 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok161 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p56_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p56_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p56_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  init_strees([V1|V0],V2,V3):-V1=stree(V10,(V11:-V7),V12,V5,V13),bottom_call(V10,V9),table_command(get(V10,V9),V2,V8),init_disj(V7,V8,V6),init_strees(V5,V6,V4),init_strees(V0,V4,V3),true. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p56_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p56_c1_slow a0 a1 a2 ctx cc alt in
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
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p56_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p56_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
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
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p56_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p56_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 10 in let v4 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v8 = plFreeVarWithID (id + 2) and v9 = plFreeVarWithID (id + 3) and v13 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) and v12 = plFreeVarWithID (id + 6) and v7 = plFreeVarWithID (id + 7) and v11 = plFreeVarWithID (id + 8) and v10 = plFreeVarWithID (id + 9) in 
  (let kk162 = (fun alt ->
      (* jit: bottom_call(V10,V9) => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v10) (v9) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: table_command(get(V10,V9),V2,V8) => direct_call(p63) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p63 (((pl_callable "get" [| v10; v9 |]) :> plTerm)) (v2) (v8) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_disj(V7,V8,V6) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v7) (v8) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_strees(V5,V6,V4) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v5) (v6) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: init_strees(V0,V4,V3) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v0) (v4) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V1=stree(V10,(V11:-V7),V12,V5,V13) => inline_unify *)
      (if pl_unify v1 ((pl_callable "stree" [| v10; ((pl_callable ":-" [| v11; v7 |]) :> plTerm); v12; v5; v13 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk162 alt | _ -> flush_wakeups kk162 alt) else plFail alt))


(* ==========================================================================
   user:analyze_strees/2

   %% clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p36_c0 a0 a1 ctx cc alt

(* clause 0:  analyze_strees(V1,V0):-init_strees(V1,V3,V2),seal(V2),analyze_closure(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p36_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p36_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c0_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in 
  (* jit: init_strees(V1,V3,V2) => direct_call(p56) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p56 (v1) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: seal(V2) => direct_call(p38) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: analyze_closure(V1,V2,V0) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[ ...
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]),true;fail),(main:-true),[],1),stree(qsort/3,(qsort(V4,V2,V3):-V4=[V7|V9],part(V9,V7,V5,V8),qsort(V8,V6,V3),qsort(V5,V2,[V7|V6]),true;V4=[],V3=V2,true;fail),(qsort(V10,V11,V12):-true),[],1),stree(part/4,(part(V13,V14,V15,V16):-'$cut_load'(V17),'$cut_part/4_1'(V13,V14,V15,V16,V17),true;fail),(part(V18,V19,V20,V21):-true),[ ... *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 47 in let v47 = plFreeVarWithID id and v46 = plFreeVarWithID (id + 1) and v45 = plFreeVarWithID (id + 2) and v44 = plFreeVarWithID (id + 3) and v43 = plFreeVarWithID (id + 4) and v42 = plFreeVarWithID (id + 5) and v37 = plFreeVarWithID (id + 6) and v40 = plFreeVarWithID (id + 7) and v38 = plFreeVarWithID (id + 8) and v41 = plFreeVarWithID (id + 9) and v39 = plFreeVarWithID (id + 10) and v36 = plFreeVarWithID (id + 11) and v35 = plFreeVarWithID (id + 12) and v34 = plFreeVarWithID (id + 13) and v33 = plFreeVarWithID (id + 14) and v32 = plFreeVarWithID (id + 15) and v31 = plFreeVarWithID (id + 16) and v30 = plFreeVarWithID (id + 17) and v29 = plFreeVarWithID (id + 18) and v25 = plFreeVarWithID (id + 19) and v28 = plFreeVarWithID (id + 20) and v27 = plFreeVarWithID (id + 21) and v22 = plFreeVarWithID (id + 22) and v23 = plFreeVarWithID (id + 23) and v26 = plFreeVarWithID (id + 24) and v24 = plFreeVarWithID (id + 25) and v21 = plFreeVarWithID (id + 26) and v20 = plFreeVarWithID (id + 27) and v19 = plFreeVarWithID (id + 28) and v18 = plFreeVarWithID (id + 29) and v17 = plFreeVarWithID (id + 30) and v16 = plFreeVarWithID (id + 31) and v15 = plFreeVarWithID (id + 32) and v14 = plFreeVarWithID (id + 33) and v13 = plFreeVarWithID (id + 34) and v12 = plFreeVarWithID (id + 35) and v11 = plFreeVarWithID (id + 36) and v10 = plFreeVarWithID (id + 37) and v6 = plFreeVarWithID (id + 38) and v8 = plFreeVarWithID (id + 39) and v5 = plFreeVarWithID (id + 40) and v9 = plFreeVarWithID (id + 41) and v7 = plFreeVarWithID (id + 42) and v3 = plFreeVarWithID (id + 43) and v2 = plFreeVarWithID (id + 44) and v4 = plFreeVarWithID (id + 45) and v48 = plFreeVarWithID (id + 46) in 
  (* jit: analyze_strees([stree(main/0,(main:-qsort([1,2],V48,[]), ... => direct_call(p36) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p36 ((Jit.cons ((pl_callable "stree" [| k51; ((pl_callable ":-" [| (`Atom "main" : plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "qsort" [| k52; v48; Jit.nil |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm); k53; Jit.nil; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k50; ((pl_callable ":-" [| ((pl_callable "qsort" [| v4; v2; v3 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; (Jit.cons v7 v9) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v9; v7; v5; v8 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v8; v6; v3 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v5; v2; (Jit.cons v7 v6) |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v4; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v3; v2 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "qsort" [| v10; v11; v12 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); Jit.nil; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) (Jit.cons ((pl_callable "stree" [| k47; ((pl_callable ":-" [| ((pl_callable "part" [| v13; v14; v15; v16 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "$cut_load" [| v17 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_part/4_1" [| v13; v14; v15; v16; v17 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "part" [| v18; v19; v20; v21 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k48; ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v24; v26; v23; v22; v27 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; (Jit.cons v28 v25) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v25; v26; v23; v22; v27; v28 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v24; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v23; Jit.nil |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=" [| v22; Jit.nil |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$cut_part/4_1" [| v29; v30; v31; v32; v33 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "stree" [| k49; ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v34; v35; v36; v39; v41; v38 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v36; (Jit.cons v38 v40) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "=<" [| v38; v35 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "$cut_shallow" [| v41 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v40; v39 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v39; (Jit.cons v38 v37) |]) :> plTerm); ((pl_callable "," [| ((pl_callable "part" [| v34; v35; v36; v37 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) |]) :> plTerm); (`Atom "fail" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable ":-" [| ((pl_callable "$fac_$cut_part/4_1/5_2" [| v42; v43; v44; v45; v46; v47 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm); Jit.nil; (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) Jit.nil); (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) Jit.nil); (`Int (Z.of_int (1)) : plTerm) |]) :> plTerm) Jit.nil)))) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p34 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p34_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 (ctx:pl_context) cc alt =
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
  match !pending_wakeups with _ :: _ -> p70_c0_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c1_slow a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2_slow a0 a1 a2 a3 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) in Jit.bind_plain v (`Atom "ground" : plTerm); p70_c1_k a0 a1 a2 a3 ctx cc alt)) alt) in Jit.bind_plain v (`Atom "uninit" : plTerm); p70_c0_k a0 a1 a2 a3 ctx cc alt)
  | #is_var -> p70_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "ground" -> p70_c1_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) | "uninit" -> p70_c0_k a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p70_c2 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p70_c2 a0 a1 a2 a3 ctx cc alt)
  | _ -> p70_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  lattice_modes_arg(uninit,V0,(uninit(V0),V1),V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p70_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: uninit *)
  let[@local] ok220 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: uninit(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x218, v1) ->
        (((match pl_deref x218 with
          | `Compound1 ("uninit", x219) ->
              (Jit.unify_sync v0 x219)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "uninit" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "uninit" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p70_c0_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "uninit" || Stdlib.String.equal a "uninit" then ok220 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "uninit" : plTerm); ok220 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: uninit *)
and p70_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p70_c0_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: uninit(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x221, v1) ->
        (((match pl_deref x221 with
          | `Compound1 ("uninit", x222) ->
              (Jit.unify_sync v0 x222)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "uninit" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "uninit" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p70_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "uninit" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "," [| ((pl_callable "uninit" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p70_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lattice_modes_arg(ground,V0,(ground(V0),V1),V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p70_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: ground *)
  let[@local] ok225 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: ground(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x223, v1) ->
        (((match pl_deref x223 with
          | `Compound1 ("ground", x224) ->
              (Jit.unify_sync v0 x224)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "ground" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "ground" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p70_c1_body v0 v1 ctx cc alt in
  (match pl_deref a0 with
   | `Atom a -> if a == "ground" || Stdlib.String.equal a "ground" then ok225 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Atom "ground" : plTerm); ok225 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: ground *)
and p70_c1_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p70_c1_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: ground(V0),V1 *)
  let st, v1 = match pl_deref a2 with
    | `Compound2 (",", x226, v1) ->
        (((match pl_deref x226 with
          | `Compound1 ("ground", x227) ->
              (Jit.unify_sync v0 x227)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "ground" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "ground" 1), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p70_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 (`Atom "ground" : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "," [| ((pl_callable "ground" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p70_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p70_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lattice_modes_arg(V0,V1,V2,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p70_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let[@local] slow () = p70_c2_slow a0 a1 a2 a3 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p70_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt


(* ==========================================================================
   user:lattice_modes_call/6

   %% clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!.
   %% clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6 is V0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p52 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p52_c0_slow a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p52_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p52_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p52_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  lattice_modes_call(V0,V1,V2,V3,V4,V4):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let[@local] slow () = p52_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt in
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
  p52_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p52_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p52_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk134 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V0>V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk134 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk134 alt else plFail alt) in general ()))

(* clause 1:  lattice_modes_call(V0,V1,V2,V3,V4,V5):-V0=<V1,!,arg(V0,V2,V8),arg(V0,V3,V9),lattice_modes_arg(V8,V9,V4,V7),V6 is V0+1,lattice_modes_call(V6,V1,V2,V3,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p52_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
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
  let id = Jit.fresh_ids 6 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v5 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p52_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p52_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk135 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V0,V2,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V3,V9) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v9 = fn__arg_3_iio ~me:k__arg_3 (v0) (v3) ctx alt in
      if v9 == pl_null then plFail alt else (fun alt ->
      (* jit: lattice_modes_arg(V8,V9,V4,V7) => direct_call(p70) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v8) (v9) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lattice_modes_call(V6,V1,V2,V3,V7,V5) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V0,V2,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v0) (v2) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V0,V3,V9) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v9 = fn__arg_3_iio ~me:k__arg_3 (v0) (v3) ctx alt in
      if v9 == pl_null then plFail alt else (fun alt ->
      (* jit: lattice_modes_arg(V8,V9,V4,V7) => direct_call(p70) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p70 (v8) (v9) (v4) (v7) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V6 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v6 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o81 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: lattice_modes_call(V6,V1,V2,V3,V7,V5) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 (v6) (v1) (v2) (v3) (v7) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)), cp)))) in (* jit: V0=<V1 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk135 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk135 alt else plFail alt) in general ()))


(* ==========================================================================
   user:lattice_modes_call/3

   %% clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p50 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p50_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p50_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("/", 2) -> p50_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  lattice_modes_call(V1/V0,V2,(V4:-V3)):-functor(V4,V1,V0),get(V2,V1/V0,V5),lattice_modes_call(1,V0,V5,V4,V3,true). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p50_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p50_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4:-V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 (":-", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t ":-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p50_c0_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p50_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable ":-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p50_c0_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p50_c0_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk130 = (fun alt ->
      (* jit: get(V2,V1/V0,V5) => direct_call(p31) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v2) (((pl_callable "/" [| v1; v0 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: lattice_modes_call(1,V0,V5,V4,V3,true) => direct_call(p52) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p52 ((`Int (Z.of_int (1)) : plTerm)) (v0) (v5) (v4) (v3) ((`Atom "true" : plTerm)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: functor(V4,V1,V0) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v4) (v1) (v0) (ctx_in m2 ctx) alt then (match !pending_wakeups with [] -> kk130 alt | _ -> flush_wakeups kk130 alt) else plFail alt))

let () = Jit.register "7c98525054be9684dcf8b2c1b730b9b4" (fun () ->
  let batch = "7c98525054be9684dcf8b2c1b730b9b4" in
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
