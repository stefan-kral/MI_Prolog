[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m2 = Jit.module_ "user"
let o3 = Jit.op2 ">>"
let o5 = Jit.op2 "/\\"
let o6 = Jit.op2 "-"
(* poly(z,[term(1,1)]) *)
let k7 : plTerm = (`Compound2 ("poly", (`Atom "z" : plTerm), (`List ((`Compound2 ("term", (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm), []) : plTerm)) : plTerm)
(* poly(x,[term(0,1),term(1,1)]) *)
let k8 : plTerm = (`Compound2 ("poly", (`Atom "x" : plTerm), (`List ((`Compound2 ("term", (`Int (Z.of_int (0)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm), [(`Compound2 ("term", (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm)]) : plTerm)) : plTerm)
(* poly(y,[term(1,1)]) *)
let k9 : plTerm = (`Compound2 ("poly", (`Atom "y" : plTerm), (`List ((`Compound2 ("term", (`Int (Z.of_int (1)) : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm), []) : plTerm)) : plTerm)
let o39 = Jit.op2 "+"
let o59 = Jit.op2 "*"



(* ==========================================================================
   user:term_add/3

   %% clause 0:  term_add([],V0,V0):-!.
   %% clause 1:  term_add(V0,[],V0):-!.
   %% clause 2:  term_add([term(V2,V1)|V0],[term(V2,V4)|V3],[term(V2,V6)|V5]):-!,poly_add(V1,V4,V6),term_add(V0,V3,V5).
   %% clause 3:  term_add([term(V2,V1)|V0],[term(V5,V4)|V3],[term(V2,V1)|V6]):-V2<V5,!,term_add(V0,[term(V5,V4)|V3],V6).
   %% clause 4:  term_add(V0,[term(V3,V2)|V1],[term(V3,V2)|V4]):-term_add(V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> (let alt = (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt) in let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = ((pl_callable "term" [| v2; v1 |]) :> plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p3_c3_k a0 ah at a1 a2 ctx cc alt)) alt) in let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = ((pl_callable "term" [| v2; v1 |]) :> plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p3_c2_k a0 ah at a1 a2 ctx cc alt)) alt)) alt) in Jit.bind_plain v Jit.nil; p3_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p3_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Cons (ah, at) -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt))
  | _ -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  term_add([],V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok12 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v0 ctx cc alt in
  (match pl_deref a0 with
   | `Nil _ -> ok12 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok12 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p3_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p3_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  term_add(V0,[],V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  let[@local] ok13 () =
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c1_body v0 ctx cc alt in
  (match pl_deref a1 with
   | `Nil _ -> ok13 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok13 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify_nil a1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  term_add([term(V2,V1)|V0],[term(V2,V4)|V3],[term(V2,V6)|V5]):-!,poly_add(V1,V4,V6),term_add(V0,V3,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h14 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h14 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [term(V2,V4)|V3] *)
  let st, v4, v3 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h15 = head_of_CONS c and v3 = tail_of_CONS c in
        let st, v4 = match pl_deref h15 with
          | `Compound2 ("term", x16, v4) ->
              (((Jit.unify_sync v2 x16), v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v4 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v4 |]) :> plTerm) v3), v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V2,V6)|V5] *)
  let st, v6, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h17 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v6 = match pl_deref h17 with
          | `Compound2 ("term", x18, v6) ->
              (((Jit.unify_sync v2 x18), v6))
          | `V _ as v ->
              let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v6 |]) :> plTerm), v6)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v6, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v6 |]) :> plTerm) v5), v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c2_body v2 v1 v0 v4 v3 v6 v5 ctx cc alt
(* fast path, the first argument known from the index: [term(V2,V1)|V0] *)
and p3_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p3_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: term(V2,V1) *)
  let st, v2, v1 = match pl_deref ah with
    | `Compound2 ("term", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [term(V2,V4)|V3] *)
  let st, v4, v3 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h19 = head_of_CONS c and v3 = tail_of_CONS c in
        let st, v4 = match pl_deref h19 with
          | `Compound2 ("term", x20, v4) ->
              (((Jit.unify_sync v2 x20), v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v4 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v4 |]) :> plTerm) v3), v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V2,V6)|V5] *)
  let st, v6, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h21 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v6 = match pl_deref h21 with
          | `Compound2 ("term", x22, v6) ->
              (((Jit.unify_sync v2 x22), v6))
          | `V _ as v ->
              let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v6 |]) :> plTerm), v6)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v6, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v6 = plFreeVarWithID id and v5 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v6 |]) :> plTerm) v5), v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c2_body v2 v1 v0 v4 v3 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v6 = plFreeVarWithID (id + 5) and v5 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "term" [| v2; v4 |]) :> plTerm) v3) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v2; v6 |]) :> plTerm) v5) (fun alt -> flush_wakeups (fun alt -> p3_c2_body v2 v1 v0 v4 v3 v6 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body v2 v1 v0 v4 v3 v6 v5 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: poly_add(V1,V4,V6) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: term_add(V0,V3,V5) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: poly_add(V1,V4,V6) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: term_add(V0,V3,V5) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 3:  term_add([term(V2,V1)|V0],[term(V5,V4)|V3],[term(V2,V1)|V6]):-V2<V5,!,term_add(V0,[term(V5,V4)|V3],V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h24 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h24 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: [term(V5,V4)|V3] *)
  let st, v5, v4, v3 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h25 = head_of_CONS c and v3 = tail_of_CONS c in
        let st, v5, v4 = match pl_deref h25 with
          | `Compound2 ("term", v5, v4) ->
              (Ok, v5, v4)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v5; v4 |]) :> plTerm); (Ok, v5, v4)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v5, v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3); (Ok, v5, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V2,V1)|V6] *)
  let st, v6 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h26 = head_of_CONS c and v6 = tail_of_CONS c in
        ((match pl_deref h26 with
          | `Compound2 ("term", x27, x28) ->
              (match Jit.unify_sync v2 x27 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x28)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2), v6))
    | `V _ as v ->
        let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v6), v6)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c3_body v2 v1 v0 v5 v4 v3 v6 ctx cc alt
(* fast path, the first argument known from the index: [term(V2,V1)|V0] *)
and p3_c3_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p3_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: term(V2,V1) *)
  let st, v2, v1 = match pl_deref ah with
    | `Compound2 ("term", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: [term(V5,V4)|V3] *)
  let st, v5, v4, v3 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and v3 = tail_of_CONS c in
        let st, v5, v4 = match pl_deref h29 with
          | `Compound2 ("term", v5, v4) ->
              (Ok, v5, v4)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v5; v4 |]) :> plTerm); (Ok, v5, v4)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v5, v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3); (Ok, v5, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V2,V1)|V6] *)
  let st, v6 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h30 = head_of_CONS c and v6 = tail_of_CONS c in
        ((match pl_deref h30 with
          | `Compound2 ("term", x31, x32) ->
              (match Jit.unify_sync v2 x31 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x32)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2), v6))
    | `V _ as v ->
        let v6 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v6), v6)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c3_body v2 v1 v0 v5 v4 v3 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 7 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v5 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) and v3 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt -> p3_c3_body v2 v1 v0 v5 v4 v3 v6 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c3_body v2 v1 v0 v5 v4 v3 v6 (ctx:pl_context) cc alt =
  (let kk23 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: term_add(V0,[term(V5,V4)|V3],V6) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: term_add(V0,[term(V5,V4)|V3],V6) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (* jit: V2<V5 => inline_compare(int_fast_path) *)
      (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk23 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k__Arith_LT_2 v5) in let n1 = (BasicArithmetic.num ~me:k__Arith_LT_2 v2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_LT_2 n1 (<) n2 then kk23 alt else plFail alt) in general ()))

(* clause 4:  term_add(V0,[term(V3,V2)|V1],[term(V3,V2)|V4]):-term_add(V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [term(V3,V2)|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h33 = head_of_CONS c and v1 = tail_of_CONS c in
        let st, v3, v2 = match pl_deref h33 with
          | `Compound2 ("term", v3, v2) ->
              (Ok, v3, v2)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v3, v2, v1))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v1); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V3,V2)|V4] *)
  let st, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h34 = head_of_CONS c and v4 = tail_of_CONS c in
        ((match pl_deref h34 with
          | `Compound2 ("term", x35, x36) ->
              (match Jit.unify_sync v3 x35 with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v2 x36)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v3; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p3_c4_body v0 v3 v2 v1 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v0 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v1 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v1) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v4) (fun alt -> flush_wakeups (fun alt -> p3_c4_body v0 v3 v2 v1 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c4_body v0 v3 v2 v1 v4 (ctx:pl_context) cc alt =
  (* jit: term_add(V0,V1,V4) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:poly_add/3

   %% clause 0:  poly_add(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_add(V0,V2,V3).
   %% clause 1:  poly_add(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,add_to_order_zero_term(V0,poly(V3,V2),V4).
   %% clause 2:  poly_add(V0,poly(V2,V1),poly(V2,V3)):-!,add_to_order_zero_term(V1,V0,V3).
   %% clause 3:  poly_add(poly(V1,V0),V2,poly(V1,V3)):-!,add_to_order_zero_term(V0,V2,V3).
   %% clause 4:  poly_add(V0,V1,V2):-V2 is V0+V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("poly", 2) -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt))
  | _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_add(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_add(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: poly(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("poly", x49, v2) ->
        (((Jit.unify_sync v1 x49), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x50, v3) ->
        (((Jit.unify_sync v1 x50), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: term_add(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: term_add(V0,V2,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 1:  poly_add(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,add_to_order_zero_term(V0,poly(V3,V2),V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: poly(V3,V2) *)
  let st, v3, v2 = match pl_deref a1 with
    | `Compound2 ("poly", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: poly(V1,V4) *)
  let st, v4 = match pl_deref a2 with
    | `Compound2 ("poly", x51, v4) ->
        (((Jit.unify_sync v1 x51), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v4 |]) :> plTerm), v4)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c1_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (* jit: V1@<V3 => inline_test *)
      (if (plTermCompare (v1) (v3) < 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: add_to_order_zero_term(V0,poly(V3,V2),V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: add_to_order_zero_term(V0,poly(V3,V2),V4) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 2:  poly_add(V0,poly(V2,V1),poly(V2,V3)):-!,add_to_order_zero_term(V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: poly(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("poly", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: poly(V2,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x52, v3) ->
        (((Jit.unify_sync v2 x52), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v2; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c2_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: add_to_order_zero_term(V1,V0,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: add_to_order_zero_term(V1,V0,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 3:  poly_add(poly(V1,V0),V2,poly(V1,V3)):-!,add_to_order_zero_term(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p8_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x53, v3) ->
        (((Jit.unify_sync v1 x53), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p8_c3_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: add_to_order_zero_term(V0,V2,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: add_to_order_zero_term(V0,V2,V3) => direct_call(p10) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 4:  poly_add(V0,V1,V2):-V2 is V0+V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p8_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p8_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V2 is V0+V1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o39 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* ==========================================================================
   user:add_to_order_zero_term/3

   %% clause 0:  add_to_order_zero_term([term(0,V1)|V0],V2,[term(0,V3)|V0]):-!,poly_add(V1,V2,V3).
   %% clause 1:  add_to_order_zero_term(V0,V1,[term(0,V1)|V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt) in let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p10_c0_k a0 ah at a1 a2 ctx cc alt)
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Cons (ah, at) -> p10_c0_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p10_c0_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p10_c0_k a0 ah at a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p10_c1 a0 a1 a2 ctx cc alt

(* clause 0:  add_to_order_zero_term([term(0,V1)|V0],V2,[term(0,V3)|V0]):-!,poly_add(V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [term(0,V1)|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h60 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v1 = match pl_deref h60 with
          | `Compound2 ("term", x61, v1) ->
              (((Jit.match_small_int x61 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0))), v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm) v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [term(0,V3)|V0] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h62 = head_of_CONS c and t64 = tail_of_CONS c in
        let st, v3 = match pl_deref h62 with
          | `Compound2 ("term", x63, v3) ->
              (((Jit.match_small_int x63 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0))), v3))
          | `V _ as v ->
              let v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v3 |]) :> plTerm); (Ok, v3)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((Jit.unify_sync v0 t64), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v3 |]) :> plTerm) v0), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c0_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [term(0,V1)|V0] *)
and p10_c0_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p10_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: term(0,V1) *)
  let st, v1 = match pl_deref ah with
    | `Compound2 ("term", x65, v1) ->
        (((Jit.match_small_int x65 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0))), v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [term(0,V3)|V0] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h66 = head_of_CONS c and t68 = tail_of_CONS c in
        let st, v3 = match pl_deref h66 with
          | `Compound2 ("term", x67, v3) ->
              (((Jit.match_small_int x67 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0))), v3))
          | `V _ as v ->
              let v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v3 |]) :> plTerm); (Ok, v3)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        ((Jit.unify_sync v0 t68), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v3 |]) :> plTerm) v0), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p10_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v3 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: poly_add(V1,V2,V3) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: poly_add(V1,V2,V3) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 1:  add_to_order_zero_term(V0,V1,[term(0,V1)|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p10_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [term(0,V1)|V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h69 = head_of_CONS c and t72 = tail_of_CONS c in
        let st = match pl_deref h69 with
          | `Compound2 ("term", x70, x71) ->
              (match Jit.match_small_int x70 (`Int (Z.of_int (0)) : plTerm) (Z.of_int (0)) with (Fail | Slow) as st -> st | Ok ->
              Jit.unify_sync v1 x71)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "term" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Jit.unify_sync v0 t72)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| (`Int (Z.of_int (0)) : plTerm); v1 |]) :> plTerm) v0) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:poly_mul/3

   %% clause 0:  poly_mul(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_mul(V0,V2,V3).
   %% clause 1:  poly_mul(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,mul_through(V0,poly(V3,V2),V4).
   %% clause 2:  poly_mul(V0,poly(V2,V1),poly(V2,V3)):-!,mul_through(V1,V0,V3).
   %% clause 3:  poly_mul(poly(V1,V0),V2,poly(V1,V3)):-!,mul_through(V0,V2,V3).
   %% clause 4:  poly_mul(V0,V1,V2):-V2 is V0*V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("poly", 2) -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt))
  | _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_mul(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_mul(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: poly(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("poly", x54, v2) ->
        (((Jit.unify_sync v1 x54), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x55, v3) ->
        (((Jit.unify_sync v1 x55), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c0_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c0_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: term_mul(V0,V2,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: term_mul(V0,V2,V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 1:  poly_mul(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,mul_through(V0,poly(V3,V2),V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: poly(V3,V2) *)
  let st, v3, v2 = match pl_deref a1 with
    | `Compound2 ("poly", v3, v2) ->
        (Ok, v3, v2)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v3 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v3; v2 |]) :> plTerm); (Ok, v3, v2)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: poly(V1,V4) *)
  let st, v4 = match pl_deref a2 with
    | `Compound2 ("poly", x56, v4) ->
        (((Jit.unify_sync v1 x56), v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v4 |]) :> plTerm), v4)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c1_body v1 v0 v3 v2 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v3 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v4 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v3; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 v3 v2 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 v3 v2 v4 (ctx:pl_context) cc alt =
  (* jit: V1@<V3 => inline_test *)
      (if (plTermCompare (v1) (v3) < 0) then (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: mul_through(V0,poly(V3,V2),V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: mul_through(V0,poly(V3,V2),V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt else plFail alt)

(* clause 2:  poly_mul(V0,poly(V2,V1),poly(V2,V3)):-!,mul_through(V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: poly(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("poly", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: poly(V2,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x57, v3) ->
        (((Jit.unify_sync v2 x57), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v2; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c2_body v0 v2 v1 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v2 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "poly" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c2_body v0 v2 v1 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body v0 v2 v1 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: mul_through(V1,V0,V3) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: mul_through(V1,V0,V3) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 3:  poly_mul(poly(V1,V0),V2,poly(V1,V3)):-!,mul_through(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p9_c3_slow a0 a1 a2 ctx cc alt in
  (* arg 1: poly(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("poly", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: poly(V1,V3) *)
  let st, v3 = match pl_deref a2 with
    | `Compound2 ("poly", x58, v3) ->
        (((Jit.unify_sync v1 x58), v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| v1; v3 |]) :> plTerm), v3)
    | t -> (Jit.compound_mismatch t "poly" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p9_c3_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p9_c3_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c3_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: mul_through(V0,V2,V3) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: mul_through(V0,V2,V3) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 4:  poly_mul(V0,V1,V2):-V2 is V0*V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p9_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p9_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  (* jit: V2 is V0*V1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.mul (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o59 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* ==========================================================================
   user:term_mul/3

   %% clause 0:  term_mul([],V0,[]):-!.
   %% clause 1:  term_mul(V0,[],[]):-!.
   %% clause 2:  term_mul([V1|V0],V2,V3):-single_term_mul(V2,V1,V4),term_mul(V0,V2,V5),term_add(V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> (let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in  let ah = v1 and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p2_c2_k a0 ah at a1 a2 ctx cc alt)) alt)) alt) in Jit.bind_plain v Jit.nil; p2_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p2_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Cons (ah, at) -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2_k a0 ah at a1 a2 ctx cc alt) alt)
  | `List (ah, xs) -> (let at = plList_of_list xs in p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2_k a0 ah at a1 a2 ctx cc alt) alt))
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2_k a0 ah at a1 a2 ctx cc alt) alt))
  | _ -> p2_c1 a0 a1 a2 ctx cc alt

(* clause 0:  term_mul([],V0,[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok10 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> p2_c0_body v0 ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p2_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok10 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok10 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p2_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p2_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> p2_c0_body v0 ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p2_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  term_mul(V0,[],[]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  let[@local] ok11 () =
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> p2_c1_body v0 ctx cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; p2_c1_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a1 with
   | `Nil _ -> ok11 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok11 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify_nil a1 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  term_mul([V1|V0],V2,V3):-single_term_mul(V2,V1,V4),term_mul(V0,V2,V5),term_add(V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c2_slow a0 a1 a2 ctx cc alt in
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
  p2_c2_body v1 v0 v2 v3 ctx cc alt
(* fast path, the first argument known from the index: [V1|V0] *)
and p2_c2_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      (* arg 1, head: V1 *)
  let v1 = ah in
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p2_c2_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 4 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in 
  (* jit: single_term_mul(V2,V1,V4) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: term_mul(V0,V2,V5) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: term_add(V4,V5,V3) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:single_term_mul/3

   %% clause 0:  single_term_mul([],V0,[]).
   %% clause 1:  single_term_mul([term(V2,V1)|V0],term(V4,V3),[term(V7,V6)|V5]):-V7 is V2+V4,poly_mul(V1,V3,V6),single_term_mul(V0,term(V4,V3),V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = ((pl_callable "term" [| v2; v1 |]) :> plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p5_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p5_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p5_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p5_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p5_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p5_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  single_term_mul([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok37 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok37 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok37 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p5_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p5_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  single_term_mul([term(V2,V1)|V0],term(V4,V3),[term(V7,V6)|V5]):-V7 is V2+V4,poly_mul(V1,V3,V6),single_term_mul(V0,term(V4,V3),V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p5_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h40 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h40 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: term(V4,V3) *)
  let st, v4, v3 = match pl_deref a1 with
    | `Compound2 ("term", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V7,V6)|V5] *)
  let st, v7, v6, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h41 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v7, v6 = match pl_deref h41 with
          | `Compound2 ("term", v7, v6) ->
              (Ok, v7, v6)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v7; v6 |]) :> plTerm); (Ok, v7, v6)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v7, v6, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v7; v6 |]) :> plTerm) v5); (Ok, v7, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 ctx cc alt
(* fast path, the first argument known from the index: [term(V2,V1)|V0] *)
and p5_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p5_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: term(V2,V1) *)
  let st, v2, v1 = match pl_deref ah with
    | `Compound2 ("term", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: term(V4,V3) *)
  let st, v4, v3 = match pl_deref a1 with
    | `Compound2 ("term", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: [term(V7,V6)|V5] *)
  let st, v7, v6, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h42 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v7, v6 = match pl_deref h42 with
          | `Compound2 ("term", v7, v6) ->
              (Ok, v7, v6)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v7; v6 |]) :> plTerm); (Ok, v7, v6)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v7, v6, v5))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v7 = plFreeVarWithID id and v6 = plFreeVarWithID (id + 1) and v5 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v7; v6 |]) :> plTerm) v5); (Ok, v7, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 8 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) and v7 = plFreeVarWithID (id + 5) and v6 = plFreeVarWithID (id + 6) and v5 = plFreeVarWithID (id + 7) in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 ((pl_callable "term" [| v4; v3 |]) :> plTerm) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v7; v6 |]) :> plTerm) v5) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v2 v1 v0 v4 v3 v7 v6 v5 (ctx:pl_context) cc alt =
  (let kk38 = (fun alt ->
      (* jit: poly_mul(V1,V3,V6) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v6) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: single_term_mul(V0,term(V4,V3),V5) => direct_call(p5) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (((pl_callable "term" [| v4; v3 |]) :> plTerm)) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (* jit: V7 is V2+V4 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.add (Jit.int_of v2) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v7 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk38 alt | _ -> flush_wakeups kk38 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v2) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o39 ~me:Jit.me_is n1 n2) in if pl_unify v7 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk38 alt | _ -> flush_wakeups kk38 alt) else plFail alt) in general ()))

(* ==========================================================================
   user:mul_through/3

   %% clause 0:  mul_through([],V0,[]).
   %% clause 1:  mul_through([term(V2,V1)|V0],V3,[term(V2,V5)|V4]):-poly_mul(V1,V3,V5),mul_through(V0,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1_slow a0 a1 a2 ctx cc alt) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> (let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in  let ah = ((pl_callable "term" [| v2; v1 |]) :> plTerm) and at = v0 in Jit.bind_plain v (`Cons (ah, at) : plTerm); p6_c1_k a0 ah at a1 a2 ctx cc alt)) alt) in Jit.bind_plain v Jit.nil; p6_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p6_c0_k a0 a1 a2 ctx cc alt
  | `Cons (ah, at) -> p6_c1_k a0 ah at a1 a2 ctx cc alt
  | `List (ah, xs) -> (let at = plList_of_list xs in p6_c1_k a0 ah at a1 a2 ctx cc alt)
  | #is_Chars as c -> (let ah = head_of_Chars c and at = tail_of_Chars c in p6_c1_k a0 ah at a1 a2 ctx cc alt)
  | _ -> plFail alt

(* clause 0:  mul_through([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [] *)
  let[@local] ok43 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Nil _ -> ok43 ()
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; ok43 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: [] *)
and p6_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p6_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  (match pl_deref a2 with
   | `Nil _ -> cc alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) plNIL; cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify_nil a0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify_nil a2 (fun alt -> flush_wakeups cc alt) alt) alt) alt

(* clause 1:  mul_through([term(V2,V1)|V0],V3,[term(V2,V5)|V4]):-poly_mul(V1,V3,V5),mul_through(V0,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: [term(V2,V1)|V0] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h44 = head_of_CONS c and v0 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref h44 with
          | `Compound2 ("term", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
        (st, v2, v1, v0))
    | `V _ as v ->
        let id = Jit.fresh_ids 3 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: [term(V2,V5)|V4] *)
  let st, v5, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h45 = head_of_CONS c and v4 = tail_of_CONS c in
        let st, v5 = match pl_deref h45 with
          | `Compound2 ("term", x46, v5) ->
              (((Jit.unify_sync v2 x46), v5))
          | `V _ as v ->
              let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v5 |]) :> plTerm), v5)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v5, v4))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v5 |]) :> plTerm) v4), v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v2 v1 v0 v3 v5 v4 ctx cc alt
(* fast path, the first argument known from the index: [term(V2,V1)|V0] *)
and p6_c1_k a0 ah at a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched [_|_]: head and tail passed, no deref *)
      let[@local] slow () = p6_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1, head: term(V2,V1) *)
  let st, v2, v1 = match pl_deref ah with
    | `Compound2 ("term", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "term" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 1, tail: V0 *)
  let v0 = at in
  (* arg 2: V3 *)
  let v3 = a1 in
  (* arg 3: [term(V2,V5)|V4] *)
  let st, v5, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h47 = head_of_CONS c and v4 = tail_of_CONS c in
        let st, v5 = match pl_deref h47 with
          | `Compound2 ("term", x48, v5) ->
              (((Jit.unify_sync v2 x48), v5))
          | `V _ as v ->
              let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| v2; v5 |]) :> plTerm), v5)
          | t -> (Jit.compound_mismatch t "term" 2, Jit.nil) in
        (st, v5, v4))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v5 = plFreeVarWithID id and v4 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| v2; v5 |]) :> plTerm) v4), v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p6_c1_body v2 v1 v0 v3 v5 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 6 in let v2 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v0 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) and v5 = plFreeVarWithID (id + 4) and v4 = plFreeVarWithID (id + 5) in 
  Jit.unify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "term" [| v2; v5 |]) :> plTerm) v4) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v2 v1 v0 v3 v5 v4 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v2 v1 v0 v3 v5 v4 (ctx:pl_context) cc alt =
  (* jit: poly_mul(V1,V3,V5) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v5) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: mul_through(V0,V3,V4) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v3) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:poly_exp/3

   %% clause 0:  poly_exp(0,V0,1):-!.
   %% clause 1:  poly_exp(V0,V1,V2):-V0/\1=:=0,!,V4 is V0>>1,poly_exp(V4,V1,V3),poly_mul(V3,V3,V2).
   %% clause 2:  poly_exp(V0,V1,V2):-V4 is V0-1,poly_exp(V4,V1,V3),poly_mul(V1,V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2_slow a0 a1 a2 ctx cc alt) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | `V _ as v -> (let alt = (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt) in Jit.bind_plain v (`Int (Z.of_int (0)) : plTerm); p0_c0_k a0 a1 a2 ctx cc alt)
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> (let[@local] dflt () = p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt) in if Obj.is_int (Obj.repr z) then
      (match (Obj.magic z : int) with (0) -> p0_c0_k a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> dflt ())
    else dflt ())
  | _ -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_exp(0,V0,1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: 0 *)
  let[@local] ok1 () =
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (1)) then p0_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); p0_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt) in
  (match pl_deref a0 with
   | `Int y -> if y == (Z.of_int (0)) then ok1 () else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); ok1 ()
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* fast path, the first argument known from the index: 0 *)
and p0_c0_k a0 a1 a2 (ctx:pl_context) cc alt =
  (* jit: clause => first_arg_known -- index matched the first argument: its step left out *)
      let[@local] slow () = p0_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: 1 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (1)) then p0_c0_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); p0_c0_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (`Int (Z.of_int (0)) : plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  poly_exp(V0,V1,V2):-V0/\1=:=0,!,V4 is V0>>1,poly_exp(V4,V1,V3),poly_mul(V3,V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk4 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: V4 is V0>>1 => inline_is(general,let_bound) -- result is a first occurrence *)
      (let v4 = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in
      (fun alt ->
      (* jit: poly_exp(V4,V1,V3) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: poly_mul(V3,V3,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: V4 is V0>>1 => inline_is(general,let_bound) -- result is a first occurrence *)
      (let v4 = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o3 ~me:Jit.me_is n1 n2)) :> plTerm) in
      (fun alt ->
      (* jit: poly_exp(V4,V1,V3) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: poly_mul(V3,V3,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)), cp)))) in (* jit: V0/\1=:=0 => inline_compare(general) *)
      (let n2 = (`Int (Z.of_int (0)) : is_number) in let n1 = (let n1 = (BasicArithmetic.num ~me:k__Arith_EQ_2 v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o5 ~me:k__Arith_EQ_2 n1 n2) in
  if BasicArithmetic.pl0_TEST_2 ~me:k__Arith_EQ_2 n1 (=) n2 then kk4 alt else plFail alt))

(* clause 2:  poly_exp(V0,V1,V2):-V4 is V0-1,poly_exp(V4,V1,V3),poly_mul(V1,V3,V2). *)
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
  let v3 = plFreshVar () in 
  (* jit: V4 is V0-1 => inline_is(int_fast_path,let_bound) -- result is a first occurrence *)
      (let v4 = (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> plIntTerm_of_z z
 | None -> let[@inline never] general () = (((let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o6 ~me:Jit.me_is n1 n2)) :> plTerm) in general ()) in
      (fun alt ->
      (* jit: poly_exp(V4,V1,V3) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: poly_mul(V1,V3,V2) => direct_call(p9) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt)


(* ==========================================================================
   user:test_poly/1

   %% clause 0:  test_poly(V0):-poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1)]),V1),poly_add(poly(z,[term(1,1)]),V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 ctx cc alt

(* clause 0:  test_poly(V0):-poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1)]),V1),poly_add(poly(z,[term(1,1)]),V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p1_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (* jit: poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1) ... => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k8) (k9) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: poly_add(poly(z,[term(1,1)]),V1,V0) => direct_call(p8) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k7) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-poly_exp(10,V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-poly_exp(10,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p4_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 (ctx:pl_context) cc alt =
  (* jit: poly_exp(10,V1,V0) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 ((`Int (Z.of_int (10)) : plTerm)) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:test_poly2/1

   %% clause 0:  test_poly2(V0):-V0=poly(y,[term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p7_c0 a0 ctx cc alt

(* clause 0:  test_poly2(V0):-V0=poly(y,[term(1,1)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p7_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: V0=poly(y,[term(1,1)]) => inline_unify *)
      (if pl_unify v0 k9 ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:test_poly1/1

   %% clause 0:  test_poly1(V0):-V0=poly(x,[term(0,1),term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p11_c0 a0 ctx cc alt

(* clause 0:  test_poly1(V0):-V0=poly(x,[term(0,1),term(1,1)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p11_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: V0=poly(x,[term(0,1),term(1,1)]) => inline_unify *)
      (if pl_unify v0 k8 ctx alt then cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0):-test_poly(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p12_c0 a0 ctx cc alt

(* clause 0:  data(V0):-test_poly(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: test_poly(V0) => direct_call(p1) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:test_poly3/1

   %% clause 0:  test_poly3(V0):-V0=poly(z,[term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p13_c0 a0 ctx cc alt

(* clause 0:  test_poly3(V0):-V0=poly(z,[term(1,1)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 (ctx:pl_context) cc alt =
  (* arg 1: V0 *)
  let v0 = a0 in
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: V0=poly(z,[term(1,1)]) => inline_unify *)
      (if pl_unify v0 k7 ctx alt then cc alt else plFail alt)

let () = Jit.register "fb61c240be73e8fd4df90e66adeda1a4" (fun () ->
  let batch = "fb61c240be73e8fd4df90e66adeda1a4" in
  Jit.install batch "user" "poly_exp" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "test_poly" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install batch "user" "term_mul" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "term_add" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "single_term_mul" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "mul_through" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "test_poly2" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install batch "user" "poly_add" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "poly_mul" 3 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "add_to_order_zero_term" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "test_poly1" 1 (fun args ctx cc alt -> p11 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install batch "user" "test_poly3" 1 (fun args ctx cc alt -> p13 args.(0) ctx cc alt);
  ())
