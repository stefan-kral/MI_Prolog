[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k2 : plTerm = (`Atom "x" : plTerm)
let m3 = Jit.module_ "user"
let k4 : plTerm = ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k5 : plTerm = (`Atom "x" : plTerm)
let k10 : plTerm = ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k11 : plTerm = (`Atom "x" : plTerm)
let k12 : plTerm = ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k13 : plTerm = (`Atom "x" : plTerm)
let k14 : plTerm = ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| (`Atom "x" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k15 : plTerm = (`Atom "x" : plTerm)
let k16 : plTerm = ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| (`Atom "x" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k17 : plTerm = (`Atom "x" : plTerm)
let k46 : plTerm = (plIntTerm (2))
let k47 : plTerm = (plIntTerm (2))
let k48 : plTerm = (plIntTerm (2))
let k49 : plTerm = (plIntTerm (2))
let k50 : Z.t = (Z.of_string "1")
let k52 : plTerm = (plIntTerm (1))
let r53 = Jit.find_ref "user" "is" 2
let k71 : plTerm = (plIntTerm (1))
let k72 : plTerm = (plIntTerm (1))
let k73 : plTerm = (plIntTerm (0))
let k74 : plTerm = (plIntTerm (0))
let k75 : plTerm = ((pl_callable "*" [| ((pl_callable "+" [| (`Atom "x" : plTerm); (plIntTerm (1)) |]) :> plTerm); ((pl_callable "*" [| ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (2)) |]) :> plTerm); (plIntTerm (2)) |]) :> plTerm); ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (3)) |]) :> plTerm); (plIntTerm (3)) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k76 : plTerm = (`Atom "x" : plTerm)
let k77 : plTerm = ((pl_callable "*" [| ((pl_callable "+" [| (`Atom "x" : plTerm); (plIntTerm (1)) |]) :> plTerm); ((pl_callable "*" [| ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (2)) |]) :> plTerm); (plIntTerm (2)) |]) :> plTerm); ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (3)) |]) :> plTerm); (plIntTerm (3)) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k78 : plTerm = (`Atom "x" : plTerm)


let rec jit_group0 () = ()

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
and p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("*", 2) -> p4_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("+", 2) -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 1) -> p4_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 2) -> p4_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("/", 2) -> p4_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("^", 2) -> p4_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("exp", 1) -> p4_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("log", 1) -> p4_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt))
  | _ -> p4_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c9 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  d(V1+V0,V2,V4+V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("+", x18, x19) -> let s = (rv1 := x18; 1) in if s <> 1 then s else let s = (rv0 := x19; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("+", x20, x21) -> let s = (rv4 := x20; 1) in if s <> 1 then s else let s = (rv3 := x21; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    p4_c0_body v1 v0 v2 v4 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 a2 ctx cc alt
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
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Pair (x22, x23) -> let s = (rv1 := x22; 1) in if s <> 1 then s else let s = (rv0 := x23; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Pair (x24, x25) -> let s = (rv4 := x24; 1) in if s <> 1 then s else let s = (rv3 := x25; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    p4_c1_body v1 v0 v2 v4 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 a1 a2 ctx cc alt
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
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("*", x26, x27) -> let s = (rv1 := x26; 1) in if s <> 1 then s else let s = (rv0 := x27; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "*" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("+", x28, x29) -> let s = (match pl_deref x28 with
  | `Compound2 ("*", x30, x31) -> let s = (rv4 := x30; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x31) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else let s = (match pl_deref x29 with
  | `Compound2 ("*", x32, x33) -> let s = (Jit.unify_sync !rv1 x32) in if s <> 1 then s else let s = (rv3 := x33; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    p4_c2_body v1 v0 v2 v4 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c2_slow a0 a1 a2 ctx cc alt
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
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("/", x34, x35) -> let s = (rv1 := x34; 1) in if s <> 1 then s else let s = (rv0 := x35; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("/", x36, x37) -> let s = (match pl_deref x36 with
  | `Pair (x38, x39) -> let s = (match pl_deref x38 with
  | `Compound2 ("*", x40, x41) -> let s = (rv4 := x40; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x41) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else let s = (match pl_deref x39 with
  | `Compound2 ("*", x42, x43) -> let s = (Jit.unify_sync !rv1 x42) in if s <> 1 then s else let s = (rv3 := x43; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else let s = (match pl_deref x37 with
  | `Compound2 ("^", x44, x45) -> let s = (Jit.unify_sync !rv0 x44) in if s <> 1 then s else let s = (match pl_deref x45 with `V _ as v -> Jit.bind_plain (v :> plTerm) k46; 1 | t -> Jit.atomic_status t k46) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| !rv0; k47 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| !rv0; k48 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    p4_c3_body v1 v0 v2 v4 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| v0; k49 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c3_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))

(* clause 4:  d(V1^V0,V2,V4*V0*V1^V3):-!,V3isV0-1,d(V1,V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("^", x54, x55) -> let s = (rv1 := x54; 1) in if s <> 1 then s else let s = (rv0 := x55; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "^" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("*", x56, x57) -> let s = (match pl_deref x56 with
  | `Compound2 ("*", x58, x59) -> let s = (rv4 := x58; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x59) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else let s = (match pl_deref x57 with
  | `Compound2 ("^", x60, x61) -> let s = (Jit.unify_sync !rv1 x60) in if s <> 1 then s else let s = (rv3 := x61; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "^" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    p4_c4_body v1 v0 v2 v4 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "^" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "*" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "^" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p4_c4_body v1 v0 v2 v4 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body v1 v0 v2 v4 v3 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk51 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k50) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk51 alt) alt
 | None -> !r53 [| v3; ((pl_callable "-" [| v0; k52 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk51 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk51 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k50) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk51 alt) alt
 | None -> !r53 [| v3; ((pl_callable "-" [| v0; k52 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk51 alt) alt))), cp)))

(* clause 5:  d(-V0,V1,-V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c5_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("-", x62) -> let s = (rv0 := x62; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("-", x63) -> let s = (rv2 := x63; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    p4_c5_body v0 v1 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c5_slow a0 a1 a2 ctx cc alt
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
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c6_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("exp", x64) -> let s = (rv0 := x64; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "exp" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("*", x65, x66) -> let s = (match pl_deref x65 with
  | `Compound1 ("exp", x67) -> let s = (Jit.unify_sync !rv0 x67) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exp" 1) in if s <> 1 then s else let s = (rv2 := x66; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "exp" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    p4_c6_body v0 v1 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c6_slow a0 a1 a2 ctx cc alt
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
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c7_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("log", x68) -> let s = (rv0 := x68; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "log" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "log" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("/", x69, x70) -> let s = (rv2 := x69; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x70) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    p4_c7_body v0 v1 v2 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c7_slow a0 a1 a2 ctx cc alt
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
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c8_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k71; 1 | t -> Jit.atomic_status t k71) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p4_c8_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c8_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k72 (fun alt -> flush_wakeups (fun alt -> p4_c8_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c8_body v0 (ctx:pl_context) cc alt =
  
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  d(V0,V1,0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c9_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k73; 1 | t -> Jit.atomic_status t k73) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    p4_c9_body v0 v1 ctx cc alt end
  else if st = 0 then plFail alt
  else p4_c9_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k74 (fun alt -> flush_wakeups (fun alt -> p4_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c9_body v0 v1 (ctx:pl_context) cc alt =
  
  cc alt

let rec jit_group1 () = ()

(* ==========================================================================
   user:divide10/1

   %% clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 ctx cc alt
  | `Nil _ -> p0_c0 a0 ctx cc alt
  | #is_CONS -> p0_c0 a0 ctx cc alt
  | `Atom s -> p0_c0 a0 ctx cc alt
  | `Int z -> p0_c0 a0 ctx cc alt
  | #is_compound as c -> p0_c0 a0 ctx cc alt
  | _ -> p0_c0 a0 ctx cc alt

(* clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p0_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k4) (k5) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group2 () = ()

(* ==========================================================================
   user:times10/1

   %% clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc alt
  | `Nil _ -> p2_c0 a0 ctx cc alt
  | #is_CONS -> p2_c0 a0 ctx cc alt
  | `Atom s -> p2_c0 a0 ctx cc alt
  | `Int z -> p2_c0 a0 ctx cc alt
  | #is_compound as c -> p2_c0 a0 ctx cc alt
  | _ -> p2_c0 a0 ctx cc alt

(* clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p2_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k12) (k13) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group3 () = ()

(* ==========================================================================
   user:log10/1

   %% clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 ctx cc alt
  | `Nil _ -> p3_c0 a0 ctx cc alt
  | #is_CONS -> p3_c0 a0 ctx cc alt
  | `Atom s -> p3_c0 a0 ctx cc alt
  | `Int z -> p3_c0 a0 ctx cc alt
  | #is_compound as c -> p3_c0 a0 ctx cc alt
  | _ -> p3_c0 a0 ctx cc alt

(* clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p3_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k16) (k17) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group4 () = ()

(* ==========================================================================
   user:ops8/1

   %% clause 0:  ops8(V0):-d((x+1)*((x^2+2)*(x^3+3)),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc alt
  | `Nil _ -> p6_c0 a0 ctx cc alt
  | #is_CONS -> p6_c0 a0 ctx cc alt
  | `Atom s -> p6_c0 a0 ctx cc alt
  | `Int z -> p6_c0 a0 ctx cc alt
  | #is_compound as c -> p6_c0 a0 ctx cc alt
  | _ -> p6_c0 a0 ctx cc alt

(* clause 0:  ops8(V0):-d((x+1)*((x^2+2)*(x^3+3)),x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p6_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 (ctx:pl_context) cc alt =
  
  (if not !limits_active || limits_check (ctx.depth + 1) then p4 (k77) (k78) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

let rec jit_group5 () = ()

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 ctx cc alt
  | `Nil _ -> p1_c0 a0 a1 ctx cc alt
  | #is_CONS -> p1_c0 a0 a1 ctx cc alt
  | `Atom s -> p1_c0 a0 a1 ctx cc alt
  | `Int z -> p1_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p1_c0 a0 a1 ctx cc alt
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  let rv4 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv4 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("quad", xs) when Array.length xs = 4 -> let x6 = xs.(0) in let x7 = xs.(1) in let x8 = xs.(2) in let x9 = xs.(3) in let s = (rv0 := x6; 1) in if s <> 1 then s else let s = (rv1 := x7; 1) in if s <> 1 then s else let s = (rv2 := x8; 1) in if s <> 1 then s else let s = (rv3 := x9; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "quad" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "quad" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v4 = !rv4 in let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    p1_c0_body v4 v0 v1 v2 v3 ctx cc alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 ctx cc alt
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

let rec jit_group6 () = ()

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc alt
  | `Nil _ -> p5_c0 a0 ctx cc alt
  | #is_CONS -> p5_c0 a0 ctx cc alt
  | `Atom s -> p5_c0 a0 ctx cc alt
  | `Int z -> p5_c0 a0 ctx cc alt
  | #is_compound as c -> p5_c0 a0 ctx cc alt
  | _ -> p5_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    p5_c0_body v0 ctx cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 (ctx:pl_context) cc alt =
  
  cc alt

let () = Jit.register "fbe0968d581e995210260729c4de2203" (fun () ->
  let batch = "fbe0968d581e995210260729c4de2203" in
  Jit.install batch "user" "divide10" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "times10" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install batch "user" "log10" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install batch "user" "d" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install batch "user" "ops8" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  ())
