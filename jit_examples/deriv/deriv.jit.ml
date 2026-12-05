[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* x/x/x/x/x/x/x/x/x/x *)
let k1 : plTerm = ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
(* x *)
let k2 : plTerm = (`Atom "x" : plTerm)
let m3 = Jit.module_ "user"
(* x/x/x/x/x/x/x/x/x/x *)
let k4 : plTerm = ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
(* x *)
let k5 : plTerm = (`Atom "x" : plTerm)
(* x*x*x*x*x*x*x*x*x*x *)
let k6 : plTerm = ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
(* x *)
let k7 : plTerm = (`Atom "x" : plTerm)
(* x*x*x*x*x*x*x*x*x*x *)
let k8 : plTerm = ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
(* x *)
let k9 : plTerm = (`Atom "x" : plTerm)
(* log(log(log(log(log(log(log(log(log(log(x)))))))))) *)
let k10 : plTerm = ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| (`Atom "x" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* x *)
let k11 : plTerm = (`Atom "x" : plTerm)
(* log(log(log(log(log(log(log(log(log(log(x)))))))))) *)
let k12 : plTerm = ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| (`Atom "x" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* x *)
let k13 : plTerm = (`Atom "x" : plTerm)
(* 2 *)
let k26 : plTerm = (plIntTerm 2)
(* 2 *)
let k27 : plTerm = (plIntTerm 2)
(* 2 *)
let k28 : plTerm = (plIntTerm 2)
(* 2 *)
let k29 : plTerm = (plIntTerm 2)
let o31 = Jit.op2 "-"
let k32 : is_number = (Jit.num_const (plIntTerm 1))
let k33 : Z.t = (Z.of_string "1")
(* 1 *)
let k41 : plTerm = (plIntTerm 1)
(* 1 *)
let k42 : plTerm = (plIntTerm 1)
(* 0 *)
let k43 : plTerm = (plIntTerm 0)
(* 0 *)
let k44 : plTerm = (plIntTerm 0)
(* (x+1)*((x^2+2)*(x^3+3)) *)
let k45 : plTerm = ((pl_callable "*" [| ((pl_callable "+" [| (`Atom "x" : plTerm); (plIntTerm 1) |]) :> plTerm); ((pl_callable "*" [| ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm 2) |]) :> plTerm); (plIntTerm 2) |]) :> plTerm); ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm 3) |]) :> plTerm); (plIntTerm 3) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* x *)
let k46 : plTerm = (`Atom "x" : plTerm)
(* (x+1)*((x^2+2)*(x^3+3)) *)
let k47 : plTerm = ((pl_callable "*" [| ((pl_callable "+" [| (`Atom "x" : plTerm); (plIntTerm 1) |]) :> plTerm); ((pl_callable "*" [| ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm 2) |]) :> plTerm); (plIntTerm 2) |]) :> plTerm); ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm 3) |]) :> plTerm); (plIntTerm 3) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* x *)
let k48 : plTerm = (`Atom "x" : plTerm)



(* ==========================================================================
   user:d/3

   %% clause 0:  d(V1+V0,V2,V4+V3):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 1:  d(V1-V0,V2,V4-V3):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 2:  d(V1*V0,V2,V4*V0+V1*V3):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 3:  d(V1/V0,V2,(V4*V0-V1*V3)/V0^2):-!,d(V1,V2,V4),d(V0,V2,V3).
   %% clause 4:  d(V1^V0,V2,V4*V0*V1^V3):-!,V3isV0-1,d(V1,V2,V4).
   %% clause 5:  d(-V0,V1,-V2):-!,d(V0,V1,V2).
   %% clause 6:  d(exp(V0),V1,exp(V0)*V2):-!,d(V0,V1,V2).
   %% clause 7:  d(log(V0),V1,V2/V0):-!,d(V0,V1,V2).
   %% clause 8:  d(V0,V0,1):-!.
   %% clause 9:  d(V0,V1,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("*", 2) -> p4_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("+", 2) -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 1) -> p4_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 2) -> p4_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("/", 2) -> p4_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("^", 2) -> p4_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("exp", 1) -> p4_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("log", 1) -> p4_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt))
  | _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  d(V1+V0,V2,V4+V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1+V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("+", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4+V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("+", v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c0_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "+" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "+" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c0_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 1:  d(V1-V0,V2,V4-V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1-V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Pair (v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4-V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Pair (v4, v3) ->
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v4; v3 |]) :> plTerm); (Ok, v4, v3)
    | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c1_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c1_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 2:  d(V1*V0,V2,V4*V0+V1*V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1*V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("*", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "*" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "*" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4*V0+V1*V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("+", x14, x16) ->
        (let st, v4 = match pl_deref x14 with
          | `Compound2 ("*", v4, x15) ->
              (match Jit.unify_sync v0 x15 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v4; v0 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v3 = match pl_deref x16 with
          | `Compound2 ("*", x17, v3) ->
              (match Jit.unify_sync v1 x17 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v1; v3 |]) :> plTerm), v3)
          | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v3))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm), v4, v3)
    | t -> (Jit.compound_mismatch t "+" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c2_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "*" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "+" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c2_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 3:  d(V1/V0,V2,(V4*V0-V1*V3)/V0^2):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1/V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("/", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: (V4*V0-V1*V3)/V0^2 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("/", x18, x23) ->
        (let st, v4, v3 = match pl_deref x18 with
          | `Pair (x19, x21) ->
              (let st, v4 = match pl_deref x19 with
                | `Compound2 ("*", v4, x20) ->
                    (match Jit.unify_sync v0 x20 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v4))
                | `V _ as v ->
                    let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v4; v0 |]) :> plTerm), v4)
                | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              let st, v3 = match pl_deref x21 with
                | `Compound2 ("*", x22, v3) ->
                    (match Jit.unify_sync v1 x22 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v3))
                | `V _ as v ->
                    let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v1; v3 |]) :> plTerm), v3)
                | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v4, v3))
          | `V _ as v ->
              let v4 = plFreshVar () and v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm), v4, v3)
          | t -> (Jit.compound_mismatch t "-" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st = match pl_deref x23 with
          | `Compound2 ("^", x24, x25) ->
              (match Jit.unify_sync v0 x24 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x25 k26 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v0; k27 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "^" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v3))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| v0; k28 |]) :> plTerm) |]) :> plTerm), v4, v3)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c3_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| v0; k29 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c3_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 4:  d(V1^V0,V2,V4*V0*V1^V3):-!,V3isV0-1,d(V1,V2,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V1^V0 *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("^", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "^" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "^" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V4*V0*V1^V3 *)
  let st, v4, v3 = match pl_deref a2 with
    | `Compound2 ("*", x34, x36) ->
        (let st, v4 = match pl_deref x34 with
          | `Compound2 ("*", v4, x35) ->
              (match Jit.unify_sync v0 x35 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v4))
          | `V _ as v ->
              let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v4; v0 |]) :> plTerm), v4)
          | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        let st, v3 = match pl_deref x36 with
          | `Compound2 ("^", x37, v3) ->
              (match Jit.unify_sync v1 x37 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v3))
          | `V _ as v ->
              let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v1; v3 |]) :> plTerm), v3)
          | t -> (Jit.compound_mismatch t "^" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v3))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "^" [| v1; v3 |]) :> plTerm) |]) :> plTerm), v4, v3)
    | t -> (Jit.compound_mismatch t "*" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c4_body v1 v0 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "^" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "*" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "^" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c4_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk30 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k33) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk30 alt | _ -> flush_wakeups kk30 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k32 in o31 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk30 alt | _ -> flush_wakeups kk30 alt) else plFail alt) in general ()))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk30 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k33) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk30 alt | _ -> flush_wakeups kk30 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k32 in o31 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk30 alt | _ -> flush_wakeups kk30 alt) else plFail alt) in general ()))), cp)))

(* clause 5:  d(-V0,V1,-V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: -V0 *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("-", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "-" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c5_slow a0 a1 a2 ctx cc alt | Ok ->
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
  | Fail -> plFail alt | Slow -> p4_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c5_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "-" [| v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c5_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c5_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 6:  d(exp(V0),V1,exp(V0)*V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: exp(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("exp", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "exp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: exp(V0)*V2 *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("*", x38, v2) ->
        (let st = match pl_deref x38 with
          | `Compound1 ("exp", x39) ->
              (match Jit.unify_sync v0 x39 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 1 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "exp" [| v0 |]) :> plTerm); v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "*" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c6_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exp" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "*" [| ((pl_callable "exp" [| v0 |]) :> plTerm); v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c6_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c6_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 7:  d(log(V0),V1,V2/V0):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: log(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("log", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "log" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "log" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2/V0 *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("/", v2, x40) ->
        (match Jit.unify_sync v0 x40 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "/" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c7_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "log" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "/" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c7_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c7_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))

(* clause 8:  d(V0,V0,1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c8_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p4_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: 1 *)
  match Jit.match_atomic a2 k41 with
  | Fail -> plFail alt | Slow -> p4_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c8_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k42 (fun alt -> flush_wakeups (fun alt -> p4_c8_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c8_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  d(V0,V1,0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c9_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: 0 *)
  match Jit.match_atomic a2 k43 with
  | Fail -> plFail alt | Slow -> p4_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  p4_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k44 (fun alt -> flush_wakeups (fun alt -> p4_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c9_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:divide10/1

   %% clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 ctx cc alt

(* clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k4) (k5) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:times10/1

   %% clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 ctx cc alt

(* clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p2_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k8) (k9) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:log10/1

   %% clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 ctx cc alt

(* clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k12) (k13) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:ops8/1

   %% clause 0:  ops8(V0):-d((x+1)*((x^2+2)*(x^3+3)),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p6_c0 a0 ctx cc alt

(* clause 0:  ops8(V0):-d((x+1)*((x^2+2)*(x^3+3)),x,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p6_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k47) (k48) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V4 *)
  let v4 = a0 in
  (* arg 2: quad(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a1 with
    | `CompoundN ("quad", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "quad" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 ctx cc alt | Ok ->
  p1_c0_body v4 v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v4 (fun alt -> Jit.unify a1 ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v4 v0 v1 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v4 v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p5_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "6c515cb118bfd62b8c5eca1225a9e2ea" (fun () ->
  let batch = "6c515cb118bfd62b8c5eca1225a9e2ea" in
  Jit.install batch "user" "divide10" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "times10" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "log10" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "d" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "ops8" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  ())
