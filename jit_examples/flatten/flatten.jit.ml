[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let k6 : Z.t = (Z.of_string "1")
let k7 : plTerm = (plIntTerm (1))
let r8 = Jit.find_ref "user" "is" 2
let r11 = Jit.find_ref "user" "=.." 2
let r12 = Jit.find_ref "user" "make_dummy_name" 2
let r21 = Jit.find_ref "user" "==" 2
let r28 = Jit.find_ref "user" "@<" 2
let r33 = Jit.find_ref "user" "@>" 2
let k38 : plTerm = (plIntTerm (0))
let r44 = Jit.find_ref "user" ">" 2
let k45 : Z.t = (Z.of_string "1")
let k47 : plTerm = (plIntTerm (1))
let r48 = Jit.find_ref "user" "arg" 3
let r50 = Jit.find_ref "user" "=<" 2
let r51 = Jit.find_ref "user" "var" 1
let r54 = Jit.find_ref "user" "atomic" 1
let k58 : Z.t = (Z.of_string "1")
let k60 : plTerm = (plIntTerm (1))
let r68 = Jit.find_ref "user" "inst_vars_list" 2
let k69 : plTerm = (`Cons ((`Atom "A" : plTerm), (`Nil () : plTerm)) : plTerm)
let k70 : plTerm = (plIntTerm (1))
let k71 : plTerm = (plIntTerm (1))
let r72 = Jit.find_ref "user" "functor" 3
let r73 = Jit.find_ref "user" "nonvar" 1
let k74 : plTerm = (plIntTerm (1))
let k75 : plTerm = (plIntTerm (1))
let r82 = Jit.find_ref "user" "sort" 2
let k109 : plTerm = (`Atom "!" : plTerm)
let k110 : plTerm = (`Atom "!" : plTerm)
let k111 : plTerm = (`Atom "!" : plTerm)
let k112 : plTerm = (`Atom "!" : plTerm)
let k113 : plTerm = (`Atom "!" : plTerm)
let k123 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k124 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k125 : plTerm = (`Atom "true" : plTerm)
let k126 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k127 : plTerm = (`Atom "true" : plTerm)
let k128 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k129 : plTerm = (`Atom "true" : plTerm)
let k135 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k136 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k137 : plTerm = (`Atom "true" : plTerm)
let k138 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k139 : plTerm = (`Atom "true" : plTerm)
let k140 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k141 : plTerm = (`Atom "true" : plTerm)
let k150 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k151 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k152 : plTerm = (`Atom "true" : plTerm)
let k153 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k154 : plTerm = (`Atom "true" : plTerm)
let k155 : plTerm = ((pl_callable "," [| (`Atom "!" : plTerm); (`Atom "fail" : plTerm) |]) :> plTerm)
let k156 : plTerm = (`Atom "true" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:intersect_vars/3

   %% clause 0:  intersect_vars(V0,V1,V2):-sort_vars(V0,V3),sort_vars(V1,V4),intersect_sorted_vars(V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p0_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p0_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p0_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p0_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p0_c0 a0 a1 a2 ctx cc alt
  | _ -> p0_c0 a0 a1 a2 ctx cc alt

(* clause 0:  intersect_vars(V0,V1,V2):-sort_vars(V0,V3),sort_vars(V1,V4),intersect_sorted_vars(V3,V4,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = plFreshVar () in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:varbag/2

   %% clause 0:  varbag(V1,V0):-varbag(V1,V0,[]).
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

(* clause 0:  varbag(V1,V0):-varbag(V1,V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v0) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v0) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:extract_disj/7

   %% clause 0:  extract_disj((V1,V0),(V3,V2),V4,V5,V6,V7,V8):-extract_disj(V1,V3,V4,V9,V6,V7,V10),extract_disj(V0,V2,V9,V5,V6,V10,V8).
   %% clause 1:  extract_disj(V0,V1,V2,V3,V4,V5,V6):-is_disj(V0,V7),!,V2=[disj(V7,V5,V1,V4)|V3],V6isV5+1.
   %% clause 2:  extract_disj(V0,V0,V1,V1,V2,V3,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | `Nil _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_CONS -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Atom s -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Int z -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p2_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt) | _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt))
  | _ -> p2_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  extract_disj((V1,V0),(V3,V2),V4,V5,V6,V7,V8):-extract_disj(V1,V3,V4,V9,V6,V7,V10),extract_disj(V0,V2,V9,V5,V6,V10,V8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (",", x2, x3) -> let s = (rv1 := x2; 1) in if s <> 1 then s else let s = (rv0 := x3; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "," [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (",", x4, x5) -> let s = (rv3 := x4; 1) in if s <> 1 then s else let s = (rv2 := x5; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "," [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (rv4 := a2; 1) in if s <> 1 then s else
    let s = (rv5 := a3; 1) in if s <> 1 then s else
    let s = (rv6 := a4; 1) in if s <> 1 then s else
    let s = (rv7 := a5; 1) in if s <> 1 then s else
    let s = (rv8 := a6; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v10 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v3) (v4) (v9) (v6) (v7) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v9) (v5) (v6) (v10) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 ((pl_callable "," [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "," [| v3; v2 |]) :> plTerm) (fun alt -> plUnify a2 v4 (fun alt -> plUnify a3 v5 (fun alt -> plUnify a4 v6 (fun alt -> plUnify a5 v7 (fun alt -> plUnify a6 v8 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v3) (v4) (v9) (v6) (v7) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v9) (v5) (v6) (v10) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  extract_disj(V0,V1,V2,V3,V4,V5,V6):-is_disj(V0,V7),!,V2=[disj(V7,V5,V1,V4)|V3],V6isV5+1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v0) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k6) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r8 [| v6; ((pl_callable "+" [| v5; k7 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k6) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r8 [| v6; ((pl_callable "+" [| v5; k7 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v0) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k6) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r8 [| v6; ((pl_callable "+" [| v5; k7 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v2 (Jit.cons ((pl_callable "disj" [| v7; v5; v1; v4 |]) :> plTerm) v3) (fun alt -> flush_wakeups (fun alt ->
      (match (try Some (Z.add (Jit.int_of v5) k6) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) cc alt
 | None -> !r8 [| v6; ((pl_callable "+" [| v5; k7 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  extract_disj(V0,V0,V1,V1,V2,V3,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    let s = (rv2 := a4; 1) in if s <> 1 then s else
    let s = (rv3 := a5; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a6) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 v3 (fun alt -> plUnify a6 v3 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:sort_vars/3

   %% clause 0:  sort_vars([],V0,V0).
   %% clause 1:  sort_vars([V1|V0],V2,V3):-split_vars(V0,V1,V6,V4),sort_vars(V6,V2,[V1|V5]),sort_vars(V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  sort_vars([],V0,V0). *)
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
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  sort_vars([V1|V0],V2,V3):-split_vars(V0,V1,V6,V4),sort_vars(V6,V2,[V1|V5]),sort_vars(V4,V5,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h9 = head_of_CONS c and t10 = tail_of_CONS c in
                     let s = (rv1 := h9; 1) in if s <> 1 then s else (rv0 := t10; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v2) ((Jit.cons v1 v5)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v2) ((Jit.cons v1 v5)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:treat_disj/3

   %% clause 0:  treat_disj([],V0,V0).
   %% clause 1:  treat_disj([disj((V2;V1),V3,V4,V5)|V0],V6,V7):-find_vars((V2;V1),V11),find_vars(V5,V12),intersect_vars(V11,V12,V9),make_dummy_name(V3,V10),V4=..[V10|V9],make_dummy_clauses((V2;V1),V4,V6,V8),treat_disj(V0,V8,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p4_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  treat_disj([],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  treat_disj([disj((V2;V1),V3,V4,V5)|V0],V6,V7):-find_vars((V2;V1),V11),find_vars(V5,V12),intersect_vars(V11,V12,V9),make_dummy_name(V3,V10),V4=..[V10|V9],make_dummy_clauses((V2;V1),V4,V6,V8),treat_disj(V0,V8,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h13 = head_of_CONS c and t14 = tail_of_CONS c in
                     let s = (match pl_deref h13 with
  | `CompoundN ("disj", xs) when Array.length xs = 4 -> let x15 = xs.(0) in let x16 = xs.(1) in let x17 = xs.(2) in let x18 = xs.(3) in let s = (match pl_deref x15 with
  | `Compound2 (";", x19, x20) -> let s = (rv2 := x19; 1) in if s <> 1 then s else let s = (rv1 := x20; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else let s = (rv3 := x16; 1) in if s <> 1 then s else let s = (rv4 := x17; 1) in if s <> 1 then s else let s = (rv5 := x18; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "disj" [| ((pl_callable ";" [| !rv2; !rv1 |]) :> plTerm); !rv3; !rv4; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "disj" 4) in if s <> 1 then s else (rv0 := t14; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "disj" [| ((pl_callable ";" [| !rv2; !rv1 |]) :> plTerm); !rv3; !rv4; !rv5 |]) :> plTerm) !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv6 := a1; 1) in if s <> 1 then s else
    let s = (rv7 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v0 = !rv0 in let v6 = !rv6 in let v7 = !rv7 in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v11) (v12) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r12 [| v3; v10 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v4; (Jit.cons v10 v9) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v4) (v6) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v8) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v0 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in 
  plUnify a0 (Jit.cons ((pl_callable "disj" [| ((pl_callable ";" [| v2; v1 |]) :> plTerm); v3; v4; v5 |]) :> plTerm) v0) (fun alt -> plUnify a1 v6 (fun alt -> plUnify a2 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v11) (v12) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r12 [| v3; v10 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v4; (Jit.cons v10 v9) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (((pl_callable ";" [| v2; v1 |]) :> plTerm)) (v4) (v6) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v8) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:find_vars/2

   %% clause 0:  find_vars(V1,V0):-find_vars(V1,V0,V2),V2=[].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 ctx cc alt
  | `Nil _ -> p5_c0 a0 a1 ctx cc alt
  | #is_CONS -> p5_c0 a0 a1 ctx cc alt
  | `Atom s -> p5_c0 a0 a1 ctx cc alt
  | `Int z -> p5_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p5_c0 a0 a1 ctx cc alt
  | _ -> p5_c0 a0 a1 ctx cc alt

(* clause 0:  find_vars(V1,V0):-find_vars(V1,V0,V2),V2=[]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 Jit.dummy cc alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 Jit.dummy cc alt) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:intersect_sorted_vars/3

   %% clause 0:  intersect_sorted_vars([],V0,[]):-!.
   %% clause 1:  intersect_sorted_vars(V0,[],[]).
   %% clause 2:  intersect_sorted_vars([V1|V0],[V3|V2],[V1|V4]):-V1==V3,!,intersect_sorted_vars(V0,V2,V4).
   %% clause 3:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@<V3,!,intersect_sorted_vars(V0,[V3|V2],V4).
   %% clause 4:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@>V3,!,intersect_sorted_vars([V1|V0],V2,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p6_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p6_c1 a0 a1 a2 ctx cc alt
  | `Int z -> p6_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p6_c1 a0 a1 a2 ctx cc alt
  | _ -> p6_c1 a0 a1 a2 ctx cc alt

(* clause 0:  intersect_sorted_vars([],V0,[]):-!. *)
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
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  intersect_sorted_vars(V0,[],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 2:  intersect_sorted_vars([V1|V0],[V3|V2],[V1|V4]):-V1==V3,!,intersect_sorted_vars(V0,V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h22 = head_of_CONS c and t23 = tail_of_CONS c in
                     let s = (rv1 := h22; 1) in if s <> 1 then s else (rv0 := t23; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h24 = head_of_CONS c and t25 = tail_of_CONS c in
                     let s = (rv3 := h24; 1) in if s <> 1 then s else (rv2 := t25; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h26 = head_of_CONS c and t27 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h26) in if s <> 1 then s else (rv4 := t27; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 (Jit.cons v3 v2) (fun alt -> plUnify a2 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 3:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@<V3,!,intersect_sorted_vars(V0,[V3|V2],V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h29 = head_of_CONS c and t30 = tail_of_CONS c in
                     let s = (rv1 := h29; 1) in if s <> 1 then s else (rv0 := t30; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h31 = head_of_CONS c and t32 = tail_of_CONS c in
                     let s = (rv3 := h31; 1) in if s <> 1 then s else (rv2 := t32; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv4 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 (Jit.cons v3 v2) (fun alt -> plUnify a2 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) ((Jit.cons v3 v2)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 4:  intersect_sorted_vars([V1|V0],[V3|V2],V4):-V1@>V3,!,intersect_sorted_vars([V1|V0],V2,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c4_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h34 = head_of_CONS c and t35 = tail_of_CONS c in
                     let s = (rv1 := h34; 1) in if s <> 1 then s else (rv0 := t35; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h36 = head_of_CONS c and t37 = tail_of_CONS c in
                     let s = (rv3 := h36; 1) in if s <> 1 then s else (rv2 := t37; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv4 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c4_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 (Jit.cons v3 v2) (fun alt -> plUnify a2 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 ((Jit.cons v1 v0)) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:eliminate_disjunctions/4

   %% clause 0:  eliminate_disjunctions(V0,V1,V2,V3):-gather_disj(V0,V1,V4,[]),treat_disj(V4,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 a3 ctx cc alt
  | `Nil _ -> p7_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p7_c0 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> p7_c0 a0 a1 a2 a3 ctx cc alt
  | `Int z -> p7_c0 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> p7_c0 a0 a1 a2 a3 ctx cc alt
  | _ -> p7_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  eliminate_disjunctions(V0,V1,V2,V3):-gather_disj(V0,V1,V4,[]),treat_disj(V4,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v4) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v4) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v4) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v4) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:extract_disj/4

   %% clause 0:  extract_disj(V0,(V2:-V1),V3,V4):-V0=(V2:-V5),!,V6=0,extract_disj(V5,V1,V3,V4,V0,V6,V7).
   %% clause 1:  extract_disj(V0,V0,V1,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p8_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  extract_disj(V0,(V2:-V1),V3,V4):-V0=(V2:-V5),!,V6=0,extract_disj(V5,V1,V3,V4,V0,V6,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (":-", x39, x40) -> let s = (rv2 := x39; 1) in if s <> 1 then s else let s = (rv1 := x40; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ":-" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ":-" 2) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = !rv4 in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
    plUnify v0 ((pl_callable ":-" [| v2; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 k38 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 k38 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 ((pl_callable ":-" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> plUnify v0 ((pl_callable ":-" [| v2; v5 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 k38 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 k38 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v5) (v1) (v3) (v4) (v0) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  extract_disj(V0,V0,V1,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:gather_disj/4

   %% clause 0:  gather_disj([],[],V0,V0).
   %% clause 1:  gather_disj([V1|V0],V2,V3,V4):-extract_disj(V1,V7,V3,V6),V2=[V7|V5],gather_disj(V0,V5,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p9_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p9_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  gather_disj([],[],V0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  gather_disj([V1|V0],V2,V3,V4):-extract_disj(V1,V7,V3,V6),V2=[V7|V5],gather_disj(V0,V5,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h41 = head_of_CONS c and t42 = tail_of_CONS c in
                     let s = (rv1 := h41; 1) in if s <> 1 then s else (rv0 := t42; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v7) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 (Jit.cons v7 v5) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p9_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v7) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v2 (Jit.cons v7 v5) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v5) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:copy2/5

   %% clause 0:  copy2(V0,V1,V2,V3,V4):-V3>V4,!.
   %% clause 1:  copy2(V0,V1,V2,V3,V4):-V3=<V4,!,arg(V3,V0,V6),arg(V3,V1,V7),copy2(V6,V7,V2),V5isV3+1,copy2(V0,V1,V2,V5,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | `Nil _ -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | #is_CONS -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | `Atom s -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | `Int z -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | #is_compound as c -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))
  | _ -> (match !pending_wakeups with _ :: _ -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt) | [] ->
   let v0 = a0 in let v1 = a1 in let v2 = a2 in let v3 = a3 in let v4 = a4 in (match (try Some ((let c = Z.compare (Jit.int_of v3) (Jit.int_of v4) in c > 0)) with Jit.Slow -> None) with
    | Some true -> cc alt
    | Some false -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt
    | None -> p11_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)))

(* clause 0:  copy2(V0,V1,V2,V3,V4):-V3>V4,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (let kk43 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk43 alt else plFail alt
 | None -> !r44 [| v3; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk43 alt) alt)) end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk43 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk43 alt else plFail alt
 | None -> !r44 [| v3; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk43 alt) alt))) alt) alt) alt) alt) alt) alt

(* clause 1:  copy2(V0,V1,V2,V3,V4):-V3=<V4,!,arg(V3,V0,V6),arg(V3,V1,V7),copy2(V6,V7,V2),V5isV3+1,copy2(V0,V1,V2,V5,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
    (let kk49 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk46 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k45) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk46 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v3; k47 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk46 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk46 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k45) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk46 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v3; k47 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk46 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk49 alt else plFail alt
 | None -> !r50 [| v3; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk49 alt) alt)) end
  else if st = 0 then plFail alt
  else p11_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk49 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk46 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k45) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk46 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v3; k47 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk46 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v0; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v3; v1; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v6) (v7) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk46 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (v5) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v3) k45) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk46 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v3; k47 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk46 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk49 alt else plFail alt
 | None -> !r50 [| v3; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk49 alt) alt))) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:sort_vars/2

   %% clause 0:  sort_vars(V1,V0):-sort_vars(V1,V0,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 ctx cc alt
  | `Nil _ -> p12_c0 a0 a1 ctx cc alt
  | #is_CONS -> p12_c0 a0 a1 ctx cc alt
  | `Atom s -> p12_c0 a0 a1 ctx cc alt
  | `Int z -> p12_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p12_c0 a0 a1 ctx cc alt
  | _ -> p12_c0 a0 a1 ctx cc alt

(* clause 0:  sort_vars(V1,V0):-sort_vars(V1,V0,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v0) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v0) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:find_vars/3

   %% clause 0:  find_vars(V0,[V0|V1],V1):-var(V0),!.
   %% clause 1:  find_vars(V0,V1,V1):-atomic(V0),!.
   %% clause 2:  find_vars([V1|V0],V2,V3):-!,find_vars(V1,V2,V4),find_vars(V0,V4,V3).
   %% clause 3:  find_vars(V0,V1,V2):-V0=..[V4|V3],find_vars(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  find_vars(V0,[V0|V1],V1):-var(V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h52 = head_of_CONS c and t53 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h52) in if s <> 1 then s else (rv1 := t53; 1)
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 !rv1))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v0 v1) (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  find_vars(V0,V1,V1):-atomic(V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r54 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p13_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r54 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  find_vars([V1|V0],V2,V3):-!,find_vars(V1,V2,V4),find_vars(V0,V4,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h55 = head_of_CONS c and t56 = tail_of_CONS c in
                     let s = (rv1 := h55; 1) in if s <> 1 then s else (rv0 := t56; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p13_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 3:  find_vars(V0,V1,V2):-V0=..[V4|V3],find_vars(V3,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v0; (Jit.cons v4 v3) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p13_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v0; (Jit.cons v4 v3) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:copy/2

   %% clause 0:  copy(V1,V0):-varset(V1,V3),make_sym(V3,V2),copy2(V1,V0,V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 ctx cc alt
  | `Nil _ -> p14_c0 a0 a1 ctx cc alt
  | #is_CONS -> p14_c0 a0 a1 ctx cc alt
  | `Atom s -> p14_c0 a0 a1 ctx cc alt
  | `Int z -> p14_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p14_c0 a0 a1 ctx cc alt
  | _ -> p14_c0 a0 a1 ctx cc alt

(* clause 0:  copy(V1,V0):-varset(V1,V3),make_sym(V3,V2),copy2(V1,V0,V2),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p14_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:varbag/5

   %% clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4.
   %% clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_CONS -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Int z -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_compound as c -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | _ -> p15_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2,V3,V4):-(V1>V2,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let kk57 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk57 alt else plFail alt
 | None -> !r44 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk57 alt) alt)) end
  else if st = 0 then plFail alt
  else p15_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk57 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk57 alt else plFail alt
 | None -> !r44 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk57 alt) alt))) alt) alt) alt) alt) alt) alt

(* clause 1:  varbag(V0,V1,V2,V3,V4):-(V1=<V2,V3=V11),(!,V11=V10),(arg(V1,V0,V8),V10=V9),varbag(V8,V9,V7),(V5isV1+1,V7=V6),varbag(V0,V5,V2,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
    (let kk61 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk59 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k58) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk59 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v1; k60 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk59 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk59 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k58) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk59 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v1; k60 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk59 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk61 alt else plFail alt
 | None -> !r50 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk61 alt) alt)) end
  else if st = 0 then plFail alt
  else p15_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk61 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk59 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k58) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk59 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v1; k60 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk59 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r48 [| v1; v0; v8 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v8) (v9) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk59 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (v5) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k58) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk59 alt) alt
 | None -> !r8 [| v5; ((pl_callable "+" [| v1; k60 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk59 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk61 alt else plFail alt
 | None -> !r50 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk61 alt) alt))) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:make_sym/2

   %% clause 0:  make_sym([],[]).
   %% clause 1:  make_sym([V2|V3],[p(V2,V1)|V0]):-make_sym(V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p16_c0 a0 a1 ctx cc alt
  | #is_CONS -> p16_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  make_sym([],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p16_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  make_sym([V2|V3],[p(V2,V1)|V0]):-make_sym(V3,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h62 = head_of_CONS c and t63 = tail_of_CONS c in
                     let s = (rv2 := h62; 1) in if s <> 1 then s else (rv3 := t63; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv3); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h64 = head_of_CONS c and t65 = tail_of_CONS c in
                     let s = (match pl_deref h64 with
  | `Compound2 ("p", x66, x67) -> let s = (Jit.unify_sync !rv2 x66) in if s <> 1 then s else let s = (rv1 := x67; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "p" [| !rv2; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "p" 2) in if s <> 1 then s else (rv0 := t65; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "p" [| !rv2; !rv1 |]) :> plTerm) !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v3 = !rv3 in let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p16_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v3) (fun alt -> plUnify a1 (Jit.cons ((pl_callable "p" [| v2; v1 |]) :> plTerm) v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V2,[]),inst_vars((V3,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 ctx cc alt
  | `Nil _ -> p17_c0 a0 a1 ctx cc alt
  | #is_CONS -> p17_c0 a0 a1 ctx cc alt
  | `Atom s -> p17_c0 a0 a1 ctx cc alt
  | `Int z -> p17_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p17_c0 a0 a1 ctx cc alt
  | _ -> p17_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-eliminate_disjunctions([(a(V5,V6,V4):-b(V5);c(V4))],V3,V2,[]),inst_vars((V3,V2)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons ((pl_callable ":-" [| ((pl_callable "a" [| v5; v6; v4 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "b" [| v5 |]) :> plTerm); ((pl_callable "c" [| v4 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) Jit.dummy)) (v3) (v2) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (((pl_callable "," [| v3; v2 |]) :> plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p17_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons ((pl_callable ":-" [| ((pl_callable "a" [| v5; v6; v4 |]) :> plTerm); ((pl_callable ";" [| ((pl_callable "b" [| v5 |]) :> plTerm); ((pl_callable "c" [| v4 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) Jit.dummy)) (v3) (v2) (Jit.dummy) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (((pl_callable "," [| v3; v2 |]) :> plTerm)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:inst_vars/1

   %% clause 0:  inst_vars(V0):-varset(V0,V2),[V1]=['A'],inst_vars_list(V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p18 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 ctx cc alt
  | `Nil _ -> p18_c0 a0 ctx cc alt
  | #is_CONS -> p18_c0 a0 ctx cc alt
  | `Atom s -> p18_c0 a0 ctx cc alt
  | `Int z -> p18_c0 a0 ctx cc alt
  | #is_compound as c -> p18_c0 a0 ctx cc alt
  | _ -> p18_c0 a0 ctx cc alt

(* clause 0:  inst_vars(V0):-varset(V0,V2),[V1]=['A'],inst_vars_list(V2,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = plFreshVar () in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify (Jit.cons v1 Jit.dummy) k69 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r68 [| v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p18_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify (Jit.cons v1 Jit.dummy) k69 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r68 [| v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:varbag/3

   %% clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2].
   %% clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p19_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  varbag(V0,V1,V2):-(var(V0),V1=V4),(!,V4=V3),V3=[V0|V2]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p19_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v4 v3 (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 (Jit.cons v0 v2) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  varbag(V0,V1,V2):-((nonvar(V0),!,functor(V0,V5,V3)),V1=V4),varbag(V0,1,V3,V4,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r73 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k71) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k71) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p19_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r73 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k71) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (k71) (v3) (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:copy2/3

   %% clause 0:  copy2(V0,V1,V2):-var(V0),!,retrieve_sym(V0,V2,V1).
   %% clause 1:  copy2(V0,V1,V2):-nonvar(V0),!,functor(V0,V4,V3),functor(V1,V4,V3),copy2(V0,V1,V2,1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  copy2(V0,V1,V2):-var(V0),!,retrieve_sym(V0,V2,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p20_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r51 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  copy2(V0,V1,V2):-nonvar(V0),!,functor(V0,V4,V3),functor(V1,V4,V3),copy2(V0,V1,V2,1,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r73 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k75) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k75) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p20_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r73 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k75) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v0; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r72 [| v1; v4; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v0) (v1) (v2) (k75) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:make_dummy_clauses/4

   %% clause 0:  make_dummy_clauses((V1;V0),V2,[V4|V3],V5):-!,copy((V2:-V1),V4),make_dummy_clauses(V0,V2,V3,V5).
   %% clause 1:  make_dummy_clauses(V0,V1,[V3|V2],V2):-copy((V1:-V0),V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p21_c1 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p21_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> p21_c1 a0 a1 a2 a3 ctx cc alt
  | `Int z -> p21_c1 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p21_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 ctx cc alt) alt) | _ -> p21_c1 a0 a1 a2 a3 ctx cc alt)
  | _ -> p21_c1 a0 a1 a2 a3 ctx cc alt

(* clause 0:  make_dummy_clauses((V1;V0),V2,[V4|V3],V5):-!,copy((V2:-V1),V4),make_dummy_clauses(V0,V2,V3,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (";", x76, x77) -> let s = (rv1 := x76; 1) in if s <> 1 then s else let s = (rv0 := x77; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h78 = head_of_CONS c and t79 = tail_of_CONS c in
                     let s = (rv4 := h78; 1) in if s <> 1 then s else (rv3 := t79; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 !rv3); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv5 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in let v5 = !rv5 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p21_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 (Jit.cons v4 v3) (fun alt -> plUnify a3 v5 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v2; v1 |]) :> plTerm)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v2) (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt) alt

(* clause 1:  make_dummy_clauses(V0,V1,[V3|V2],V2):-copy((V1:-V0),V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h80 = head_of_CONS c and t81 = tail_of_CONS c in
                     let s = (rv3 := h80; 1) in if s <> 1 then s else (rv2 := t81; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v3 = !rv3 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v1; v0 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p21_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons v3 v2) (fun alt -> plUnify a3 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p14 (((pl_callable ":-" [| v1; v0 |]) :> plTerm)) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:varset/2

   %% clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc alt
  | `Nil _ -> p23_c0 a0 a1 ctx cc alt
  | #is_CONS -> p23_c0 a0 a1 ctx cc alt
  | `Atom s -> p23_c0 a0 a1 ctx cc alt
  | `Int z -> p23_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p23_c0 a0 a1 ctx cc alt
  | _ -> p23_c0 a0 a1 ctx cc alt

(* clause 0:  varset(V1,V0):-varbag(V1,V2),sort(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r82 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p23_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r82 [| v2; v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:split_vars/4

   %% clause 0:  split_vars([],V0,[],[]).
   %% clause 1:  split_vars([V1|V0],V2,[V1|V3],V4):-V1@<V2,!,split_vars(V0,V2,V3,V4).
   %% clause 2:  split_vars([V1|V0],V2,V3,V4):-V1==V2,!,split_vars(V0,V2,V3,V4).
   %% clause 3:  split_vars([V1|V0],V2,V3,[V1|V4]):-V1@>V2,!,split_vars(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p24_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p24_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  split_vars([],V0,[],[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a3 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p24_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> plUnify a3 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

(* clause 1:  split_vars([V1|V0],V2,[V1|V3],V4):-V1@<V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h83 = head_of_CONS c and t84 = tail_of_CONS c in
                     let s = (rv1 := h83; 1) in if s <> 1 then s else (rv0 := t84; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h85 = head_of_CONS c and t86 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h85) in if s <> 1 then s else (rv3 := t86; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p24_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 (Jit.cons v1 v3) (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* clause 2:  split_vars([V1|V0],V2,V3,V4):-V1==V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h87 = head_of_CONS c and t88 = tail_of_CONS c in
                     let s = (rv1 := h87; 1) in if s <> 1 then s else (rv0 := t88; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p24_c2_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* clause 3:  split_vars([V1|V0],V2,V3,[V1|V4]):-V1@>V2,!,split_vars(V0,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h89 = head_of_CONS c and t90 = tail_of_CONS c in
                     let s = (rv1 := h89; 1) in if s <> 1 then s else (rv0 := t90; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h91 = head_of_CONS c and t92 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h91) in if s <> 1 then s else (rv4 := t92; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p24_c3_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r33 [| v1; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:retrieve_sym/3

   %% clause 0:  retrieve_sym(V0,[p(V3,V2)|V1],V2):-V0==V3,!.
   %% clause 1:  retrieve_sym(V0,[V2|V1],V3):-retrieve_sym(V0,V1,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p25 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)
  | _ -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  retrieve_sym(V0,[p(V3,V2)|V1],V2):-V0==V3,!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h93 = head_of_CONS c and t94 = tail_of_CONS c in
                     let s = (match pl_deref h93 with
  | `Compound2 ("p", x95, x96) -> let s = (rv3 := x95; 1) in if s <> 1 then s else let s = (rv2 := x96; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "p" [| !rv3; !rv2 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "p" 2) in if s <> 1 then s else (rv1 := t94; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "p" [| !rv3; !rv2 |]) :> plTerm) !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v0; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p25_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons ((pl_callable "p" [| v3; v2 |]) :> plTerm) v1) (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r21 [| v0; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  retrieve_sym(V0,[V2|V1],V3):-retrieve_sym(V0,V1,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h97 = head_of_CONS c and t98 = tail_of_CONS c in
                     let s = (rv2 := h97; 1) in if s <> 1 then s else (rv1 := t98; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p25_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v2 v1) (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p26 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p26_c0 a0 ctx cc alt
  | `Nil _ -> p26_c0 a0 ctx cc alt
  | #is_CONS -> p26_c0 a0 ctx cc alt
  | `Atom s -> p26_c0 a0 ctx cc alt
  | `Int z -> p26_c0 a0 ctx cc alt
  | #is_compound as c -> p26_c0 a0 ctx cc alt
  | _ -> p26_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p26_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:is_disj/2

   %% clause 0:  is_disj((V2->V1;V0),(V2,!,V1;V0)):-!.
   %% clause 1:  is_disj((V1;V0),(V1;V0)).
   %% clause 2:  is_disj(not(V0),(V0,!,fail;true)).
   %% clause 3:  is_disj(\+V0,(V0,!,fail;true)).
   %% clause 4:  is_disj(V1\=V0,(V1=V0,!,fail;true)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p27 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c4 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (";", 2) -> p27_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 ctx cc alt) alt) | ("\\+", 1) -> p27_c3 a0 a1 ctx cc alt | ("\\=", 2) -> p27_c4 a0 a1 ctx cc alt | ("not", 1) -> p27_c2 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_disj((V2->V1;V0),(V2,!,V1;V0)):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (";", x99, x100) -> let s = (match pl_deref x99 with
  | `Compound2 ("->", x101, x102) -> let s = (rv2 := x101; 1) in if s <> 1 then s else let s = (rv1 := x102; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "->" 2) in if s <> 1 then s else let s = (rv0 := x100; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| ((pl_callable "->" [| !rv2; !rv1 |]) :> plTerm); !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (";", x103, x104) -> let s = (match pl_deref x103 with
  | `Compound2 (",", x105, x106) -> let s = (Jit.unify_sync !rv2 x105) in if s <> 1 then s else let s = (match pl_deref x106 with
  | `Compound2 (",", x107, x108) -> let s = (match pl_deref x107 with `V _ as v -> Jit.bind_plain (v :> plTerm) k109; 1 | t -> Jit.atomic_status t k109) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x108) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| k110; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| !rv2; ((pl_callable "," [| k111; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x104) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| !rv2; ((pl_callable "," [| k112; !rv1 |]) :> plTerm) |]) :> plTerm); !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p27_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable ";" [| ((pl_callable "->" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable ";" [| ((pl_callable "," [| v2; ((pl_callable "," [| k113; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 1:  is_disj((V1;V0),(V1;V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (";", x114, x115) -> let s = (rv1 := x114; 1) in if s <> 1 then s else let s = (rv0 := x115; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (";", x116, x117) -> let s = (Jit.unify_sync !rv1 x116) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x117) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p27_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable ";" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 2:  is_disj(not(V0),(V0,!,fail;true)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("not", x118) -> let s = (rv0 := x118; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "not" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (";", x119, x120) -> let s = (match pl_deref x119 with
  | `Compound2 (",", x121, x122) -> let s = (Jit.unify_sync !rv0 x121) in if s <> 1 then s else let s = (match pl_deref x122 with `V _ as v -> Jit.bind_plain (v :> plTerm) k123; 1 | t -> Jit.unify_sync t k123) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| !rv0; k124 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else let s = (match pl_deref x120 with `V _ as v -> Jit.bind_plain (v :> plTerm) k125; 1 | t -> Jit.atomic_status t k125) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| !rv0; k126 |]) :> plTerm); k127 |]) :> plTerm))
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p27_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k128 |]) :> plTerm); k129 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 3:  is_disj(\+V0,(V0,!,fail;true)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c3_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("\\+", x130) -> let s = (rv0 := x130; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "\\+" [| !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "\\+" 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (";", x131, x132) -> let s = (match pl_deref x131 with
  | `Compound2 (",", x133, x134) -> let s = (Jit.unify_sync !rv0 x133) in if s <> 1 then s else let s = (match pl_deref x134 with `V _ as v -> Jit.bind_plain (v :> plTerm) k135; 1 | t -> Jit.unify_sync t k135) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| !rv0; k136 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else let s = (match pl_deref x132 with `V _ as v -> Jit.bind_plain (v :> plTerm) k137; 1 | t -> Jit.atomic_status t k137) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| !rv0; k138 |]) :> plTerm); k139 |]) :> plTerm))
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p27_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "\\+" [| v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable ";" [| ((pl_callable "," [| v0; k140 |]) :> plTerm); k141 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 4:  is_disj(V1\=V0,(V1=V0,!,fail;true)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c4_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("\\=", x142, x143) -> let s = (rv1 := x142; 1) in if s <> 1 then s else let s = (rv0 := x143; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "\\=" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "\\=" 2) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (";", x144, x145) -> let s = (match pl_deref x144 with
  | `Compound2 (",", x146, x147) -> let s = (match pl_deref x146 with
  | `Compound2 ("=", x148, x149) -> let s = (Jit.unify_sync !rv1 x148) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x149) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| !rv1; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "=" 2) in if s <> 1 then s else let s = (match pl_deref x147 with `V _ as v -> Jit.bind_plain (v :> plTerm) k150; 1 | t -> Jit.unify_sync t k150) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=" [| !rv1; !rv0 |]) :> plTerm); k151 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else let s = (match pl_deref x145 with `V _ as v -> Jit.bind_plain (v :> plTerm) k152; 1 | t -> Jit.atomic_status t k152) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| !rv1; !rv0 |]) :> plTerm); k153 |]) :> plTerm); k154 |]) :> plTerm))
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p27_c4_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "\\=" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable ";" [| ((pl_callable "," [| ((pl_callable "=" [| v1; v0 |]) :> plTerm); k155 |]) :> plTerm); k156 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

let () = Jit.register "c4d6dae800c2179a88e08dba09465b2c" (fun () ->
  Jit.install "user" "intersect_vars" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "varbag" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "extract_disj" 7 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install "user" "sort_vars" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "treat_disj" 3 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "find_vars" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "intersect_sorted_vars" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "eliminate_disjunctions" 4 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "extract_disj" 4 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "gather_disj" 4 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "copy2" 5 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "sort_vars" 2 (fun args ctx cc alt -> p12 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "find_vars" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "copy" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "varbag" 5 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "make_sym" 2 (fun args ctx cc alt -> p16 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p17 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "inst_vars" 1 (fun args ctx cc alt -> p18 args.(0) ctx cc alt);
  Jit.install "user" "varbag" 3 (fun args ctx cc alt -> p19 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "copy2" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "make_dummy_clauses" 4 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "varset" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "split_vars" 4 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "retrieve_sym" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p26 args.(0) ctx cc alt);
  Jit.install "user" "is_disj" 2 (fun args ctx cc alt -> p27 args.(0) args.(1) ctx cc alt);
  ())
