[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let o2 = Jit.op2 "+"
let r13 = Jit.find_ref "user" "name" 2
let r14 = Jit.find_ref "user" "append" 3
(* ['A'] *)
let k30 : plTerm = (`List ((`Atom "A" : plTerm), []) : plTerm)
let r36 = Jit.find_ref "user" "sort" 2
(* !,fail *)
let k54 : plTerm = (`Compound2 (",", (`Atom "!" : plTerm), (`Atom "fail" : plTerm)) : plTerm)



(* ==========================================================================
   user:split_vars/4

   %% clause 0:  split_vars([],V0,[],[]).
   %% clause 1:  split_vars([V1|V0],V2,[V1|V3],V4):-V1@<V2,!,split_vars(V0,V2,V3,V4).
   %% clause 2:  split_vars([V1|V0],V2,V3,V4):-V1==V2,!,split_vars(V0,V2,V3,V4).
   %% clause 3:  split_vars([V1|V0],V2,V3,[V1|V4]):-V1@>V2,!,split_vars(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p24_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p24_c1_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3_k a0 ah at a1 a2 a3 ctx cc alt) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p24_c1_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3_k a0 ah at a1 a2 a3 ctx cc alt) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p24_c1_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2_k a0 ah at a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3_k a0 ah at a1 a2 a3 ctx cc alt) alt)) alt))
  | _ -> plFail alt

(* clause 0:  split_vars([],V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p24_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  split_vars([V1|V0],V2,[V1|V3],V4):-V1@<V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h37 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h37), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V4 *)
  let v4 = a3 in
  p24_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p24_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h38 = head_of_CONS c and v3 = tail_of_CONS c in
        ((Jit.unify_sync v1 h38), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V4 *)
  let v4 = a3 in
  p24_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: V1@<V2 => inline_test *)
      (if (plTermCompare (v1) (v2) < 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: split_vars(V0,V2,V3,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: split_vars(V0,V2,V3,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 2:  split_vars([V1|V0],V2,V3,V4):-V1==V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p24_c2_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p24_c2_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  p24_c2_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p24_c2_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c2_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: V1==V2 => inline_test *)
      (if (plTermCompare (v1) (v2) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: split_vars(V0,V2,V3,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: split_vars(V0,V2,V3,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 3:  split_vars([V1|V0],V2,V3,[V1|V4]):-V1@>V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h39 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h39), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p24_c3_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p24_c3_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h40 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h40), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p24_c3_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p24_c3_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c3_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (* jit: V1@>V2 => inline_test *)
      (if (plTermCompare (v1) (v2) > 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: split_vars(V0,V2,V3,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: split_vars(V0,V2,V3,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)


(* ==========================================================================
   user:sort_vars/3

   %% clause 0:  sort_vars([],V0,V0).
   %% clause 1:  sort_vars([V1|V0],V2,V3):-split_vars(V0,V1,V6,V4),sort_vars(V6,V2,[V1|V5]),sort_vars(V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p3_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p3_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  sort_vars([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p3_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  sort_vars([V1|V0],V2,V3):-split_vars(V0,V1,V6,V4),sort_vars(V6,V2,[V1|V5]),sort_vars(V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p3_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in 
  (* jit: split_vars(V0,V1,V6,V4) => direct_call(p24) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort_vars(V6,V2,[V1|V5]) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v2) ((Jit.cons v1 v5)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort_vars(V4,V5,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:sort_vars/2

   %% clause 0:  sort_vars(V1,V0):-sort_vars(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p12_c0 a0 a1 ctx cc alt

(* clause 0:  sort_vars(V1,V0):-sort_vars(V1,V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p12_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: sort_vars(V1,V0,[]) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersect_sorted_vars/3

   %% clause 0:  intersect_sorted_vars([],V0,[]):-!.
   %% clause 1:  intersect_sorted_vars(V0,[],[]).
   %% clause 2:  intersect_sorted_vars([V1|V0],[V3|V2],[V1|V4]):-V1==V3,!,intersect_sorted_vars(V0,V2,V4).
   %% clause 3:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@<V3,!,intersect_sorted_vars(V0,[V3|V2],V4).
   %% clause 4:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@>V3,!,intersect_sorted_vars([V1|V0],V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p6_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Cons (ah, at) -> p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4_k a0 ah at a1 a2 ctx cc alt) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4_k a0 ah at a1 a2 ctx cc alt) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4_k a0 ah at a1 a2 ctx cc alt) alt)) alt)) alt))
  | _ -> p6_c1 a0 a1 a2 ctx cc alt

(* clause 0:  intersect_sorted_vars([],V0,[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v0 ctx cc alt
(* fast path, the first argument known from the index: [] *)
and p6_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  intersect_sorted_vars(V0,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 2:  intersect_sorted_vars([V1|V0],[V3|V2],[V1|V4]):-V1==V3,!,intersect_sorted_vars(V0,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [V1|V4] *)
  let st, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h8 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h8), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c2_body v1 v0 v3 v2 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p6_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [V1|V4] *)
  let st, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h9 = head_of_CONS c and v4 = tail_of_CONS c in
        ((Jit.unify_sync v1 h9), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c2_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p6_c2_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c2_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (* jit: V1==V3 => inline_test *)
      (if (plTermCompare (v1) (v3) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: intersect_sorted_vars(V0,V2,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: intersect_sorted_vars(V0,V2,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 3:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@<V3,!,intersect_sorted_vars(V0,[V3|V2],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c3_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  p6_c3_body v1 v0 v3 v2 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p6_c3_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p6_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  p6_c3_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p6_c3_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c3_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (* jit: V1@<V3 => inline_test *)
      (if (plTermCompare (v1) (v3) < 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: intersect_sorted_vars(V0,[V3|V2],V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: intersect_sorted_vars(V0,[V3|V2],V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 4:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@>V3,!,intersect_sorted_vars([V1|V0],V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c4_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p6_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  p6_c4_body v1 v0 v3 v2 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p6_c4_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p6_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [V3|V2] *)
  let st, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  p6_c4_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v3 v2) (fun alt -> Jit.unify a2 v4 (fun alt -> flush_wakeups (fun alt -> p6_c4_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c4_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (* jit: V1@>V3 => inline_test *)
      (if (plTermCompare (v1) (v3) > 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: intersect_sorted_vars([V1|V0],V2,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: intersect_sorted_vars([V1|V0],V2,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)


(* ==========================================================================
   user:intersect_vars/3

   %% clause 0:  intersect_vars(V0,V1,V2):-sort_vars(V0,V3),sort_vars(V1,V4),intersect_sorted_vars(V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p0_c0 a0 a1 a2 ctx cc alt

(* clause 0:  intersect_vars(V0,V1,V2):-sort_vars(V0,V3),sort_vars(V1,V4),intersect_sorted_vars(V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (* jit: sort_vars(V0,V3) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort_vars(V1,V4) => direct_call(p12) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersect_sorted_vars(V3,V4,V2) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p19_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let kk33 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk32 = (fun alt ->
      (* jit: V3=[V0|V2] => inline_unify *)
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk32 alt | _ -> flush_wakeups kk32 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk32 = (fun alt ->
      (* jit: V3=[V0|V2] => inline_unify *)
      (if pl_unify v3 (Jit.cons v0 v2) ctx alt then cc alt else plFail alt)) in (* jit: V4=V3 => inline_unify *)
      (if pl_unify v4 v3 ctx alt then (match !pending_wakeups with [] -> kk32 alt | _ -> flush_wakeups kk32 alt) else plFail alt))), cp)))) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk33 alt | _ -> flush_wakeups kk33 alt) else plFail alt))) alt else plFail alt)

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p19_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: nonvar(V0) => inline_test *)
      (if pl_is_nonvar (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: functor(V0,V5,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (let kk34 = (fun alt ->
      (* jit: varbag(V0,1,V3,V4,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk34 alt | _ -> flush_wakeups kk34 alt) else plFail alt))) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: functor(V0,V5,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v5, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v5 == pl_null then plFail alt else (fun alt ->
      (let kk34 = (fun alt ->
      (* jit: varbag(V0,1,V3,V4,V2) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) ((`Int (Z.of_int (1)) : plTerm)) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V1=V4 => inline_unify *)
      (if pl_unify v1 v4 ctx alt then (match !pending_wakeups with [] -> kk34 alt | _ -> flush_wakeups kk34 alt) else plFail alt))) alt)), cp)))) alt else plFail alt)

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5 is V1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p15_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V5=V4 => inline_unify *)
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (* jit: V3=V5 => inline_unify *)
      (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk19 alt | _ -> flush_wakeups kk19 alt) else plFail alt))) in (* jit: V1>V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk20 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk20 alt else plFail alt) in general ()))

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5 is V1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p15_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let kk25 = (fun alt ->
      (let kk24 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk23 = (fun alt ->
      (* jit: arg(V1,V0,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v1) (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk22 = (fun alt ->
      (* jit: varbag(V8,V9,V7) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk21 = (fun alt ->
      (* jit: varbag(V0,V5,V2,V6,V4) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk21 alt | _ -> flush_wakeups kk21 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk23 alt | _ -> flush_wakeups kk23 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk23 = (fun alt ->
      (* jit: arg(V1,V0,V8) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v8 = fn__arg_3_iio ~me:k__arg_3 (v1) (v0) ctx alt in
      if v8 == pl_null then plFail alt else (fun alt ->
      (let kk22 = (fun alt ->
      (* jit: varbag(V8,V9,V7) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V1+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v1) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (let kk21 = (fun alt ->
      (* jit: varbag(V0,V5,V2,V6,V4) => direct_call(p15) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V7=V6 => inline_unify *)
      (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk21 alt | _ -> flush_wakeups kk21 alt) else plFail alt))) alt)) alt) alt else plFail alt)) in (* jit: V10=V9 => inline_unify *)
      (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk22 alt | _ -> flush_wakeups kk22 alt) else plFail alt))) alt)) in (* jit: V11=V10 => inline_unify *)
      (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk23 alt | _ -> flush_wakeups kk23 alt) else plFail alt))), cp)))) in (* jit: V3=V11 => inline_unify *)
      (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk24 alt | _ -> flush_wakeups kk24 alt) else plFail alt))) in (* jit: V1=<V2 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk25 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v2) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v1) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk25 alt else plFail alt) in general ()))


(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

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
  (* jit: varbag(V1,V0,[]) => direct_call(p19) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v0) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:is_disj/2

   %% clause 0:  is_disj((V2->V1;V0),(V2,!,V1;V0)):-!.
   %% clause 1:  is_disj((V1;V0),(V1;V0)).
   %% clause 2:  is_disj(not(V0),(V0,!,fail;true)).
   %% clause 3:  is_disj(\+V0,(V0,!,fail;true)).
   %% clause 4:  is_disj(V1\=V0,(V1=V0,!,fail;true)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc alt) alt) | ("\\+", 1) -> p27_c3 a0 a1 ctx cc alt | ("\\=", 2) -> p27_c4 a0 a1 ctx cc alt | ("not", 1) -> p27_c2 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_disj((V2->V1;V0),(V2,!,V1;V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2->V1;V0 *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", x42, v0) ->
        (let st, v2, v1 = match pl_deref x42 with
          | `Compound2 ("->", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "->" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| ((pl_callable "->" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V2,!,V1;V0 *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x43, x48) ->
        (let st = match pl_deref x43 with
          | `Compound2 (",", x44, x45) ->
              (match Jit.unify_sync v2 x44 with (Fail | Slow) as st -> st | Ok ->
              match pl_deref x45 with
                | `Compound2 (",", x46, x47) ->
                    (match Jit.match_atomic x46 (`Atom "!" : plTerm) with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v1 x47)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "," [| (`Atom "!" : plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "," 2)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v2; ((pl_callable "," [| (`Atom "!" : plTerm); v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x48)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| (`Atom "!" : plTerm); v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 ctx cc alt | Ok ->
  p27_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| ((pl_callable "->" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| (`Atom "!" : plTerm); v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  is_disj((V1;V0),(V1;V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1;V0 *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x49, x50) ->
        (match Jit.unify_sync v1 x49 with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 x50)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 2:  is_disj(not(V0),(V0,!,fail;true)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: not(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("not", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0,!,fail;true *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x51, x55) ->
        (let st = match pl_deref x51 with
          | `Compound2 (",", x52, x53) ->
              (match Jit.unify_sync v0 x52 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_ground x53 k54)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v0; k54 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atomic x55 (`Atom "true" : plTerm))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v0; k54 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k54 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 3:  is_disj(\+V0,(V0,!,fail;true)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: \+V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("\\+", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "\\+" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "\\+" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0,!,fail;true *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x56, x59) ->
        (let st = match pl_deref x56 with
          | `Compound2 (",", x57, x58) ->
              (match Jit.unify_sync v0 x57 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_ground x58 k54)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| v0; k54 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atomic x59 (`Atom "true" : plTerm))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| v0; k54 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c3_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\+" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k54 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 4:  is_disj(V1\=V0,(V1=V0,!,fail;true)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1\=V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("\\=", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "\\=" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "\\=" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V1=V0,!,fail;true *)
  let st = match pl_deref a1 with
    | `Compound2 (";", x60, x65) ->
        (let st = match pl_deref x60 with
          | `Compound2 (",", x61, x64) ->
              (let st = match pl_deref x61 with
                | `Compound2 ("=", x62, x63) ->
                    (match Jit.unify_sync v1 x62 with (Fail | Slow) as st -> st | Ok ->
                    Jit.unify_sync v0 x63)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Jit.match_ground x64 k54)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k54 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "," 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.match_atomic x65 (`Atom "true" : plTerm))
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k54 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t ";" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p27_c4_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "\\=" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k54 |]) :> plTerm); (`Atom "true" : plTerm) |]) :> plTerm) (fun alt -> flush_wakeups cc alt) alt) alt


(* ==========================================================================
   user:extract_disj/7

   %% clause 0:  extract_disj((V1,V0),(V3,V2),V4,V5,V6,V7,V8):-extract_disj(V1,V3,V4,V9,V6,V7,V10),extract_disj(V0,V2,V9,V5,V6,V10,V8).
   %% clause 1:  extract_disj(V0,V1,V2,V3,V4,V5,V6):-is_disj(V0,V7),!,V2=[disj(V7,V5,V1,V4)|V3],V6 is V5+1.
   %% clause 2:  extract_disj(V0,V0,V1,V1,V2,V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt) | _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt))
  | _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  extract_disj((V1,V0),(V3,V2),V4,V5,V6,V7,V8):-extract_disj(V1,V3,V4,V9,V6,V7,V10),extract_disj(V0,V2,V9,V5,V6,V10,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V1,V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (",", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: V3,V2 *)
  let st, v3, v2 = match pl_deref a1 with
    | `Compound2 (",", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "," [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "," 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V4 *)
  let v4 = a2 in
  (* arg 4: V5 *)
  let v5 = a3 in
  (* arg 5: V6 *)
  let v6 = a4 in
  (* arg 6: V7 *)
  let v7 = a5 in
  (* arg 7: V8 *)
  let v8 = a6 in
  p2_c0_body v1 v0 v3 v2 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "," [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 v4 (fun alt -> Jit.unify a3 v5 (fun alt -> Jit.unify a4 v6 (fun alt -> Jit.unify a5 v7 (fun alt -> Jit.unify a6 v8 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v1 v0 v3 v2 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 v3 v2 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in 
  (* jit: extract_disj(V1,V3,V4,V9,V6,V7,V10) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v3) (v4) (v9) (v6) (v7) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: extract_disj(V0,V2,V9,V5,V6,V10,V8) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v9) (v5) (v6) (v10) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  extract_disj(V0,V1,V2,V3,V4,V5,V6):-is_disj(V0,V7),!,V2=[disj(V7,V5,V1,V4)|V3],V6 is V5+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (* jit: is_disj(V0,V7) => direct_call(p27) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v0) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk3 = (fun alt ->
      (* jit: V6 is V5+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (* jit: V2=[disj(V7,V5,V1,V4)|V3] => inline_unify *)
      (if pl_unify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) ctx alt then (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk3 = (fun alt ->
      (* jit: V6 is V5+1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v5) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (* jit: V2=[disj(V7,V5,V1,V4)|V3] => inline_unify *)
      (if pl_unify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) ctx alt then (match !pending_wakeups with [] -> kk3 alt | _ -> flush_wakeups kk3 alt) else plFail alt))), cp)))) alt) alt else plFail alt)

(* clause 2:  extract_disj(V0,V0,V1,V1,V2,V3,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V3 *)
  match Jit.unify_sync v3 a6 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v3 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt) alt) alt) alt


(* ==========================================================================
   user:make_dummy_name/2

   %% clause 0:  make_dummy_name(V1,V0):-name('_dummy_',V3),name(V1,V4),append(V3,V4,V2),name(V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p10_c0 a0 a1 ctx cc alt

(* clause 0:  make_dummy_name(V1,V0):-name('_dummy_',V3),name(V1,V4),append(V3,V4,V2),name(V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p10_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (* jit: name('_dummy_',V3) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r13 [| (`Atom "_dummy_" : plTerm); v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: name(V1,V4) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r13 [| v1; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: append(V3,V4,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r14 [| v3; v4; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: name(V0,V2) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r13 [| v0; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_sym/2

   %% clause 0:  make_sym([],[]).
   %% clause 1:  make_sym([V2|V3],[p(V2,V1)|V0]):-make_sym(V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p16_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p16_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p16_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p16_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  make_sym([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p16_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  make_sym([V2|V3],[p(V2,V1)|V0]):-make_sym(V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V3] *)
  let st, v2, v3 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v2, v3)
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v3); (Ok, v2, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [p(V2,V1)|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h26 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v1 = match pl_deref h26 with
          | `Compound2 ("p", x27, v1) ->
              (((Jit.unify_sync v2 x27), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "p" [| v2; v1 |]) :> plTerm), v1)
          | t -> (Jit.compound_mismatch t "p" 2, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "p" [| v2; v1 |]) :> plTerm) v0), v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 ctx cc alt | Ok ->
  p16_c1_body v2 v3 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V3] *)
and p16_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V3 *)
  let v3 = at in
  (* arg 2: [p(V2,V1)|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h28 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v1 = match pl_deref h28 with
          | `Compound2 ("p", x29, v1) ->
              (((Jit.unify_sync v2 x29), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "p" [| v2; v1 |]) :> plTerm), v1)
          | t -> (Jit.compound_mismatch t "p" 2, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "p" [| v2; v1 |]) :> plTerm) v0), v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 ctx cc alt | Ok ->
  p16_c1_body v2 v3 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v3) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "p" [| v2; v1 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v2 v3 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v2 v3 v1 v0 (ctx:pl_context) cc alt =
  (* jit: make_sym(V3,V0) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:retrieve_sym/3

   %% clause 0:  retrieve_sym(V0,[p(V3,V2)|V1],V2):-V0==V3,!.
   %% clause 1:  retrieve_sym(V0,[V2|V1],V3):-retrieve_sym(V0,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  retrieve_sym(V0,[p(V3,V2)|V1],V2):-V0==V3,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [p(V3,V2)|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h41 = head_of_CONS c and v1 = tail_of_CONS c in
        let st, v3, v2 = match pl_deref h41 with
          | `Compound2 ("p", v3, v2) ->
              (Ok, v3, v2)
          | `V _ as v ->
              let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "p" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
          | t -> (Jit.compound_mismatch t "p" 2, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "p" [| v3; v2 |]) :> plTerm) v1); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  match Jit.unify_sync v2 a2 with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p25_c0_body v0 v3 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "p" [| v3; v2 |]) :> plTerm) v1) (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v0 v3 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v3 v2 v1 (ctx:pl_context) cc alt =
  (* jit: V0==V3 => inline_test *)
      (if (plTermCompare (v0) (v3) = 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 1:  retrieve_sym(V0,[V2|V1],V3):-retrieve_sym(V0,V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  p25_c1_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p25_c1_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (* jit: retrieve_sym(V0,V1,V3) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:copy2/3

   %% clause 0:  copy2(V0,V1,V2):-var(V0),!,retrieve_sym(V0,V2,V1).
   %% clause 1:  copy2(V0,V1,V2):-nonvar(V0),!,functor(V0,V4,V3),functor(V1,V4,V3),copy2(V0,V1,V2,1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  copy2(V0,V1,V2):-var(V0),!,retrieve_sym(V0,V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p20_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: retrieve_sym(V0,V2,V1) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: retrieve_sym(V0,V2,V1) => direct_call(p25) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 1:  copy2(V0,V1,V2):-nonvar(V0),!,functor(V0,V4,V3),functor(V1,V4,V3),copy2(V0,V1,V2,1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p20_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p20_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: nonvar(V0) => inline_test *)
      (if pl_is_nonvar (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: functor(V0,V4,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v4, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk35 = (fun alt ->
      (* jit: copy2(V0,V1,V2,1,V3) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) ((`Int (Z.of_int (1)) : plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V1,V4,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v4) (v3) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk35 alt | _ -> flush_wakeups kk35 alt) else plFail alt))) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: functor(V0,V4,V3) => functional(fn__functor_3_ioo) -- outputs: arg 2 let-bound, arg 3 let-bound *)
      (let (v4, v3) = fn__functor_3_ioo ~me:k__functor_3 (v0) ctx alt in
      if v4 == pl_null then plFail alt else (fun alt ->
      (let kk35 = (fun alt ->
      (* jit: copy2(V0,V1,V2,1,V3) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) ((`Int (Z.of_int (1)) : plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: functor(V1,V4,V3) => positional(plSx__functor_3) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__functor_3 (v1) (v4) (v3) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk35 alt | _ -> flush_wakeups kk35 alt) else plFail alt))) alt)), cp)))) alt else plFail alt)

(* ==========================================================================
   user:copy2/5

   %% clause 0:  copy2(V0,V1,V2,V3,V4):-V3>V4,!.
   %% clause 1:  copy2(V0,V1,V2,V3,V4):-V3=<V4,!,arg(V3,V0,V6),arg(V3,V1,V7),copy2(V6,V7,V2),V5 is V3+1,copy2(V0,V1,V2,V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Not_int -> None) with
    | Some true -> (* jit: clause => guard -- integer tests, then !: committed without a choicepoint *)
      cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  copy2(V0,V1,V2,V3,V4):-V3>V4,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p11_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk15 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (* jit: V3>V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk15 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_GT_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_GT_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_GT_2 n1 (>) n2 then kk15 alt else plFail alt) in general ()))

(* clause 1:  copy2(V0,V1,V2,V3,V4):-V3=<V4,!,arg(V3,V0,V6),arg(V3,V1,V7),copy2(V6,V7,V2),V5 is V3+1,copy2(V0,V1,V2,V5,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p11_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p11_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (let kk16 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: arg(V3,V0,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v3) (v0) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V3,V1,V7) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v7 = fn__arg_3_iio ~me:k__arg_3 (v3) (v1) ctx alt in
      if v7 == pl_null then plFail alt else (fun alt ->
      (* jit: copy2(V6,V7,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V3+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: copy2(V0,V1,V2,V5,V4) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: arg(V3,V0,V6) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v6 = fn__arg_3_iio ~me:k__arg_3 (v3) (v0) ctx alt in
      if v6 == pl_null then plFail alt else (fun alt ->
      (* jit: arg(V3,V1,V7) => functional(fn__arg_3_iio) -- outputs: arg 3 let-bound *)
      (let v7 = fn__arg_3_iio ~me:k__arg_3 (v3) (v1) ctx alt in
      if v7 == pl_null then plFail alt else (fun alt ->
      (* jit: copy2(V6,V7,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V5 is V3+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v5 = (match (try Some (Z.add (Jit.int_of v3) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: copy2(V0,V1,V2,V5,V4) => direct_call(p11) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)) alt)) alt)), cp)))) in (* jit: V3=<V4 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk16 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v4) in let n1 = (BasicArithmetic.num ~me:k__Arith_LEQ_2 v3) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LEQ_2 n1 (<=) n2 then kk16 alt else plFail alt) in general ()))


(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p23_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: varbag(V1,V2) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: sort(V2,V0) => generic_call -- last goal: a call with a port, as in the interpreter *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r36 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:copy/2

   %% clause 0:  copy(V1,V0):-varset(V1,V3),make_sym(V3,V2),copy2(V1,V0,V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p14_c0 a0 a1 ctx cc alt

(* clause 0:  copy(V1,V0):-varset(V1,V3),make_sym(V3,V2),copy2(V1,V0,V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in 
  (* jit: varset(V1,V3) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_sym(V3,V2) => direct_call(p16) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: copy2(V1,V0,V2) => direct_call(p20) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_dummy_clauses/4

   %% clause 0:  make_dummy_clauses((V1;V0),V2,[V4|V3],V5):-!,copy((V2:-V1),V4),make_dummy_clauses(V0,V2,V3,V5).
   %% clause 1:  make_dummy_clauses(V0,V1,[V3|V2],V2):-copy((V1:-V0),V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p21_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p21_c1 a0 a1 a2 a3 ctx cc alt)
  | _ -> p21_c1 a0 a1 a2 a3 ctx cc alt

(* clause 0:  make_dummy_clauses((V1;V0),V2,[V4|V3],V5):-!,copy((V2:-V1),V4),make_dummy_clauses(V0,V2,V3,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V1;V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 (";", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V4|V3] *)
  let st, v4, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V5 *)
  let v5 = a3 in
  p21_c0_body v1 v0 v2 v4 v3 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v4 v3) (fun alt -> Jit.unify a3 v5 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v0 v2 v4 v3 v5 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v0 v2 v4 v3 v5 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: copy((V2:-V1),V4) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_dummy_clauses(V0,V2,V3,V5) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: copy((V2:-V1),V4) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_dummy_clauses(V0,V2,V3,V5) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 1:  make_dummy_clauses(V0,V1,[V3|V2],V2):-copy((V1:-V0),V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V3|V2] *)
  let st, v3, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p21_c1_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p21_c1_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (* jit: copy((V1:-V0),V3) => direct_call(p14) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v1; v0 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:find_vars/3

   %% clause 0:  find_vars(V0,[V0|V1],V1):-var(V0),!.
   %% clause 1:  find_vars(V0,V1,V1):-atomic(V0),!.
   %% clause 2:  find_vars([V1|V0],V2,V3):-!,find_vars(V1,V2,V4),find_vars(V0,V4,V3).
   %% clause 3:  find_vars(V0,V1,V2):-V0=..[V4|V3],find_vars(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Cons (ah, at) -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt))
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  find_vars(V0,[V0|V1],V1):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V0|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h17 = head_of_CONS c and v1 = tail_of_CONS c in
        ((Jit.unify_sync v0 h17), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v0 v1) (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: var(V0) => inline_test *)
      (if pl_is_var (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 1:  find_vars(V0,V1,V1):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 v1 (ctx:pl_context) cc alt =
  (* jit: atomic(V0) => inline_test *)
      (if pl_is_atomic (v0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt else plFail alt)

(* clause 2:  find_vars([V1|V0],V2,V3):-!,find_vars(V1,V2,V4),find_vars(V0,V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p13_c2_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p13_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p13_c2_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: find_vars(V1,V2,V4) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: find_vars(V0,V4,V3) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: find_vars(V1,V2,V4) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: find_vars(V0,V4,V3) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 3:  find_vars(V0,V1,V2):-V0=..[V4|V3],find_vars(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p13_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p13_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk18 = (fun alt ->
      (* jit: find_vars(V3,V1,V2) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V0=..[V4|V3] => positional(plSx__Univ_2) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__Univ_2 (v0) ((Jit.cons v4 v3)) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk18 alt | _ -> flush_wakeups kk18 alt) else plFail alt))


(* ==========================================================================
   user:find_vars/2

   %% clause 0:  find_vars(V1,V0):-find_vars(V1,V0,V2),V2=[].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p5_c0 a0 a1 ctx cc alt

(* clause 0:  find_vars(V1,V0):-find_vars(V1,V0,V2),V2=[]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p5_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (* jit: find_vars(V1,V0,V2) => direct_call(p13) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V2=[] => inline_unify *)
      (if pl_unify v2 Jit.nil ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:treat_disj/3

   %% clause 0:  treat_disj([],V0,V0).
   %% clause 1:  treat_disj([disj((V2;V1),V3,V4,V5)|V0],V6,V7):-find_vars((V2;V1),V11),find_vars(V5,V12),intersect_vars(V11,V12,V9),make_dummy_name(V3,V10),V4=..[V10|V9],make_dummy_clauses((V2;V1),V4,V6,V8),treat_disj(V0,V8,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p4_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p4_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p4_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p4_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  treat_disj([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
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
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  treat_disj([disj((V2;V1),V3,V4,V5)|V0],V6,V7):-find_vars((V2;V1),V11),find_vars(V5,V12),intersect_vars(V11,V12,V9),make_dummy_name(V3,V10),V4=..[V10|V9],make_dummy_clauses((V2;V1),V4,V6,V8),treat_disj(V0,V8,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [disj((V2;V1),V3,V4,V5)|V0] *)
  let st, v2, v1, v3, v4, v5, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h5 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1, v3, v4, v5 = match pl_deref h5 with
          | `CompoundN ("disj", xs) when Array.length xs = 4 ->
              (let x6 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
              let st, v2, v1 = match pl_deref x6 with
                | `Compound2 (";", v2, v1) ->
                    (Ok, v2, v1)
                | `V _ as v ->
                    let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
                | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
              (st, v2, v1, v3, v4, v5))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm); (Ok, v2, v1, v3, v4, v5)
          | t -> (Jit.compound_mismatch t "disj" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        (st, v2, v1, v3, v4, v5, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm) v0); (Ok, v2, v1, v3, v4, v5, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V6 *)
  let v6 = a1 in
  (* arg 3: V7 *)
  let v7 = a2 in
  p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 ctx cc alt
(* fast path, the first argument known from the index: [disj((V2;V1),V3,V4,V5)|V0] *)
and p4_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1, head: disj((V2;V1),V3,V4,V5) *)
  let st, v2, v1, v3, v4, v5 = match pl_deref ah with
    | `CompoundN ("disj", xs) when Array.length xs = 4 ->
        (let x7 = xs.(0) in let v3 = xs.(1) in let v4 = xs.(2) in let v5 = xs.(3) in
        let st, v2, v1 = match pl_deref x7 with
          | `Compound2 (";", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t ";" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v3, v4, v5))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm); (Ok, v2, v1, v3, v4, v5)
    | t -> (Jit.compound_mismatch t "disj" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V6 *)
  let v6 = a1 in
  (* arg 3: V7 *)
  let v7 = a2 in
  p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v0 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (Jit.cons ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v6 (fun alt -> Jit.unify a2 v7 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v2 v1 v3 v4 v5 v0 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
  (* jit: find_vars((V2;V1),V11) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: find_vars(V5,V12) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: intersect_vars(V11,V12,V9) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v11) (v12) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: make_dummy_name(V3,V10) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v3) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk4 = (fun alt ->
      (* jit: make_dummy_clauses((V2;V1),V4,V6,V8) => direct_call(p21) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v4) (v6) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: treat_disj(V0,V8,V7) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v8) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V4=..[V10|V9] => positional(plSx__Univ_2) -- no functional form fits (outputs must be first occurrences) *)
      (if plSx__Univ_2 (v4) ((Jit.cons v10 v9)) (ctx_in m1 ctx) alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:extract_disj/4

   %% clause 0:  extract_disj(V0,(V2:-V1),V3,V4):-V0=(V2:-V5),!,V6=0,extract_disj(V5,V1,V3,V4,V0,V6,V7).
   %% clause 1:  extract_disj(V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  extract_disj(V0,(V2:-V1),V3,V4):-V0=(V2:-V5),!,V6=0,extract_disj(V5,V1,V3,V4,V0,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V2:-V1 *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 (":-", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t ":-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p8_c0_body v0 v2 v1 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable ":-" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v2 v1 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v2 v1 v3 v4 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk11 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk10 = (fun alt ->
      (* jit: extract_disj(V5,V1,V3,V4,V0,V6,V7) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V6=0 => inline_unify *)
      (if pl_unify v6 (`Int (Z.of_int (0)) : plTerm) ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk10 = (fun alt ->
      (* jit: extract_disj(V5,V1,V3,V4,V0,V6,V7) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V6=0 => inline_unify *)
      (if pl_unify v6 (`Int (Z.of_int (0)) : plTerm) ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt))), cp)))) in (* jit: V0=(V2:-V5) => inline_unify *)
      (if pl_unify v0 ((pl_callable ":-" [| v2; v5 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk11 alt | _ -> flush_wakeups kk11 alt) else plFail alt))

(* clause 1:  extract_disj(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt


(* ==========================================================================
   user:gather_disj/4

   %% clause 0:  gather_disj([],[],V0,V0).
   %% clause 1:  gather_disj([V1|V0],V2,V3,V4):-extract_disj(V1,V7,V3,V6),V2=[V7|V5],gather_disj(V0,V5,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p9_c0_k a0 a1 a2 a3 ctx cc alt
  | `Cons (ah, at) -> p9_c1_k a0 ah at a1 a2 a3 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p9_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p9_c1_k a0 ah at a1 a2 a3 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  gather_disj([],[],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* fast path, the first argument known from the index: [] *)
and p9_c0_k a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V0 *)
  match Jit.unify_sync v0 a3 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v0 (fun alt -> flush_wakeups cc alt) alt) alt) alt) alt

(* clause 1:  gather_disj([V1|V0],V2,V3,V4):-extract_disj(V1,V7,V3,V6),V2=[V7|V5],gather_disj(V0,V5,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p9_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p9_c1_k a0 ah at a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  p9_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (* jit: extract_disj(V1,V7,V3,V6) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v7) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk12 = (fun alt ->
      (* jit: gather_disj(V0,V5,V6,V4) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V2=[V7|V5] => inline_unify *)
      (if pl_unify v2 (Jit.cons v7 v5) ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:eliminate_disjunctions/4

   %% clause 0:  eliminate_disjunctions(V0,V1,V2,V3):-gather_disj(V0,V1,V4,[]),treat_disj(V4,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p7_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  eliminate_disjunctions(V0,V1,V2,V3):-gather_disj(V0,V1,V4,[]),treat_disj(V4,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p7_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (* jit: gather_disj(V0,V1,V4,[]) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v4) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: treat_disj(V4,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v4) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:inst_vars_list/2

   %% clause 0:  inst_vars_list([],V0).
   %% clause 1:  inst_vars_list([V2|V1],V0):-name(V2,[V0]),V3 is V0+1,inst_vars_list(V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p22_c0_k a0 a1 ctx cc alt
  | `Cons (ah, at) -> p22_c1_k a0 ah at a1 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p22_c1_k a0 ah at a1 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p22_c1_k a0 ah at a1 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  inst_vars_list([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* fast path, the first argument known from the index: [] *)
and p22_c0_k a0 a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 2: V0 *)
  let v0 = a1 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups cc alt) alt) alt

(* clause 1:  inst_vars_list([V2|V1],V0):-name(V2,[V0]),V3 is V0+1,inst_vars_list(V1,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p22_c1_body v2 v1 v0 ctx cc alt
(* fast path, the first argument known from the index: [V2|V1] *)
and p22_c1_k a0 ah at a1 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1, head: V2 *)
  let v2 = ah in
  (* arg 1, tail: V1 *)
  let v1 = at in
  (* arg 2: V0 *)
  let v0 = a1 in
  p22_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (* jit: name(V2,[V0]) => generic_call *)
      (if not !limits_active || limits_check (ctx.depth + 1) then !r13 [| v2; (Jit.cons v0 Jit.nil) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: V3 is V0+1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v3 = (match (try Some (Z.add (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o2 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: inst_vars_list(V1,V3) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:inst_vars/1

   %% clause 0:  inst_vars(V0):-varset(V0,V2),[V1]=['A'],inst_vars_list(V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p18_c0 a0 ctx cc alt

(* clause 0:  inst_vars(V0):-varset(V0,V2),[V1]=['A'],inst_vars_list(V2,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p18_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in 
  (* jit: varset(V0,V2) => direct_call(p23) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk31 = (fun alt ->
      (* jit: inst_vars_list(V2,V1) => direct_call(p22) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: [V1]=['A'] => inline_unify *)
      (if pl_unify (Jit.cons v1 Jit.nil) k30 ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V2,[]),inst_vars((V3,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p17_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V2,[]),inst_vars((V3,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p17_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p17_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  (* jit: eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V ... => direct_call(p7) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons ((pl_callable ":-" [| ((pl_callable "a" [| v5; v6; v4 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "b" [| v5 |]) :> plTerm); ((pl_callable "c" [| v4 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) Jit.nil)) (v3) (v2) (Jit.nil) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: inst_vars((V3,V2)) => direct_call(p18) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (((pl_callable "," [| v3; v2 |]) :> plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 (ctx:pl_context) cc alt =
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | _ -> p26_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "7dda12d87c18f54c33cf7857dc656bcb" (fun () ->
  let batch = "7dda12d87c18f54c33cf7857dc656bcb" in
  Jit.install batch "user" "intersect_vars" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "varbag" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "extract_disj" 7 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "sort_vars" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "treat_disj" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "find_vars" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "intersect_sorted_vars" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eliminate_disjunctions" 4 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "extract_disj" 4 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "gather_disj" 4 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "make_dummy_name" 2 (fun args ctx cc alt -> p10 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "copy2" 5 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "sort_vars" 2 (fun args ctx cc alt -> p12 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "find_vars" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "copy" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "varbag" 5 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "make_sym" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p17 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "inst_vars" 1 (fun args ctx cc alt -> p18 args.(0) ctx cc alt);
  Jit.install batch "user" "varbag" 3 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "copy2" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "make_dummy_clauses" 4 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "inst_vars_list" 2 (fun args ctx cc alt -> p22 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "varset" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "split_vars" 4 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "retrieve_sym" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p26 args.(0) ctx cc alt);
  Jit.install batch "user" "is_disj" 2 (fun args ctx cc alt -> p27 args.(0) args.(1) ctx cc alt);
  ())
