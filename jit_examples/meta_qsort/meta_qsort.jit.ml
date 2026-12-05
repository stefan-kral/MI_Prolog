[@@@warning "-a"]
open MI_Pl
let m2 = Jit.module_ "user"
let r3 = Jit.find_ref "user" "nonvar" 1
let r4 = Jit.find_ref "user" "var" 1
let k10 : plTerm = (`Atom "fail" : plTerm)
let k11 : plTerm = (`Atom "fail" : plTerm)
let k14 : plTerm = (`Atom "fail" : plTerm)
let k15 : plTerm = (`Atom "true" : plTerm)
let k16 : plTerm = (`Atom "fail" : plTerm)
let k17 : plTerm = (`Atom "true" : plTerm)
let k19 : plTerm = (`Atom "!" : plTerm)
let k20 : plTerm = (`Atom "true" : plTerm)
let k21 : plTerm = (`Atom "!" : plTerm)
let k22 : plTerm = (`Atom "true" : plTerm)
let r23 = Jit.find_ref "user" "number" 1
let k24 : plTerm = (`Atom "qsort" : plTerm)
let k28 : plTerm = (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (33)), (`Cons ((plIntTerm (94)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (46)), (`Cons ((plIntTerm (83)), (`Cons ((plIntTerm (65)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (32)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (47)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (82)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (55)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (39)), (`Cons ((plIntTerm (81)), (`Cons ((plIntTerm (90)), (`Cons ((plIntTerm (37)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (0)), (`Cons ((plIntTerm (66)), (`Cons ((plIntTerm (51)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (31)), (`Cons ((plIntTerm (63)), (`Cons ((plIntTerm (75)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (95)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (61)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (92)), (`Cons ((plIntTerm (40)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (59)), (`Cons ((plIntTerm (8)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k29 : plTerm = (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (33)), (`Cons ((plIntTerm (94)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (46)), (`Cons ((plIntTerm (83)), (`Cons ((plIntTerm (65)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (32)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (47)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (82)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (55)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (39)), (`Cons ((plIntTerm (81)), (`Cons ((plIntTerm (90)), (`Cons ((plIntTerm (37)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (0)), (`Cons ((plIntTerm (66)), (`Cons ((plIntTerm (51)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (31)), (`Cons ((plIntTerm (63)), (`Cons ((plIntTerm (75)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (95)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (61)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (92)), (`Cons ((plIntTerm (40)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (59)), (`Cons ((plIntTerm (8)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k30 : plTerm = (`Atom "qsort" : plTerm)
let k31 : plTerm = (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (17)), (`Cons ((plIntTerm (33)), (`Cons ((plIntTerm (94)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (46)), (`Cons ((plIntTerm (83)), (`Cons ((plIntTerm (65)), (`Cons ((plIntTerm (2)), (`Cons ((plIntTerm (32)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (47)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (82)), (`Cons ((plIntTerm (6)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (55)), (`Cons ((plIntTerm (29)), (`Cons ((plIntTerm (39)), (`Cons ((plIntTerm (81)), (`Cons ((plIntTerm (90)), (`Cons ((plIntTerm (37)), (`Cons ((plIntTerm (10)), (`Cons ((plIntTerm (0)), (`Cons ((plIntTerm (66)), (`Cons ((plIntTerm (51)), (`Cons ((plIntTerm (7)), (`Cons ((plIntTerm (21)), (`Cons ((plIntTerm (85)), (`Cons ((plIntTerm (27)), (`Cons ((plIntTerm (31)), (`Cons ((plIntTerm (63)), (`Cons ((plIntTerm (75)), (`Cons ((plIntTerm (4)), (`Cons ((plIntTerm (95)), (`Cons ((plIntTerm (99)), (`Cons ((plIntTerm (11)), (`Cons ((plIntTerm (28)), (`Cons ((plIntTerm (61)), (`Cons ((plIntTerm (74)), (`Cons ((plIntTerm (18)), (`Cons ((plIntTerm (92)), (`Cons ((plIntTerm (40)), (`Cons ((plIntTerm (53)), (`Cons ((plIntTerm (59)), (`Cons ((plIntTerm (8)), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k56 : plTerm = (`Atom "true" : plTerm)
let k57 : plTerm = (`Atom "true" : plTerm)
let k72 : plTerm = (`Atom "!" : plTerm)
let k77 : plTerm = (`Atom "!" : plTerm)
let k78 : plTerm = (`Atom "!" : plTerm)
let k79 : plTerm = (`Atom "!" : plTerm)
let k96 : plTerm = (`Atom "true" : plTerm)
let k97 : plTerm = (`Atom "true" : plTerm)
let k98 : plTerm = (`Atom "qsort" : plTerm)
let k99 : plTerm = (`Atom "qsort" : plTerm)
let k100 : plTerm = (`Atom "true" : plTerm)
let k101 : plTerm = (`Atom "true" : plTerm)
let k104 : plTerm = (`Atom "true" : plTerm)
let k105 : plTerm = (`Atom "true" : plTerm)
let r106 = Jit.find_ref "user" "=<" 2

let rec jit_dummy () = ()

(* ==========================================================================
   user:interpret/1

   %% clause 0:  interpret(V0):-interpret(V0,V1),(nonvar(V1)->interpret(V1);true).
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

(* clause 0:  interpret(V0):-interpret(V0,V1),(nonvar(V1)->interpret(V1);true). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> cc alt) alt1 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt1; let alt = alt1 in (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> cc alt) alt1 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt1; let alt = alt1 in (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt))) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:interpret/2

   %% clause 0:  interpret(V1,V0):-var(V1),!,fail.
   %% clause 1:  interpret((V2,V1),V0):-!,interpret(V2,V3),(nonvar(V3)->V0=(V3,V1);interpret(V1,V0)).
   %% clause 2:  interpret((V2;V1),V0):-!,interpret_disjunction(V2,V1,V0).
   %% clause 3:  interpret((V2->V1),V0):-!,interpret_disjunction((V2->V1),fail,V0).
   %% clause 4:  interpret(\+V1,V0):-!,interpret_disjunction((V1->fail),true,V0).
   %% clause 5:  interpret(!,true):-!.
   %% clause 6:  interpret(V1,V0):-number(V1),!,fail.
   %% clause 7:  interpret(V1,V0):-is_built_in(V1),!,interpret_built_in(V1).
   %% clause 8:  interpret(V1,V0):-define(V1,V2),interpret(V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> (match s with "!" -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt))
  | `Int z -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with (",", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | ("->", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | (";", 2) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | ("\\+", 1) -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt))
  | _ -> p1_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p1_c8 a0 a1 ctx cc alt) alt)) alt)) alt)

(* clause 0:  interpret(V1,V0):-var(V1),!,fail. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r4 [| v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r4 [| v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) alt) alt else plFail alt)) alt) alt) alt

(* clause 1:  interpret((V2,V1),V0):-!,interpret(V2,V3),(nonvar(V3)->V0=(V3,V1);interpret(V1,V0)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (",", x6, x7) -> let s = (rv2 := x6; 1) in if s <> 1 then s else let s = (rv1 := x7; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "," [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt5 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt5 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt5; let alt = alt5 in plUnify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) cc alt) alt) alt else plFail alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt5 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt5 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt5; let alt = alt5 in plUnify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) cc alt) alt) alt else plFail alt))) alt) alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "," [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt5 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt5 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt5; let alt = alt5 in plUnify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) cc alt) alt) alt else plFail alt))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt5 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt5 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v3 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt5; let alt = alt5 in plUnify v0 ((pl_callable "," [| v3; v1 |]) :> plTerm) cc alt) alt) alt else plFail alt))) alt) alt else plFail alt)), cp)))) alt) alt) alt

(* clause 2:  interpret((V2;V1),V0):-!,interpret_disjunction(V2,V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 (";", x8, x9) -> let s = (rv2 := x8; 1) in if s <> 1 then s else let s = (rv1 := x9; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable ";" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t ";" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable ";" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (v1) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt

(* clause 3:  interpret((V2->V1),V0):-!,interpret_disjunction((V2->V1),fail,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("->", x12, x13) -> let s = (rv2 := x12; 1) in if s <> 1 then s else let s = (rv1 := x13; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| !rv2; !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "->" 2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) (k11) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) (k11) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p1_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "->" [| v2; v1 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) (k11) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v2; v1 |]) :> plTerm)) (k11) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt

(* clause 4:  interpret(\+V1,V0):-!,interpret_disjunction((V1->fail),true,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound1 ("\\+", x18) -> let s = (rv1 := x18; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "\\+" [| !rv1 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "\\+" 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; k16 |]) :> plTerm)) (k17) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; k16 |]) :> plTerm)) (k17) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p1_c4_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "\\+" [| v1 |]) :> plTerm) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; k16 |]) :> plTerm)) (k17) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (((pl_callable "->" [| v1; k16 |]) :> plTerm)) (k17) (v0) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt

(* clause 5:  interpret(!,true):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k19; 1 | t -> Jit.atomic_status t k19) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k20; 1 | t -> Jit.atomic_status t k20) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p1_c5_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 k21 (fun alt -> plUnify a1 k22 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 6:  interpret(V1,V0):-number(V1),!,fail. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r23 [| v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c6_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r23 [| v1 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plFail alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plFail alt), cp)))) alt) alt else plFail alt)) alt) alt) alt

(* clause 7:  interpret(V1,V0):-is_built_in(V1),!,interpret_built_in(V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c7_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c7_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt

(* clause 8:  interpret(V1,V0):-define(V1,V2),interpret(V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c8_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c8_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:define/2

   %% clause 0:  define(qsort,qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[])).
   %% clause 1:  define(qsort([V3|V6],V1,V5),(partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]))).
   %% clause 2:  define(qsort([],V0,V0),true).
   %% clause 3:  define(partition([V4|V0],V1,[V4|V2],V3),(V4=<V1,!,partition(V0,V1,V2,V3))).
   %% clause 4:  define(partition([V4|V0],V1,V2,[V4|V3]),partition(V0,V1,V2,V3)).
   %% clause 5:  define(partition([],V0,[],[]),true).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "qsort" -> p2_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("partition", 4) -> p2_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c5 a0 a1 ctx cc alt) alt)) alt) | ("qsort", 3) -> p2_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 ctx cc alt) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  define(qsort,qsort([27,74,17,33,94,18,46,83,65,2,32,53,28,85,99,47,28,82,6,11,55,29,39,81,90,37,10,0,66,51,7,21,85,27,31,63,75,4,95,99,11,28,61,74,18,92,40,53,59,8],V0,[])). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k24; 1 | t -> Jit.atomic_status t k24) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("qsort", xs) when Array.length xs = 3 -> let x25 = xs.(0) in let x26 = xs.(1) in let x27 = xs.(2) in let s = (match pl_deref x25 with `V _ as v -> Jit.bind_plain (v :> plTerm) k28; 1 | t -> Jit.unify_sync t k28) in if s <> 1 then s else let s = (rv0 := x26; 1) in if s <> 1 then s else let s = (match pl_deref x27 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| k29; !rv0; Jit.dummy |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "qsort" 3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k30 (fun alt -> plUnify a1 ((pl_callable "qsort" [| k31; v0; Jit.dummy |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  define(qsort([V3|V6],V1,V5),(partition(V6,V3,V0,V4),qsort(V4,V2,V5),qsort(V0,V1,[V3|V2]))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("qsort", xs) when Array.length xs = 3 -> let x32 = xs.(0) in let x33 = xs.(1) in let x34 = xs.(2) in let s = (match pl_deref x32 with
  | #is_CONS as c -> let h35 = head_of_CONS c and t36 = tail_of_CONS c in
                     let s = (rv3 := h35; 1) in if s <> 1 then s else (rv6 := t36; 1)
  | `V _ as v -> (rv6 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv6); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else let s = (rv1 := x33; 1) in if s <> 1 then s else let s = (rv5 := x34; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv5 := plFreshVar (); rv1 := plFreshVar (); rv6 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| (Jit.cons !rv3 !rv6); !rv1; !rv5 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "qsort" 3) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (",", x37, x38) -> let s = (match pl_deref x37 with
  | `CompoundN ("partition", xs) when Array.length xs = 4 -> let x39 = xs.(0) in let x40 = xs.(1) in let x41 = xs.(2) in let x42 = xs.(3) in let s = (Jit.unify_sync !rv6 x39) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x40) in if s <> 1 then s else let s = (rv0 := x41; 1) in if s <> 1 then s else let s = (rv4 := x42; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv4 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| !rv6; !rv3; !rv0; !rv4 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "partition" 4) in if s <> 1 then s else let s = (match pl_deref x38 with
  | `Compound2 (",", x43, x44) -> let s = (match pl_deref x43 with
  | `CompoundN ("qsort", xs) when Array.length xs = 3 -> let x45 = xs.(0) in let x46 = xs.(1) in let x47 = xs.(2) in let s = (Jit.unify_sync !rv4 x45) in if s <> 1 then s else let s = (rv2 := x46; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv5 x47) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "qsort" [| !rv4; !rv2; !rv5 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "qsort" 3) in if s <> 1 then s else let s = (match pl_deref x44 with
  | `CompoundN ("qsort", xs) when Array.length xs = 3 -> let x48 = xs.(0) in let x49 = xs.(1) in let x50 = xs.(2) in let s = (Jit.unify_sync !rv0 x48) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x49) in if s <> 1 then s else let s = (match pl_deref x50 with
  | #is_CONS as c -> let h51 = head_of_CONS c and t52 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv3 h51) in if s <> 1 then s else (Jit.unify_sync !rv2 t52)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv3 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "qsort" [| !rv0; !rv1; (Jit.cons !rv3 !rv2) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "qsort" 3) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "qsort" [| !rv4; !rv2; !rv5 |]) :> plTerm); ((pl_callable "qsort" [| !rv0; !rv1; (Jit.cons !rv3 !rv2) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); rv4 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "partition" [| !rv6; !rv3; !rv0; !rv4 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| !rv4; !rv2; !rv5 |]) :> plTerm); ((pl_callable "qsort" [| !rv0; !rv1; (Jit.cons !rv3 !rv2) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v6 = !rv6 in let v1 = !rv1 in let v5 = !rv5 in let v0 = !rv0 in let v4 = !rv4 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v6 = plFreshVar () in let v1 = plFreshVar () in let v5 = plFreshVar () in let v0 = plFreshVar () in let v4 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 ((pl_callable "qsort" [| (Jit.cons v3 v6); v1; v5 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "," [| ((pl_callable "partition" [| v6; v3; v0; v4 |]) :> plTerm); ((pl_callable "," [| ((pl_callable "qsort" [| v4; v2; v5 |]) :> plTerm); ((pl_callable "qsort" [| v0; v1; (Jit.cons v3 v2) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 2:  define(qsort([],V0,V0),true). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("qsort", xs) when Array.length xs = 3 -> let x53 = xs.(0) in let x54 = xs.(1) in let x55 = xs.(2) in let s = (match pl_deref x53 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else let s = (rv0 := x54; 1) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x55) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "qsort" [| Jit.dummy; !rv0; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "qsort" 3) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k56; 1 | t -> Jit.atomic_status t k56) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "qsort" [| Jit.dummy; v0; v0 |]) :> plTerm) (fun alt -> plUnify a1 k57 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 3:  define(partition([V4|V0],V1,[V4|V2],V3),(V4=<V1,!,partition(V0,V1,V2,V3))). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 ctx cc alt | [] ->
  let rv4 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("partition", xs) when Array.length xs = 4 -> let x58 = xs.(0) in let x59 = xs.(1) in let x60 = xs.(2) in let x61 = xs.(3) in let s = (match pl_deref x58 with
  | #is_CONS as c -> let h62 = head_of_CONS c and t63 = tail_of_CONS c in
                     let s = (rv4 := h62; 1) in if s <> 1 then s else (rv0 := t63; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else let s = (rv1 := x59; 1) in if s <> 1 then s else let s = (match pl_deref x60 with
  | #is_CONS as c -> let h64 = head_of_CONS c and t65 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv4 h64) in if s <> 1 then s else (rv2 := t65; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv4 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else let s = (rv3 := x61; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| (Jit.cons !rv4 !rv0); !rv1; (Jit.cons !rv4 !rv2); !rv3 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "partition" 4) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `Compound2 (",", x66, x67) -> let s = (match pl_deref x66 with
  | `Compound2 ("=<", x68, x69) -> let s = (Jit.unify_sync !rv4 x68) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x69) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| !rv4; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "=<" 2) in if s <> 1 then s else let s = (match pl_deref x67 with
  | `Compound2 (",", x70, x71) -> let s = (match pl_deref x70 with `V _ as v -> Jit.bind_plain (v :> plTerm) k72; 1 | t -> Jit.atomic_status t k72) in if s <> 1 then s else let s = (match pl_deref x71 with
  | `CompoundN ("partition", xs) when Array.length xs = 4 -> let x73 = xs.(0) in let x74 = xs.(1) in let x75 = xs.(2) in let x76 = xs.(3) in let s = (Jit.unify_sync !rv0 x73) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x74) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x75) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x76) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "partition" 4) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| k77; ((pl_callable "partition" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "," [| ((pl_callable "=<" [| !rv4; !rv1 |]) :> plTerm); ((pl_callable "," [| k78; ((pl_callable "partition" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "," 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v4 = !rv4 in let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "partition" [| (Jit.cons v4 v0); v1; (Jit.cons v4 v2); v3 |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "," [| ((pl_callable "=<" [| v4; v1 |]) :> plTerm); ((pl_callable "," [| k79; ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 4:  define(partition([V4|V0],V1,V2,[V4|V3]),partition(V0,V1,V2,V3)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 ctx cc alt | [] ->
  let rv4 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("partition", xs) when Array.length xs = 4 -> let x80 = xs.(0) in let x81 = xs.(1) in let x82 = xs.(2) in let x83 = xs.(3) in let s = (match pl_deref x80 with
  | #is_CONS as c -> let h84 = head_of_CONS c and t85 = tail_of_CONS c in
                     let s = (rv4 := h84; 1) in if s <> 1 then s else (rv0 := t85; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else let s = (rv1 := x81; 1) in if s <> 1 then s else let s = (rv2 := x82; 1) in if s <> 1 then s else let s = (match pl_deref x83 with
  | #is_CONS as c -> let h86 = head_of_CONS c and t87 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv4 h86) in if s <> 1 then s else (rv3 := t87; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv4 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else 1
  | `V _ as v -> (rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| (Jit.cons !rv4 !rv0); !rv1; !rv2; (Jit.cons !rv4 !rv3) |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "partition" 4) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | `CompoundN ("partition", xs) when Array.length xs = 4 -> let x88 = xs.(0) in let x89 = xs.(1) in let x90 = xs.(2) in let x91 = xs.(3) in let s = (Jit.unify_sync !rv0 x88) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x89) in if s <> 1 then s else let s = (Jit.unify_sync !rv2 x90) in if s <> 1 then s else let s = (Jit.unify_sync !rv3 x91) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "partition" [| !rv0; !rv1; !rv2; !rv3 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "partition" 4) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v4 = !rv4 in let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c4_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "partition" [| (Jit.cons v4 v0); v1; v2; (Jit.cons v4 v3) |]) :> plTerm) (fun alt -> plUnify a1 ((pl_callable "partition" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 5:  define(partition([],V0,[],[]),true). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c5_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `CompoundN ("partition", xs) when Array.length xs = 4 -> let x92 = xs.(0) in let x93 = xs.(1) in let x94 = xs.(2) in let x95 = xs.(3) in let s = (match pl_deref x92 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else let s = (rv0 := x93; 1) in if s <> 1 then s else let s = (match pl_deref x94 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else let s = (match pl_deref x95 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "partition" [| Jit.dummy; !rv0; Jit.dummy; Jit.dummy |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "partition" 4) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k96; 1 | t -> Jit.atomic_status t k96) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p2_c5_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "partition" [| Jit.dummy; v0; Jit.dummy; Jit.dummy |]) :> plTerm) (fun alt -> plUnify a1 k97 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-interpret(qsort).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 ctx cc alt
  | `Nil _ -> p3_c0 a0 a1 ctx cc alt
  | #is_CONS -> p3_c0 a0 a1 ctx cc alt
  | `Atom s -> p3_c0 a0 a1 ctx cc alt
  | `Int z -> p3_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p3_c0 a0 a1 ctx cc alt
  | _ -> p3_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-interpret(qsort). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k99) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k99) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:is_built_in/1

   %% clause 0:  is_built_in(true).
   %% clause 1:  is_built_in(V1=<V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "true" -> p4_c0 a0 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=<", 2) -> p4_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  is_built_in(true). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k100; 1 | t -> Jit.atomic_status t k100) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k101 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  is_built_in(V1=<V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("=<", x102, x103) -> let s = (rv1 := x102; 1) in if s <> 1 then s else let s = (rv0 := x103; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "=<" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "=<" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "=<" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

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
   user:interpret_built_in/1

   %% clause 0:  interpret_built_in(true).
   %% clause 1:  interpret_built_in(V1=<V0):-V1=<V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "true" -> p6_c0 a0 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("=<", 2) -> p6_c1 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  interpret_built_in(true). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k104; 1 | t -> Jit.atomic_status t k104) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k105 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  interpret_built_in(V1=<V0):-V1=<V0. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("=<", x107, x108) -> let s = (rv1 := x107; 1) in if s <> 1 then s else let s = (rv0 := x108; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "=<" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "=<" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then cc alt else plFail alt
 | None -> !r106 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 ((pl_callable "=<" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then cc alt else plFail alt
 | None -> !r106 [| v1; v0 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt

(* ==========================================================================
   user:interpret_disjunction/3

   %% clause 0:  interpret_disjunction((V1->V0),V2,V3):-interpret(V1,V4),!,(nonvar(V4)->V3=(V4->V0);interpret(V0,V3)).
   %% clause 1:  interpret_disjunction((V1->V0),V2,V3):-!,interpret(V2,V3).
   %% clause 2:  interpret_disjunction(V0,V1,V2):-interpret(V0,V2).
   %% clause 3:  interpret_disjunction(V0,V1,V2):-interpret(V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("->", 2) -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt))
  | _ -> p7_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c3 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  interpret_disjunction((V1->V0),V2,V3):-interpret(V1,V4),!,(nonvar(V4)->V3=(V4->V0);interpret(V0,V3)). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("->", x110, x111) -> let s = (rv1 := x110; 1) in if s <> 1 then s else let s = (rv0 := x111; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "->" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let alt109 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt109 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt109; let alt = alt109 in plUnify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) cc alt) alt) alt else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let alt109 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt109 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt109; let alt = alt109 in plUnify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) cc alt) alt) alt else plFail alt))), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 ((pl_callable "->" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v4) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let alt109 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt109 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt109; let alt = alt109 in plUnify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) cc alt) alt) alt else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let alt109 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt109 in (if not !limits_active || limits_check (ctx.depth + 1) then !r3 [| v4 |] { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt109; let alt = alt109 in plUnify v3 ((pl_callable "->" [| v4; v0 |]) :> plTerm) cc alt) alt) alt else plFail alt))), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  interpret_disjunction((V1->V0),V2,V3):-!,interpret(V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | `Compound2 ("->", x112, x113) -> let s = (rv1 := x112; 1) in if s <> 1 then s else let s = (rv0 := x113; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "->" [| !rv1; !rv0 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "->" 2) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp))) end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 ((pl_callable "->" [| v1; v0 |]) :> plTerm) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v3) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt) alt) alt

(* clause 2:  interpret_disjunction(V0,V1,V2):-interpret(V0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* clause 3:  interpret_disjunction(V0,V1,V2):-interpret(V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) { source_module = m2; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

let () = Jit.register "9f097b1f603cff0a5c3fcacd64102a67" (fun () ->
  Jit.install "user" "interpret" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install "user" "interpret" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "define" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "is_built_in" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install "user" "interpret_built_in" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install "user" "interpret_disjunction" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  ())
