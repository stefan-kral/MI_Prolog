[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k2 : plTerm = (`Atom "x" : plTerm)
let m3 = Jit.module_ "user"
let k4 : plTerm = ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| ((pl_callable "*" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k5 : plTerm = (`Atom "x" : plTerm)
let k6 : plTerm = ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| (`Atom "x" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k7 : plTerm = (`Atom "x" : plTerm)
let k8 : plTerm = ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| ((pl_callable "log" [| (`Atom "x" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k9 : plTerm = (`Atom "x" : plTerm)
let k38 : plTerm = (plIntTerm (2))
let k39 : plTerm = (plIntTerm (2))
let k40 : plTerm = (plIntTerm (2))
let k41 : plTerm = (plIntTerm (2))
let k42 : Z.t = (Z.of_string "1")
let k44 : plTerm = (plIntTerm (1))
let r45 = Jit.find_ref "user" "is" 2
let k63 : plTerm = (plIntTerm (1))
let k64 : plTerm = (plIntTerm (1))
let k65 : plTerm = (plIntTerm (0))
let k66 : plTerm = (plIntTerm (0))
let k67 : plTerm = ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k68 : plTerm = (`Atom "x" : plTerm)
let k69 : plTerm = ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| ((pl_callable "/" [| (`Atom "x" : plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm); (`Atom "x" : plTerm) |]) :> plTerm)
let k70 : plTerm = (`Atom "x" : plTerm)
let k75 : plTerm = ((pl_callable "*" [| ((pl_callable "+" [| (`Atom "x" : plTerm); (plIntTerm (1)) |]) :> plTerm); ((pl_callable "*" [| ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (2)) |]) :> plTerm); (plIntTerm (2)) |]) :> plTerm); ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (3)) |]) :> plTerm); (plIntTerm (3)) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k76 : plTerm = (`Atom "x" : plTerm)
let k77 : plTerm = ((pl_callable "*" [| ((pl_callable "+" [| (`Atom "x" : plTerm); (plIntTerm (1)) |]) :> plTerm); ((pl_callable "*" [| ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (2)) |]) :> plTerm); (plIntTerm (2)) |]) :> plTerm); ((pl_callable "+" [| ((pl_callable "^" [| (`Atom "x" : plTerm); (plIntTerm (3)) |]) :> plTerm); (plIntTerm (3)) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
let k78 : plTerm = (`Atom "x" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:times10/1

   %% clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0).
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

(* clause 0:  times10(V0):-d(x*x*x*x*x*x*x*x*x*x,x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k4) (k5) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k4) (k5) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

(* ==========================================================================
   user:log10/1

   %% clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 ctx cc alt
  | `Nil _ -> p1_c0 a0 ctx cc alt
  | #is_CONS -> p1_c0 a0 ctx cc alt
  | `Atom s -> p1_c0 a0 ctx cc alt
  | `Int z -> p1_c0 a0 ctx cc alt
  | #is_compound as c -> p1_c0 a0 ctx cc alt
  | _ -> p1_c0 a0 ctx cc alt

(* clause 0:  log10(V0):-d(log(log(log(log(log(log(log(log(log(log(x)))))))))),x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k8) (k9) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k8) (k9) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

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
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("*", 2) -> p2_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("+", 2) -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 1) -> p2_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("-", 2) -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("/", 2) -> p2_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("^", 2) -> p2_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("exp", 1) -> p2_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | ("log", 1) -> p2_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt))
  | _ -> p2_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c9 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  d(V1+V0,V2,V4+V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("+", x10, x11) -> let s = (rv1 := x10; 1) in if s <> 1 then s else let s = (rv0 := x11; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("+", x12, x13) -> let s = (rv4 := x12; 1) in if s <> 1 then s else let s = (rv3 := x13; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "+" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "+" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "+" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 1:  d(V1-V0,V2,V4-V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Pair (x14, x15) -> let s = (rv1 := x14; 1) in if s <> 1 then s else let s = (rv0 := x15; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Pair (x16, x17) -> let s = (rv4 := x16; 1) in if s <> 1 then s else let s = (rv3 := x17; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "-" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "-" [| v4; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 2:  d(V1*V0,V2,V4*V0+V1*V3):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("*", x18, x19) -> let s = (rv1 := x18; 1) in if s <> 1 then s else let s = (rv0 := x19; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "*" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("+", x20, x21) -> let s = (match pl_deref x20 with
  | `Compound2 ("*", x22, x23) -> let s = (rv4 := x22; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x23) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else let s = (match pl_deref x21 with
  | `Compound2 ("*", x24, x25) -> let s = (Jit.unify_sync !rv1 x24) in if s <> 1 then s else let s = (rv3 := x25; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "*" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "+" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 3:  d(V1/V0,V2,(V4*V0-V1*V3)/V0^2):-!,d(V1,V2,V4),d(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("/", x26, x27) -> let s = (rv1 := x26; 1) in if s <> 1 then s else let s = (rv0 := x27; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "/" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("/", x28, x29) -> let s = (match pl_deref x28 with
  | `Pair (x30, x31) -> let s = (match pl_deref x30 with
  | `Compound2 ("*", x32, x33) -> let s = (rv4 := x32; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x33) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else let s = (match pl_deref x31 with
  | `Compound2 ("*", x34, x35) -> let s = (Jit.unify_sync !rv1 x34) in if s <> 1 then s else let s = (rv3 := x35; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "-" 2) in if s <> 1 then s else let s = (match pl_deref x29 with
  | `Compound2 ("^", x36, x37) -> let s = (Jit.unify_sync !rv0 x36) in if s <> 1 then s else let s = (match pl_deref x37 with `V _ as v -> Jit.bind_plain (v :> plTerm) k38; 1 | t -> Jit.atomic_status t k38) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| !rv0; k39 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "*" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| !rv0; k40 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "/" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "/" [| ((pl_callable "-" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "*" [| v1; v3 |]) :> plTerm) |]) :> plTerm); ((pl_callable "^" [| v0; k41 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 4:  d(V1^V0,V2,V4*V0*V1^V3):-!,V3isV0-1,d(V1,V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("^", x46, x47) -> let s = (rv1 := x46; 1) in if s <> 1 then s else let s = (rv0 := x47; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "^" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("*", x48, x49) -> let s = (match pl_deref x48 with
  | `Compound2 ("*", x50, x51) -> let s = (rv4 := x50; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x51) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else let s = (match pl_deref x49 with
  | `Compound2 ("^", x52, x53) -> let s = (Jit.unify_sync !rv1 x52) in if s <> 1 then s else let s = (rv3 := x53; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "*" [| !rv4; !rv0 |]) :> plTerm); ((pl_callable "^" [| !rv1; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k42) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk43 alt) alt
 | None -> !r45 [| v3; ((pl_callable "-" [| v0; k44 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk43 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k42) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk43 alt) alt
 | None -> !r45 [| v3; ((pl_callable "-" [| v0; k44 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk43 alt) alt))), cp))) end
  else if st = 0 then plFail alt
  else p2_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "^" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "*" [| ((pl_callable "*" [| v4; v0 |]) :> plTerm); ((pl_callable "^" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k42) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk43 alt) alt
 | None -> !r45 [| v3; ((pl_callable "-" [| v0; k44 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk43 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk43 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k42) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk43 alt) alt
 | None -> !r45 [| v3; ((pl_callable "-" [| v0; k44 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk43 alt) alt))), cp)))) alt) alt) alt) alt

(* clause 5:  d(-V0,V1,-V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("-", x54) -> let s = (rv0 := x54; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound1 ("-", x55) -> let s = (rv2 := x55; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "-" [| !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "-" 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c5_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "-" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 ((pl_callable "-" [| v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 6:  d(exp(V0),V1,exp(V0)*V2):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c6_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("exp", x56) -> let s = (rv0 := x56; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "exp" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("*", x57, x58) -> let s = (match pl_deref x57 with
  | `Compound1 ("exp", x59) -> let s = (Jit.unify_sync !rv0 x59) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "exp" 1) in if s <> 1 then s else let s = (rv2 := x58; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| ((pl_callable "exp" [| !rv0 |]) :> plTerm); !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "*" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c6_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "exp" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 ((pl_callable "*" [| ((pl_callable "exp" [| v0 |]) :> plTerm); v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 7:  d(log(V0),V1,V2/V0):-!,d(V0,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c7_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("log", x60) -> let s = (rv0 := x60; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "log" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "log" 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("/", x61, x62) -> let s = (rv2 := x61; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x62) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "/" [| !rv2; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "/" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p2_c7_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "log" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 ((pl_callable "/" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 8:  d(V0,V0,1):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c8_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k63; 1 | t -> Jit.atomic_status t k63) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p2_c8_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 k64 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 9:  d(V0,V1,0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c9_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k65; 1 | t -> Jit.atomic_status t k65) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c9_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 k66 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:divide10/1

   %% clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0).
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

(* clause 0:  divide10(V0):-d(x/x/x/x/x/x/x/x/x/x,x,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k69) (k70) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k69) (k70) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc alt
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c0 a0 a1 ctx cc alt
  | `Atom s -> p4_c0 a0 a1 ctx cc alt
  | `Int z -> p4_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p4_c0 a0 a1 ctx cc alt
  | _ -> p4_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V4,quad(V0,V1,V2,V3)):-ops8(V0),divide10(V1),log10(V2),times10(V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv4 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv4 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("quad", xs) when Array.length xs = 4 -> let x71 = xs.(0) in let x72 = xs.(1) in let x73 = xs.(2) in let x74 = xs.(3) in let s = (rv0 := x71; 1) in if s <> 1 then s else let s = (rv1 := x72; 1) in if s <> 1 then s else let s = (rv2 := x73; 1) in if s <> 1 then s else let s = (rv3 := x74; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "quad" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "quad" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v4 = !rv4 in let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v4 (fun alt -> plUnify a1 ((pl_callable "quad" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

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
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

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
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k77) (k78) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (k77) (k78) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

let () = Jit.register "a96f1e67a6c3b653d57011881985e44b" (fun () ->
  Jit.install "user" "times10" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install "user" "log10" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install "user" "d" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "divide10" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install "user" "ops8" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  ())
