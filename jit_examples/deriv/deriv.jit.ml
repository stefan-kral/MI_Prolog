[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* x/x/x/x/x/x/x/x/x/x *)
let k1 : plTerm = (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Compound2 ("/", (`Atom "x" : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm)
let m2 = Jit.module_ "user"
(* x*x*x*x*x*x*x*x*x*x *)
let k3 : plTerm = (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Compound2 ("*", (`Atom "x" : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm), (`Atom "x" : plTerm)) : plTerm)
(* log(log(log(log(log(log(log(log(log(log(x)))))))))) *)
let k4 : plTerm = (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Compound1 ("log", (`Atom "x" : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let o18 = Jit.op2 "-"
(* (x+1)*((x^2+2)*(x^3+3)) *)
let k26 : plTerm = (`Compound2 ("*", (`Compound2 ("+", (`Atom "x" : plTerm), (`Int (Z.of_int (1)) : plTerm)) : plTerm), (`Compound2 ("*", (`Compound2 ("+", (`Compound2 ("^", (`Atom "x" : plTerm), (`Int (Z.of_int (2)) : plTerm)) : plTerm), (`Int (Z.of_int (2)) : plTerm)) : plTerm), (`Compound2 ("+", (`Compound2 ("^", (`Atom "x" : plTerm), (`Int (Z.of_int (3)) : plTerm)) : plTerm), (`Int (Z.of_int (3)) : plTerm)) : plTerm)) : plTerm)) : plTerm)



(* ==========================================================================
   user:d/3

   %% clause 0:  d(V1+V0,V2,V4+V3):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 1:  d(V1-V0,V2,V4-V3):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 2:  d(V1*V0,V2,V4*V0+V1*V3):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 3:  d(V1/V0,V2,(V4*V0-V1*V3)/V0^2):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 4:  d(V1^V0,V2,V4*V0*V1^V3):-!,V3 is V0-1,d(V1,V2,V4).
   %% clause 5:  d(-V0,V1,-V2):-!,d(V0,V1,V2).
   %% clause 6:  d(exp(V0),V1,exp(V0)*V2):-!,d(V0,V1,V2).
   %% clause 7:  d(log(V0),V1,V2/V0):-!,d(V0,V1,V2).
   %% clause 8:  d(V0,V0,1):-!.
   %% clause 9:  d(V0,V1,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c2_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c3_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c4_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c5_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c6_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c7_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8_slow a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9_slow a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt) | [] ->
  (* jit: entry => first_arg_indexing *)
      match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("*", 2) -> p4_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("+", 2) -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 1) -> p4_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 2) -> p4_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("/", 2) -> p4_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("^", 2) -> p4_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("exp", 1) -> p4_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("log", 1) -> p4_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt))
  | _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  d(V1+V0,V2,V4+V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c0_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1+V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("+", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4+V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("+", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c0_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "+" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "+" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 1:  d(V1-V0,V2,V4-V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c1_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1-V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Pair (v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4-V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Pair (v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c1_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 2:  d(V1*V0,V2,V4*V0+V1*V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c2_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1*V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("*", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "*" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "*" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4*V0+V1*V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("+", x5, x7) ->
        (let st, v4 = match pl_deref x5 with
          | `Compound2 ("*", v4, x6) ->
              (((Jit.unify_sync v0 x6), v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v4; v0 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v3 = match pl_deref x7 with
          | `Compound2 ("*", x8, v3) ->
              (((Jit.unify_sync v1 x8), v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v1; v3 |]) :> plTerm), v3)
          | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
        (st, v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm), v4, v3)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c2_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "*" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "+" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c2_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 3:  d(V1/V0,V2,(V4*V0-V1*V3)/V0^2):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c3_slow a0 a1 a2 ctx cc alt in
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
  (* arg 3: (V4*V0-V1*V3)/V0^2 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("/", x9, x14) ->
        (let st, v4, v3 = match pl_deref x9 with
          | `Pair (x10, x12) ->
              (let st, v4 = match pl_deref x10 with
                | `Compound2 ("*", v4, x11) ->
                    (((Jit.unify_sync v0 x11), v4))
                | `V _ as v ->
                    let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v4; v0 |]) :> plTerm), v4)
                | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              let st, v3 = match pl_deref x12 with
                | `Compound2 ("*", x13, v3) ->
                    (((Jit.unify_sync v1 x13), v3))
                | `V _ as v ->
                    let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v1; v3 |]) :> plTerm), v3)
                | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
              (st, v4, v3))
          | `V _ as v ->
              let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm), v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        ((match pl_deref x14 with
          | `Compound2 ("^", x15, x16) ->
              (match Jit.unify_sync v0 x15 with (Fail | Slow) as st -> st | Ok ->
              Jit.match_small_int x16 (`Int (Z.of_int (2)) : plTerm) (Z.of_int (2)))
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "^" 2), v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) |]) :> plTerm), v4, v3)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c3_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| v0; (`Int (Z.of_int (2)) : plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c3_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: d(V0,V2,V3) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 4:  d(V1^V0,V2,V4*V0*V1^V3):-!,V3 is V0-1,d(V1,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c4_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V1^V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("^", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) in Jit.bind_plain (v :> plTerm) ((pl_callable "^" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "^" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4*V0*V1^V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("*", x19, x21) ->
        (let st, v4 = match pl_deref x19 with
          | `Compound2 ("*", v4, x20) ->
              (((Jit.unify_sync v0 x20), v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v4; v0 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v3 = match pl_deref x21 with
          | `Compound2 ("^", x22, v3) ->
              (((Jit.unify_sync v1 x22), v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v1; v3 |]) :> plTerm), v3)
          | t -> (Jit.compound_mismatch t "^" 2, Jit.nil) in
        (st, v4, v3))
    | `V _ as v ->
        let id = Jit.fresh_ids 2 in let v4 = plFreeVarWithID id and v3 = plFreeVarWithID (id + 1) in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "^" [| v1; v3 |]) :> plTerm) |]) :> plTerm), v4, v3)
    | t -> (Jit.compound_mismatch t "*" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c4_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v1 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v4 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 ((pl_callable "^" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "*" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "^" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c4_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk17 = (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3 is V0-1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o18 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt) in general ()))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk17 = (fun alt ->
      (* jit: d(V1,V2,V4) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (* jit: V3 is V0-1 => inline_is(int_fast_path,unified) *)
      (match (try Some (Z.sub (Jit.int_of v0) (Z.of_int (1))) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (`Int (Z.of_int (1)) : is_number) in o18 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk17 alt | _ -> flush_wakeups kk17 alt) else plFail alt) in general ()))), cp)))

(* clause 5:  d(-V0,V1,-V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c5_slow a0 a1 a2 ctx cc alt in
  (* arg 1: -V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("-", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: -V2 *)
  let st, v2 = match pl_deref a2 with
    | `Compound1 ("-", v2) ->
        (Ok, v2)
    | `V _ as v ->
        let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v2 |]) :> plTerm); (Ok, v2)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c5_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "-" [| v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c5_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c5_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 6:  d(exp(V0),V1,exp(V0)*V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c6_slow a0 a1 a2 ctx cc alt in
  (* arg 1: exp(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("exp", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "exp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: exp(V0)*V2 *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("*", x23, v2) ->
        (((match pl_deref x23 with
          | `Compound1 ("exp", x24) ->
              (Jit.unify_sync v0 x24)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 1), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "exp" [| v0 |]) :> plTerm); v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c6_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "exp" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "*" [| ((pl_callable "exp" [| v0 |]) :> plTerm); v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c6_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c6_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 7:  d(log(V0),V1,V2/V0):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c7_slow a0 a1 a2 ctx cc alt in
  (* arg 1: log(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("log", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "log" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "log" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2/V0 *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("/", v2, x25) ->
        (((Jit.unify_sync v0 x25), v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p4_c7_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 3 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) in 
  Jit.unify a0 ((pl_callable "log" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "/" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c7_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c7_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (* jit: d(V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (* jit: d(V0,V1,V2) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 8:  d(V0,V0,1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c8_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  (* arg 3: 1 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (1)) then p4_c8_body v0 ctx cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (1)) : plTerm); p4_c8_body v0 ctx cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (`Int (Z.of_int (1)) : plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c8_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c8_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  d(V0,V1,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  let[@local] slow () = p4_c9_slow a0 a1 a2 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: 0 *)
  (match pl_deref a2 with
   | `Int y -> if y == (Z.of_int (0)) then cc alt else plFail alt
   | `V _ as v -> Jit.bind_plain (v :> plTerm) (`Int (Z.of_int (0)) : plTerm); cc alt
   | `AV _ | `Mut _ -> slow ()
   | _ -> plFail alt)
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 2 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (`Int (Z.of_int (0)) : plTerm) (fun alt -> flush_wakeups cc alt) alt) alt) alt


(* ==========================================================================
   user:divide10/1

   %% clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p0_c0 a0 ctx cc alt

(* clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p0_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: d(x/x/x/x/x/x/x/x/x/x,x,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k1) ((`Atom "x" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:times10/1

   %% clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p2_c0 a0 ctx cc alt

(* clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p2_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: d(x*x*x*x*x*x*x*x*x*x,x,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k3) ((`Atom "x" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:log10/1

   %% clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p3_c0 a0 ctx cc alt

(* clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p3_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k4) ((`Atom "x" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:ops8/1

   %% clause 0:  ops8(V0):-d((x+1)*((x^2+2)*(x^3+3)),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p6_c0 a0 ctx cc alt

(* clause 0:  ops8(V0):-d((x+1)*((x^2+2)*(x^3+3)),x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  let[@local] slow () = p6_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  (* jit: d((x+1)*((x^2+2)*(x^3+3)),x,V0) => direct_call(p4) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k26) ((`Atom "x" : plTerm)) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* jit: entry => no_indexing -- every first argument has the same candidates *)
      p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  let[@local] slow () = p1_c0_slow a0 a1 ctx cc alt in
  (* arg 1: V4 *)
  let v4 = a0 in
  (* arg 2: quad(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a1 with
    | `CompoundN ("quad", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let id = Jit.fresh_ids 4 in let v0 = plFreeVarWithID id and v1 = plFreeVarWithID (id + 1) and v2 = plFreeVarWithID (id + 2) and v3 = plFreeVarWithID (id + 3) in Jit.bind_plain (v :> plTerm) ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "quad" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> slow () | Ok ->
  p1_c0_body v4 v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let id = Jit.fresh_ids 5 in let v4 = plFreeVarWithID id and v0 = plFreeVarWithID (id + 1) and v1 = plFreeVarWithID (id + 2) and v2 = plFreeVarWithID (id + 3) and v3 = plFreeVarWithID (id + 4) in 
  Jit.unify a0 v4 (fun alt -> Jit.unify a1 ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v4 v0 v1 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v4 v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (* jit: ops8(V0) => direct_call(p6) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: divide10(V1) => direct_call(p0) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: log10(V2) => direct_call(p3) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (* jit: times10(V3) => direct_call(p2) *)
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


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
  let[@local] slow () = p5_c0_slow a0 ctx cc alt in
  (* arg 1: V0 *)
  let v0 = a0 in
  cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups cc alt) alt

let () = Jit.register "8cebf214769f21f175718784ea565433" (fun () ->
  let batch = "8cebf214769f21f175718784ea565433" in
  Jit.install batch "user" "divide10" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "times10" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "log10" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "d" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "ops8" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  ())
