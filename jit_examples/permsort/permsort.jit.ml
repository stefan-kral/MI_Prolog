[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let r6 = Jit.find_ref "user" "same_length" 2
let r10 = Jit.find_ref "user" "freeze" 2
(* frozen([12,11,10,9,8,7,6,5,4,3,2,1]) *)
let k12 : plTerm = (`Compound1 ("frozen", (`List ((`Int (Z.of_int (12)) : plTerm), [(`Int (Z.of_int (11)) : plTerm); (`Int (Z.of_int (10)) : plTerm); (`Int (Z.of_int (9)) : plTerm); (`Int (Z.of_int (8)) : plTerm); (`Int (Z.of_int (7)) : plTerm); (`Int (Z.of_int (6)) : plTerm); (`Int (Z.of_int (5)) : plTerm); (`Int (Z.of_int (4)) : plTerm); (`Int (Z.of_int (3)) : plTerm); (`Int (Z.of_int (2)) : plTerm); (`Int (Z.of_int (1)) : plTerm)]) : plTerm)) : plTerm)



(* ==========================================================================
   user:sorted/1

   %% clause 0:  sorted([]).
   %% clause 1:  sorted([V0]).
   %% clause 2:  sorted([V2,V1|V0]):-V2=<V1,sorted([V1|V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 ctx cc (plPushAlt (fun alt -> p0_c2_slow a0 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v2 and at = (Jit.cons v1 v0) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c2_k a0 ah at ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = v0 and at = Jit.nil in Jit.bind_plain v (`Cons (ah, at) : plTerm); p0_c1_k a0 ah at ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p0_c0_k a0 ctx cc alt)
  | #is_var -> p0_c0 a0 ctx cc (plPushAlt (fun alt -> p0_c1 a0 ctx cc (plPushAlt (fun alt -> p0_c2 a0 ctx cc alt) alt)) alt)
  | `Nil _ -> p0_c0_k a0 ctx cc alt
  | `Cons (ah, at) -> p0_c1_k a0 ah at ctx cc (plPushAlt (fun alt -> p0_c2_k a0 ah at ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p0_c1_k a0 ah at ctx cc (plPushAlt (fun alt -> p0_c2_k a0 ah at ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p0_c1_k a0 ah at ctx cc (plPushAlt (fun alt -> p0_c2_k a0 ah at ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  sorted([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 ctx cc alt in
  (* arg 1: [] *)
  (match pl_deref a0 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p0_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  sorted([V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c1_slow a0 ctx cc alt in
  (* arg 1: [V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t1 = tail_of_CONS c in
        ((Jit.match_nil t1), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V0] *)
and p0_c1_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p0_c1_slow a0 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [] *)
  (match pl_deref at with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (Jit.cons v0 Jit.nil) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  sorted([V2,V1|V0]):-V2=<V1,sorted([V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c2_slow a0 ctx cc alt in
  (* arg 1: [V2,V1|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t4 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t4 with
          | #is_CONS as c ->
              let v1 = head_of_CONS c and v0 = tail_of_CONS c in
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 v0)); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c2_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2,V1|V0] *)
and p0_c2_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p0_c2_slow a0 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1|V0] *)
  let st, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p0_c2_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v1 v0)) alt
  then flush_wakeups (fun alt -> p0_c2_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p0_c2_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let kk3 = (fun alt ->
      (* jit: sorted([V1|V0]) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 ((Jit.cons v1 v0)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V2=<V1 => inline_compare(int_fast_path) *)
      (match Jit.z_le (Jit.int_of v2) (Jit.int_of v1) with
 | true -> kk3 alt | false -> plFail alt
 | exception Jit.Not_int -> (if Jit.cmp_leaves k__Arith_LEQ_2 (<=) v2 v1 then kk3 alt else plFail alt)))


(* ==========================================================================
   user:sel/3

   %% clause 0:  sel(V0,[V0|V1],V1).
   %% clause 1:  sel(V0,[V2|V1],[V2|V3]):-sel(V0,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  sel(V0,[V0|V1],V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V0|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h7 = head_of_CONS c and v1 = tail_of_CONS c in
        ((Jit.unify_sync v0 h7), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked v (Jit.cons v0 v1), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (Jit.cons v0 v1) alt
     && Jit.unify_b a2 v1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  sel(V0,[V2|V1],[V2|V3]):-sel(V0,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [V2|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v2 h8), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked v (Jit.cons v2 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  if Jit.unify_b a0 v0 alt
     && Jit.unify_b a1 (Jit.cons v2 v1) alt
     && Jit.unify_b a2 (Jit.cons v2 v3) alt
  then flush_wakeups (fun alt -> p3_c1_body v0 v2 v1 v3 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (* jit: sel(V0,V1,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:perm/2

   %% clause 0:  perm([],[]).
   %% clause 1:  perm(V2,[V1|V0]):-sel(V1,V2,V3),perm(V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc alt) alt) in Jit.bind_plain v Jit.nil; p1_c0_k a0 a1 ctx cc alt)
  | #is_var -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p1_c0_k a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc alt) alt)
  | _ -> p1_c1 a0 a1 ctx cc alt

(* clause 0:  perm([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok5 () =
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok5 ()
   | `V _ as v -> Jit.bind_plain v plNIL; ok5 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p1_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p1_c0_slow a0 a1 ctx cc alt in
  (* arg 2: [] *)
  (match pl_deref a1 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
     && Jit.unify_nil_b a1 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  perm(V2,[V1|V0]):-sel(V1,V2,V3),perm(V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c1_slow a0 a1 ctx cc alt in
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 v2 alt
     && Jit.unify_b a1 (Jit.cons v1 v0) alt
  then flush_wakeups (fun alt -> p1_c1_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p1_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (* jit: sel(V1,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: perm(V3,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v3) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:fsorted/1

   %% clause 0:  fsorted([]).
   %% clause 1:  fsorted([V0]).
   %% clause 2:  fsorted([V2,V1|V0]):-freeze(V2,freeze(V1,V2=<V1)),fsorted([V1|V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 ctx cc (plPushAlt (fun alt -> p4_c2_slow a0 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = v2 and at = (Jit.cons v1 v0) in Jit.bind_plain v (`Cons (ah, at) : plTerm); p4_c2_k a0 ah at ctx cc alt)) alt) in let v0 = plFreshVar () in  let ah = v0 and at = Jit.nil in Jit.bind_plain v (`Cons (ah, at) : plTerm); p4_c1_k a0 ah at ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p4_c0_k a0 ctx cc alt)
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc (plPushAlt (fun alt -> p4_c2 a0 ctx cc alt) alt)) alt)
  | `Nil _ -> p4_c0_k a0 ctx cc alt
  | `Cons (ah, at) -> p4_c1_k a0 ah at ctx cc (plPushAlt (fun alt -> p4_c2_k a0 ah at ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p4_c1_k a0 ah at ctx cc (plPushAlt (fun alt -> p4_c2_k a0 ah at ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p4_c1_k a0 ah at ctx cc (plPushAlt (fun alt -> p4_c2_k a0 ah at ctx cc alt) alt))
  | _ -> plFail alt

(* clause 0:  fsorted([]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 ctx cc alt in
  (* arg 1: [] *)
  (match pl_deref a0 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p4_c0_k a0 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_nil_b a0 alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 1:  fsorted([V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 ctx cc alt in
  (* arg 1: [V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t9 = tail_of_CONS c in
        ((Jit.match_nil t9), v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain v (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* fast path, the first argument known from the index: [V0] *)
and p4_c1_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p4_c1_slow a0 ctx cc alt in
  (* arg 1, head: V0 *)
  let v0 = ah in
  (* arg 1, tail: [] *)
  (match pl_deref at with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain v plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  if Jit.unify_b a0 (Jit.cons v0 Jit.nil) alt
  then flush_wakeups cc alt
  else plFail alt

(* clause 2:  fsorted([V2,V1|V0]):-freeze(V2,freeze(V1,V2=<V1)),fsorted([V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c2_slow a0 ctx cc alt in
  (* arg 1: [V2,V1|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t11 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t11 with
          | #is_CONS as c ->
              let v1 = head_of_CONS c and v0 = tail_of_CONS c in
              (Ok, v1, v0)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain v (Jit.cons v2 (Jit.cons v1 v0)); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c2_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2,V1|V0] *)
and p4_c2_k a0 ah at (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p4_c2_slow a0 ctx cc alt in
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: [V1|V0] *)
  let st, v1, v0 = match pl_deref at with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain v (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c2_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in 
  if Jit.unify_b a0 (Jit.cons v2 (Jit.cons v1 v0)) alt
  then flush_wakeups (fun alt -> p4_c2_body v2 v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p4_c2_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: freeze(V2,freeze(V1,V2=<V1)) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r10 [| v2; ((pl_callable "freeze" [| v1; ((pl_callable "=<" [| v2; v1 |]) :> plTerm) |]) :> plTerm) |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: fsorted([V1|V0]) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 ((Jit.cons v1 v0)) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(naive(V1),V0):-perm(V1,V0),sorted(V0).
   %% clause 1:  benchmark(frozen(V1),V0):-same_length(V1,V0),fsorted(V0),perm(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("frozen", 1) -> p2_c1 a0 a1 ctx cc alt | ("naive", 1) -> p2_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  benchmark(naive(V1),V0):-perm(V1,V0),sorted(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 ctx cc alt in
  (* arg 1: naive(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("naive", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "naive" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "naive" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p2_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "naive" [| v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p2_c0_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: perm(V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sorted(V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  benchmark(frozen(V1),V0):-same_length(V1,V0),fsorted(V0),perm(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 ctx cc alt in
  (* arg 1: frozen(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("frozen", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain v ((pl_callable "frozen" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "frozen" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p2_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  if Jit.unify_b a0 ((pl_callable "frozen" [| v1 |]) :> plTerm) alt
     && Jit.unify_b a1 v0 alt
  then flush_wakeups (fun alt -> p2_c1_body v1 v0 ctx cc alt) alt
  else plFail alt
(* body (head variables bound by either path) *)
and p2_c1_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: same_length(V1,V0) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r6 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: fsorted(V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: perm(V1,V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(frozen([12,11,10,9,8,7,6,5,4,3,2,1])).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("frozen", 1) -> p5_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(frozen([12,11,10,9,8,7,6,5,4,3,2,1])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 ctx cc alt in
  (* arg 1: frozen([12,11,10,9,8,7,6,5,4,3,2,1]) *)
  match Jit.match_ground a0 k12 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  if Jit.unify_b a0 k12 alt
  then flush_wakeups cc alt
  else plFail alt

let () = Jit.register "10536398ddac3d9847cb3aefafecd791" (fun () ->
  let batch = "10536398ddac3d9847cb3aefafecd791" in
  Jit.install batch "user" "sorted" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "perm" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "sel" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "fsorted" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
