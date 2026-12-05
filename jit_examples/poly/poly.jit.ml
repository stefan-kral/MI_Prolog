[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = (plIntTerm (0))
let k2 : plTerm = (plIntTerm (1))
let k3 : plTerm = (plIntTerm (0))
let k4 : plTerm = (plIntTerm (1))
let m5 = Jit.module_ "user"
let k6 : plTerm = (plIntTerm (1))
let r7 = Jit.find_ref "user" "is" 2
let k8 : Z.t = (Z.of_string "0")
let k9 : plTerm = (plIntTerm (1))
let k10 : plTerm = (plIntTerm (0))
let r11 = Jit.find_ref "user" "=:=" 2
let k12 : Z.t = (Z.of_string "1")
let k14 : plTerm = (plIntTerm (1))
let k15 : Z.t = (Z.of_string "0")
let k16 : Z.t = (Z.of_string "0")
let k17 : Z.t = (Z.of_string "0")
let k18 : Z.t = (Z.of_string "0")
let k19 : Z.t = (Z.of_string "0")
let k20 : Z.t = (Z.of_string "0")
let k21 : Z.t = (Z.of_string "0")
let k22 : Z.t = (Z.of_string "0")
let k23 : Z.t = (Z.of_string "0")
let k24 : plTerm = ((pl_callable "poly" [| (`Atom "z" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm) |]) :> plTerm)
let k25 : plTerm = ((pl_callable "poly" [| (`Atom "z" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm) |]) :> plTerm)
let k26 : plTerm = ((pl_callable "poly" [| (`Atom "x" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (0)); (plIntTerm (1)) |]) :> plTerm), (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm) |]) :> plTerm)
let k27 : plTerm = ((pl_callable "poly" [| (`Atom "y" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm) |]) :> plTerm)
let k28 : plTerm = ((pl_callable "poly" [| (`Atom "x" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (0)); (plIntTerm (1)) |]) :> plTerm), (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm) |]) :> plTerm)
let k29 : plTerm = ((pl_callable "poly" [| (`Atom "y" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm) |]) :> plTerm)
let r45 = Jit.find_ref "user" "<" 2
let k66 : plTerm = (plIntTerm (10))
let k67 : plTerm = (plIntTerm (10))
let k87 : plTerm = ((pl_callable "poly" [| (`Atom "y" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm) |]) :> plTerm)
let r94 = Jit.find_ref "user" "@<" 2
let k133 : plTerm = (plIntTerm (0))
let k134 : plTerm = (plIntTerm (0))
let k135 : plTerm = (plIntTerm (0))
let k140 : plTerm = (plIntTerm (0))
let k141 : plTerm = (plIntTerm (0))
let k142 : plTerm = (plIntTerm (0))
let k143 : plTerm = (plIntTerm (0))
let k144 : plTerm = (plIntTerm (0))
let k149 : plTerm = (plIntTerm (0))
let k150 : plTerm = (plIntTerm (0))
let k151 : plTerm = (plIntTerm (0))
let k152 : plTerm = (plIntTerm (0))
let k153 : plTerm = ((pl_callable "poly" [| (`Atom "x" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (0)); (plIntTerm (1)) |]) :> plTerm), (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm) |]) :> plTerm)
let k154 : plTerm = ((pl_callable "poly" [| (`Atom "z" : plTerm); (`Cons (((pl_callable "term" [| (plIntTerm (1)); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm) |]) :> plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:poly_exp/3

   %% clause 0:  poly_exp(0,V0,1):-!.
   %% clause 1:  poly_exp(V0,V1,V2):-V0/\1=:=0,!,V4isV0>>1,poly_exp(V4,V1,V3),poly_mul(V3,V3,V2).
   %% clause 2:  poly_exp(V0,V1,V2):-V4isV0-1,poly_exp(V4,V1,V3),poly_mul(V1,V3,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> if Z.equal z k18 then p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt) else p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)
  | _ -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_exp(0,V0,1):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k1; 1 | t -> Jit.atomic_status t k1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k2; 1 | t -> Jit.atomic_status t k2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k3 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 k4 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  poly_exp(V0,V1,V2):-V0/\1=:=0,!,V4isV0>>1,poly_exp(V4,V1,V3),poly_mul(V3,V3,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    !r11 [| ((pl_callable "/\\" [| v0; k9 |]) :> plTerm); k10 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      !r7 [| v4; ((pl_callable ">>" [| v0; k6 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      !r7 [| v4; ((pl_callable ">>" [| v0; k6 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> !r11 [| ((pl_callable "/\\" [| v0; k9 |]) :> plTerm); k10 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      !r7 [| v4; ((pl_callable ">>" [| v0; k6 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      !r7 [| v4; ((pl_callable ">>" [| v0; k6 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt) alt) alt

(* clause 2:  poly_exp(V0,V1,V2):-V4isV0-1,poly_exp(V4,V1,V3),poly_mul(V1,V3,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (let kk13 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k12) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk13 alt) alt
 | None -> !r7 [| v4; ((pl_callable "-" [| v0; k14 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk13 alt) alt)) end
  else if st = 0 then plFail alt
  else p0_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (let kk13 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v2) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k12) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk13 alt) alt
 | None -> !r7 [| v4; ((pl_callable "-" [| v0; k14 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk13 alt) alt))) alt) alt) alt) alt

(* ==========================================================================
   user:test_poly/1

   %% clause 0:  test_poly(V0):-poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1)]),V1),poly_add(poly(z,[term(1,1)]),V1,V0).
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

(* clause 0:  test_poly(V0):-poly_add(poly(x,[term(0,1),term(1,1)]),poly(y,[term(1,1)]),V1),poly_add(poly(z,[term(1,1)]),V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k28) (k29) (v1) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k25) (v1) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k28) (k29) (v1) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (k25) (v1) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:term_mul/3

   %% clause 0:  term_mul([],V0,[]):-!.
   %% clause 1:  term_mul(V0,[],[]):-!.
   %% clause 2:  term_mul([V1|V0],V2,V3):-single_term_mul(V2,V1,V4),term_mul(V0,V2,V5),term_add(V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p2_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p2_c1 a0 a1 a2 ctx cc alt
  | `Int z -> p2_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p2_c1 a0 a1 a2 ctx cc alt
  | _ -> p2_c1 a0 a1 a2 ctx cc alt

(* clause 0:  term_mul([],V0,[]):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  term_mul(V0,[],[]):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 2:  term_mul([V1|V0],V2,V3):-single_term_mul(V2,V1,V4),term_mul(V0,V2,V5),term_add(V4,V5,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h30 = head_of_CONS c and t31 = tail_of_CONS c in
                     let s = (rv1 := h30; 1) in if s <> 1 then s else (rv0 := t31; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v5 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:term_add/3

   %% clause 0:  term_add([],V0,V0):-!.
   %% clause 1:  term_add(V0,[],V0):-!.
   %% clause 2:  term_add([term(V2,V1)|V0],[term(V2,V4)|V3],[term(V2,V6)|V5]):-!,poly_add(V1,V4,V6),term_add(V0,V3,V5).
   %% clause 3:  term_add([term(V2,V1)|V0],[term(V5,V4)|V3],[term(V2,V1)|V6]):-V2<V5,!,term_add(V0,[term(V5,V4)|V3],V6).
   %% clause 4:  term_add(V0,[term(V3,V2)|V1],[term(V3,V2)|V4]):-term_add(V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)
  | _ -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  term_add([],V0,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  term_add(V0,[],V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 2:  term_add([term(V2,V1)|V0],[term(V2,V4)|V3],[term(V2,V6)|V5]):-!,poly_add(V1,V4,V6),term_add(V0,V3,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h32 = head_of_CONS c and t33 = tail_of_CONS c in
                     let s = (match pl_deref h32 with
  | `Compound2 ("term", x34, x35) -> let s = (rv2 := x34; 1) in if s <> 1 then s else let s = (rv1 := x35; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv0 := t33; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h36 = head_of_CONS c and t37 = tail_of_CONS c in
                     let s = (match pl_deref h36 with
  | `Compound2 ("term", x38, x39) -> let s = (Jit.unify_sync !rv2 x38) in if s <> 1 then s else let s = (rv4 := x39; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| !rv2; !rv4 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv3 := t37; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv4 |]) :> plTerm) !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h40 = head_of_CONS c and t41 = tail_of_CONS c in
                     let s = (match pl_deref h40 with
  | `Compound2 ("term", x42, x43) -> let s = (Jit.unify_sync !rv2 x42) in if s <> 1 then s else let s = (rv6 := x43; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv6 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| !rv2; !rv6 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv5 := t41; 1)
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv6 |]) :> plTerm) !rv5))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v4 = !rv4 in let v3 = !rv3 in let v6 = !rv6 in let v5 = !rv5 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p3_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> plUnify a1 (Jit.cons ((pl_callable "term" [| v2; v4 |]) :> plTerm) v3) (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| v2; v6 |]) :> plTerm) v5) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v4) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 3:  term_add([term(V2,V1)|V0],[term(V5,V4)|V3],[term(V2,V1)|V6]):-V2<V5,!,term_add(V0,[term(V5,V4)|V3],V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h46 = head_of_CONS c and t47 = tail_of_CONS c in
                     let s = (match pl_deref h46 with
  | `Compound2 ("term", x48, x49) -> let s = (rv2 := x48; 1) in if s <> 1 then s else let s = (rv1 := x49; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv0 := t47; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h50 = head_of_CONS c and t51 = tail_of_CONS c in
                     let s = (match pl_deref h50 with
  | `Compound2 ("term", x52, x53) -> let s = (rv5 := x52; 1) in if s <> 1 then s else let s = (rv4 := x53; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv5; !rv4 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv3 := t51; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv5; !rv4 |]) :> plTerm) !rv3); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h54 = head_of_CONS c and t55 = tail_of_CONS c in
                     let s = (match pl_deref h54 with
  | `Compound2 ("term", x56, x57) -> let s = (Jit.unify_sync !rv2 x56) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x57) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv6 := t55; 1)
  | `V _ as v -> (rv6 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm) !rv6))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v5 = !rv5 in let v4 = !rv4 in let v3 = !rv3 in let v6 = !rv6 in 
    (let kk44 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk44 alt else plFail alt
 | None -> !r45 [| v2; v5 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk44 alt) alt)) end
  else if st = 0 then plFail alt
  else p3_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> plUnify a1 (Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3) (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt -> (let kk44 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) ((Jit.cons ((pl_callable "term" [| v5; v4 |]) :> plTerm) v3)) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk44 alt else plFail alt
 | None -> !r45 [| v2; v5 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk44 alt) alt))) alt) alt) alt) alt

(* clause 4:  term_add(V0,[term(V3,V2)|V1],[term(V3,V2)|V4]):-term_add(V0,V1,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h58 = head_of_CONS c and t59 = tail_of_CONS c in
                     let s = (match pl_deref h58 with
  | `Compound2 ("term", x60, x61) -> let s = (rv3 := x60; 1) in if s <> 1 then s else let s = (rv2 := x61; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv1 := t59; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv3; !rv2 |]) :> plTerm) !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h62 = head_of_CONS c and t63 = tail_of_CONS c in
                     let s = (match pl_deref h62 with
  | `Compound2 ("term", x64, x65) -> let s = (Jit.unify_sync !rv3 x64) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x65) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| !rv3; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv4 := t63; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv3; !rv2 |]) :> plTerm) !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v1) (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| v3; v2 |]) :> plTerm) v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-poly_exp(10,V1,V0).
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

(* clause 0:  benchmark(V1,V0):-poly_exp(10,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k67) (v1) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k67) (v1) (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:single_term_mul/3

   %% clause 0:  single_term_mul([],V0,[]).
   %% clause 1:  single_term_mul([term(V2,V1)|V0],term(V4,V3),[term(V7,V6)|V5]):-V7isV2+V4,poly_mul(V1,V3,V6),single_term_mul(V0,term(V4,V3),V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p5_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  single_term_mul([],V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  single_term_mul([term(V2,V1)|V0],term(V4,V3),[term(V7,V6)|V5]):-V7isV2+V4,poly_mul(V1,V3,V6),single_term_mul(V0,term(V4,V3),V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h69 = head_of_CONS c and t70 = tail_of_CONS c in
                     let s = (match pl_deref h69 with
  | `Compound2 ("term", x71, x72) -> let s = (rv2 := x71; 1) in if s <> 1 then s else let s = (rv1 := x72; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv0 := t70; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("term", x73, x74) -> let s = (rv4 := x73; 1) in if s <> 1 then s else let s = (rv3 := x74; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv4; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h75 = head_of_CONS c and t76 = tail_of_CONS c in
                     let s = (match pl_deref h75 with
  | `Compound2 ("term", x77, x78) -> let s = (rv7 := x77; 1) in if s <> 1 then s else let s = (rv6 := x78; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv6 := plFreshVar (); rv7 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv7; !rv6 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv5 := t76; 1)
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); rv7 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv7; !rv6 |]) :> plTerm) !rv5); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v4 = !rv4 in let v3 = !rv3 in let v7 = !rv7 in let v6 = !rv6 in let v5 = !rv5 in 
    (let kk68 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (((pl_callable "term" [| v4; v3 |]) :> plTerm)) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v2) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk68 alt) alt
 | None -> !r7 [| v7; ((pl_callable "+" [| v2; v4 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk68 alt) alt)) end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> plUnify a1 ((pl_callable "term" [| v4; v3 |]) :> plTerm) (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| v7; v6 |]) :> plTerm) v5) (fun alt -> flush_wakeups (fun alt -> (let kk68 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v6) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (((pl_callable "term" [| v4; v3 |]) :> plTerm)) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v2) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk68 alt) alt
 | None -> !r7 [| v7; ((pl_callable "+" [| v2; v4 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk68 alt) alt))) alt) alt) alt) alt

(* ==========================================================================
   user:mul_through/3

   %% clause 0:  mul_through([],V0,[]).
   %% clause 1:  mul_through([term(V2,V1)|V0],V3,[term(V2,V5)|V4]):-poly_mul(V1,V3,V5),mul_through(V0,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p6_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  mul_through([],V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  mul_through([term(V2,V1)|V0],V3,[term(V2,V5)|V4]):-poly_mul(V1,V3,V5),mul_through(V0,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h79 = head_of_CONS c and t80 = tail_of_CONS c in
                     let s = (match pl_deref h79 with
  | `Compound2 ("term", x81, x82) -> let s = (rv2 := x81; 1) in if s <> 1 then s else let s = (rv1 := x82; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv0 := t80; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h83 = head_of_CONS c and t84 = tail_of_CONS c in
                     let s = (match pl_deref h83 with
  | `Compound2 ("term", x85, x86) -> let s = (Jit.unify_sync !rv2 x85) in if s <> 1 then s else let s = (rv5 := x86; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| !rv2; !rv5 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv4 := t84; 1)
  | `V _ as v -> (rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| !rv2; !rv5 |]) :> plTerm) !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v5 = !rv5 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v3) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "term" [| v2; v1 |]) :> plTerm) v0) (fun alt -> plUnify a1 v3 (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| v2; v5 |]) :> plTerm) v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) (v5) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v3) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:test_poly2/1

   %% clause 0:  test_poly2(V0):-V0=poly(y,[term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc alt
  | `Nil _ -> p7_c0 a0 ctx cc alt
  | #is_CONS -> p7_c0 a0 ctx cc alt
  | `Atom s -> p7_c0 a0 ctx cc alt
  | `Int z -> p7_c0 a0 ctx cc alt
  | #is_compound as c -> p7_c0 a0 ctx cc alt
  | _ -> p7_c0 a0 ctx cc alt

(* clause 0:  test_poly2(V0):-V0=poly(y,[term(1,1)]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    plUnify v0 k87 cc alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> plUnify v0 k87 cc alt) alt) alt

(* ==========================================================================
   user:poly_add/3

   %% clause 0:  poly_add(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_add(V0,V2,V3).
   %% clause 1:  poly_add(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,add_to_order_zero_term(V0,poly(V3,V2),V4).
   %% clause 2:  poly_add(V0,poly(V2,V1),poly(V2,V3)):-!,add_to_order_zero_term(V1,V0,V3).
   %% clause 3:  poly_add(poly(V1,V0),V2,poly(V1,V3)):-!,add_to_order_zero_term(V0,V2,V3).
   %% clause 4:  poly_add(V0,V1,V2):-V2isV0+V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("poly", 2) -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt))
  | _ -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_add(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_add(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("poly", x88, x89) -> let s = (rv1 := x88; 1) in if s <> 1 then s else let s = (rv0 := x89; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("poly", x90, x91) -> let s = (Jit.unify_sync !rv1 x90) in if s <> 1 then s else let s = (rv2 := x91; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x92, x93) -> let s = (Jit.unify_sync !rv1 x92) in if s <> 1 then s else let s = (rv3 := x93; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "poly" [| v1; v2 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 1:  poly_add(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,add_to_order_zero_term(V0,poly(V3,V2),V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("poly", x95, x96) -> let s = (rv1 := x95; 1) in if s <> 1 then s else let s = (rv0 := x96; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("poly", x97, x98) -> let s = (rv3 := x97; 1) in if s <> 1 then s else let s = (rv2 := x98; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x99, x100) -> let s = (Jit.unify_sync !rv1 x99) in if s <> 1 then s else let s = (rv4 := x100; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv4 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r94 [| v1; v3 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "poly" [| v3; v2 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "poly" [| v1; v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r94 [| v1; v3 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  poly_add(V0,poly(V2,V1),poly(V2,V3)):-!,add_to_order_zero_term(V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("poly", x101, x102) -> let s = (rv2 := x101; 1) in if s <> 1 then s else let s = (rv1 := x102; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x103, x104) -> let s = (Jit.unify_sync !rv2 x103) in if s <> 1 then s else let s = (rv3 := x104; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p8_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 ((pl_callable "poly" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "poly" [| v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 3:  poly_add(poly(V1,V0),V2,poly(V1,V3)):-!,add_to_order_zero_term(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("poly", x105, x106) -> let s = (rv1 := x105; 1) in if s <> 1 then s else let s = (rv0 := x106; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x107, x108) -> let s = (Jit.unify_sync !rv1 x107) in if s <> 1 then s else let s = (rv3 := x108; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p8_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 4:  poly_add(V0,V1,V2):-V2isV0+V1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v2; ((pl_callable "+" [| v0; v1 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p8_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v2; ((pl_callable "+" [| v0; v1 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt) alt

(* ==========================================================================
   user:poly_mul/3

   %% clause 0:  poly_mul(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_mul(V0,V2,V3).
   %% clause 1:  poly_mul(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,mul_through(V0,poly(V3,V2),V4).
   %% clause 2:  poly_mul(V0,poly(V2,V1),poly(V2,V3)):-!,mul_through(V1,V0,V3).
   %% clause 3:  poly_mul(poly(V1,V0),V2,poly(V1,V3)):-!,mul_through(V0,V2,V3).
   %% clause 4:  poly_mul(V0,V1,V2):-V2isV0*V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("poly", 2) -> p9_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt))
  | _ -> p9_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p9_c4 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  poly_mul(poly(V1,V0),poly(V1,V2),poly(V1,V3)):-!,term_mul(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("poly", x109, x110) -> let s = (rv1 := x109; 1) in if s <> 1 then s else let s = (rv0 := x110; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("poly", x111, x112) -> let s = (Jit.unify_sync !rv1 x111) in if s <> 1 then s else let s = (rv2 := x112; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv2 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x113, x114) -> let s = (Jit.unify_sync !rv1 x113) in if s <> 1 then s else let s = (rv3 := x114; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "poly" [| v1; v2 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 1:  poly_mul(poly(V1,V0),poly(V3,V2),poly(V1,V4)):-V1@<V3,!,mul_through(V0,poly(V3,V2),V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("poly", x115, x116) -> let s = (rv1 := x115; 1) in if s <> 1 then s else let s = (rv0 := x116; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("poly", x117, x118) -> let s = (rv3 := x117; 1) in if s <> 1 then s else let s = (rv2 := x118; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x119, x120) -> let s = (Jit.unify_sync !rv1 x119) in if s <> 1 then s else let s = (rv4 := x120; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv4 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r94 [| v1; v3 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p9_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "poly" [| v3; v2 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "poly" [| v1; v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r94 [| v1; v3 |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (((pl_callable "poly" [| v3; v2 |]) :> plTerm)) (v4) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  poly_mul(V0,poly(V2,V1),poly(V2,V3)):-!,mul_through(V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 ("poly", x121, x122) -> let s = (rv2 := x121; 1) in if s <> 1 then s else let s = (rv1 := x122; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x123, x124) -> let s = (Jit.unify_sync !rv2 x123) in if s <> 1 then s else let s = (rv3 := x124; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p9_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 ((pl_callable "poly" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a2 ((pl_callable "poly" [| v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 3:  poly_mul(poly(V1,V0),V2,poly(V1,V3)):-!,mul_through(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("poly", x125, x126) -> let s = (rv1 := x125; 1) in if s <> 1 then s else let s = (rv0 := x126; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("poly", x127, x128) -> let s = (Jit.unify_sync !rv1 x127) in if s <> 1 then s else let s = (rv3 := x128; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "poly" [| !rv1; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "poly" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p9_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "poly" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 ((pl_callable "poly" [| v1; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 4:  poly_mul(V0,V1,V2):-V2isV0*V1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (match (try Some (Z.mul (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v2; ((pl_callable "*" [| v0; v1 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p9_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.mul (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r7 [| v2; ((pl_callable "*" [| v0; v1 |]) :> plTerm) |] { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt) alt

(* ==========================================================================
   user:add_to_order_zero_term/3

   %% clause 0:  add_to_order_zero_term([term(0,V1)|V0],V2,[term(0,V3)|V0]):-!,poly_add(V1,V2,V3).
   %% clause 1:  add_to_order_zero_term(V0,V1,[term(0,V1)|V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c1 a0 a1 a2 ctx cc alt
  | #is_CONS -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p10_c1 a0 a1 a2 ctx cc alt
  | `Int z -> p10_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p10_c1 a0 a1 a2 ctx cc alt
  | _ -> p10_c1 a0 a1 a2 ctx cc alt

(* clause 0:  add_to_order_zero_term([term(0,V1)|V0],V2,[term(0,V3)|V0]):-!,poly_add(V1,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h129 = head_of_CONS c and t130 = tail_of_CONS c in
                     let s = (match pl_deref h129 with
  | `Compound2 ("term", x131, x132) -> let s = (match pl_deref x131 with `V _ as v -> Jit.bind_plain (v :> plTerm) k133; 1 | t -> Jit.atomic_status t k133) in if s <> 1 then s else let s = (rv1 := x132; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| k134; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (rv0 := t130; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "term" [| k135; !rv1 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h136 = head_of_CONS c and t137 = tail_of_CONS c in
                     let s = (match pl_deref h136 with
  | `Compound2 ("term", x138, x139) -> let s = (match pl_deref x138 with `V _ as v -> Jit.bind_plain (v :> plTerm) k140; 1 | t -> Jit.atomic_status t k140) in if s <> 1 then s else let s = (rv3 := x139; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "term" [| k141; !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (Jit.unify_sync !rv0 t137)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| k142; !rv3 |]) :> plTerm) !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "term" [| k143; v1 |]) :> plTerm) v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| k144; v3 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) (v3) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 1:  add_to_order_zero_term(V0,V1,[term(0,V1)|V0]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h145 = head_of_CONS c and t146 = tail_of_CONS c in
                     let s = (match pl_deref h145 with
  | `Compound2 ("term", x147, x148) -> let s = (match pl_deref x147 with `V _ as v -> Jit.bind_plain (v :> plTerm) k149; 1 | t -> Jit.atomic_status t k149) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x148) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "term" [| k150; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "term" 2) in if s <> 1 then s else (Jit.unify_sync !rv0 t146)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "term" [| k151; !rv1 |]) :> plTerm) !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p10_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons ((pl_callable "term" [| k152; v1 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* ==========================================================================
   user:test_poly1/1

   %% clause 0:  test_poly1(V0):-V0=poly(x,[term(0,1),term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 ctx cc alt
  | `Nil _ -> p11_c0 a0 ctx cc alt
  | #is_CONS -> p11_c0 a0 ctx cc alt
  | `Atom s -> p11_c0 a0 ctx cc alt
  | `Int z -> p11_c0 a0 ctx cc alt
  | #is_compound as c -> p11_c0 a0 ctx cc alt
  | _ -> p11_c0 a0 ctx cc alt

(* clause 0:  test_poly1(V0):-V0=poly(x,[term(0,1),term(1,1)]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    plUnify v0 k153 cc alt end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> plUnify v0 k153 cc alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0):-test_poly(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 ctx cc alt
  | `Nil _ -> p12_c0 a0 ctx cc alt
  | #is_CONS -> p12_c0 a0 ctx cc alt
  | `Atom s -> p12_c0 a0 ctx cc alt
  | `Int z -> p12_c0 a0 ctx cc alt
  | #is_compound as c -> p12_c0 a0 ctx cc alt
  | _ -> p12_c0 a0 ctx cc alt

(* clause 0:  data(V0):-test_poly(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) { source_module = m5; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

(* ==========================================================================
   user:test_poly3/1

   %% clause 0:  test_poly3(V0):-V0=poly(z,[term(1,1)]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 ctx cc alt
  | `Nil _ -> p13_c0 a0 ctx cc alt
  | #is_CONS -> p13_c0 a0 ctx cc alt
  | `Atom s -> p13_c0 a0 ctx cc alt
  | `Int z -> p13_c0 a0 ctx cc alt
  | #is_compound as c -> p13_c0 a0 ctx cc alt
  | _ -> p13_c0 a0 ctx cc alt

(* clause 0:  test_poly3(V0):-V0=poly(z,[term(1,1)]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    plUnify v0 k154 cc alt end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> plUnify v0 k154 cc alt) alt) alt

let () = Jit.register "ec8845c80e4a9c18ea2db10e8adaee24" (fun () ->
  Jit.install "user" "poly_exp" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "test_poly" 1 (fun args ctx cc alt -> p1 args.(0) ctx cc alt);
  Jit.install "user" "term_mul" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "term_add" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "single_term_mul" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "mul_through" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "test_poly2" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  Jit.install "user" "poly_add" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "poly_mul" 3 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "add_to_order_zero_term" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "test_poly1" 1 (fun args ctx cc alt -> p11 args.(0) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install "user" "test_poly3" 1 (fun args ctx cc alt -> p13 args.(0) ctx cc alt);
  ())
