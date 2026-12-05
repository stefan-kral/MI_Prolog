[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let k2 : plTerm = (plIntTerm (0))
let k3 : plTerm = (plIntTerm (0))
let k4 : Z.t = (Z.of_string "1")
let k6 : plTerm = (plIntTerm (1))
let r7 = Jit.find_ref "user" "is" 2
let k12 : Z.t = (Z.of_string "0")
let k13 : plTerm = (plIntTerm (0))
let k14 : plTerm = (plIntTerm (0))
let k15 : Z.t = (Z.of_string "1")
let k17 : plTerm = (plIntTerm (1))
let k20 : plTerm = ((pl_callable "dummy" [| (`Nil () : plTerm) |]) :> plTerm)
let k21 : plTerm = ((pl_callable "dummy" [| (`Nil () : plTerm) |]) :> plTerm)
let k22 : plTerm = ((pl_callable "dummy" [| (`Nil () : plTerm) |]) :> plTerm)
let k23 : Z.t = (Z.of_string "0")
let k24 : plTerm = (plIntTerm (0))
let k27 : plTerm = (plIntTerm (0))
let k28 : Z.t = (Z.of_string "1")
let k30 : plTerm = (plIntTerm (1))
let k35 : Z.t = (Z.of_string "0")
let k38 : plTerm = (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k39 : plTerm = (`Atom "a" : plTerm)
let k40 : plTerm = (`Atom "a" : plTerm)
let k41 : plTerm = (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k42 : plTerm = (`Atom "a" : plTerm)
let k43 : plTerm = (`Atom "a" : plTerm)
let k44 : plTerm = (plIntTerm (21))
let k45 : plTerm = (plIntTerm (21))
let k46 : plTerm = (plIntTerm (100))
let k47 : plTerm = (plIntTerm (10))
let k48 : plTerm = (plIntTerm (4))
let k49 : plTerm = (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm), (`Cons ((`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k50 : plTerm = (plIntTerm (100))
let k51 : plTerm = (plIntTerm (10))
let k52 : plTerm = (plIntTerm (4))
let k53 : plTerm = (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm), (`Cons ((`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Cons ((`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Cons ((`Atom "b" : plTerm), (`Cons ((`Atom "a" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k57 : plTerm = (plIntTerm (1))
let r58 = Jit.find_ref "user" "arg" 3
let r59 = Jit.find_ref "user" "functor" 3
let r64 = Jit.find_ref "user" "var" 1
let r69 = Jit.find_ref "user" "append" 3
let r70 = Jit.find_ref "user" "nonvar" 1
let r75 = Jit.find_ref "user" "atom" 1
let k80 : plTerm = (plIntTerm (0))
let k81 : plTerm = (plIntTerm (0))
let k84 : Z.t = (Z.of_string "0")
let k86 : plTerm = (plIntTerm (0))
let r87 = Jit.find_ref "user" "=:=" 2
let k88 : Z.t = (Z.of_string "1")
let k89 : plTerm = (plIntTerm (1))
let k90 : Z.t = (Z.of_string "1")
let k92 : plTerm = (plIntTerm (1))
let k96 : Z.t = (Z.of_string "0")
let k97 : plTerm = (plIntTerm (17))
let k98 : plTerm = (plIntTerm (251))
let r99 = Jit.find_ref "user" "length" 2
let k102 : plTerm = (`Atom "pattern" : plTerm)
let k103 : plTerm = (`Atom "pattern" : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:init/5

   %% clause 0:  init(V0,V1,V2,V3,V4):-init(V0,V1,V1,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt
  | `Nil _ -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_CONS -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt
  | `Atom s -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt
  | `Int z -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt
  | #is_compound as c -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt
  | _ -> p0_c0 a0 a1 a2 a3 a4 ctx cc alt

(* clause 0:  init(V0,V1,V2,V3,V4):-init(V0,V1,V1,V2,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:get_pats/4

   %% clause 0:  get_pats(0,V0,[],V1):-!.
   %% clause 1:  get_pats(V0,[V2|V1],[V2|V3],V4):-V5isV0-1,get_pats(V5,V1,V3,V4).
   %% clause 2:  get_pats(V0,[],V1,V2):-get_pats(V0,V2,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Nil _ -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | `Int z -> if Z.equal z k12 then p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)) alt) else p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_compound as c -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p1_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  get_pats(0,V0,[],V1):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k2; 1 | t -> Jit.atomic_status t k2) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv1 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k3 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 Jit.dummy (fun alt -> plUnify a3 v1 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt

(* clause 1:  get_pats(V0,[V2|V1],[V2|V3],V4):-V5isV0-1,get_pats(V5,V1,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h8 = head_of_CONS c and t9 = tail_of_CONS c in
                     let s = (rv2 := h8; 1) in if s <> 1 then s else (rv1 := t9; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h10 = head_of_CONS c and t11 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv2 h10) in if s <> 1 then s else (rv3 := t11; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv2 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k6 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt)) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v2 v1) (fun alt -> plUnify a2 (Jit.cons v2 v3) (fun alt -> plUnify a3 v4 (fun alt -> flush_wakeups (fun alt -> (let kk5 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k4) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk5 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k6 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk5 alt) alt))) alt) alt) alt) alt) alt

(* clause 2:  get_pats(V0,[],V1,V2):-get_pats(V0,V2,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c2_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:fill/3

   %% clause 0:  fill(0,V0,V0):-!.
   %% clause 1:  fill(V0,V1,[dummy([])|V2]):-V3isV0-1,fill(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p2_c1 a0 a1 a2 ctx cc alt
  | #is_CONS -> p2_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> p2_c1 a0 a1 a2 ctx cc alt
  | `Int z -> if Z.equal z k23 then p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt) else p2_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p2_c1 a0 a1 a2 ctx cc alt
  | _ -> p2_c1 a0 a1 a2 ctx cc alt

(* clause 0:  fill(0,V0,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k13; 1 | t -> Jit.atomic_status t k13) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 k14 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  fill(V0,V1,[dummy([])|V2]):-V3isV0-1,fill(V3,V1,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h18 = head_of_CONS c and t19 = tail_of_CONS c in
                     let s = (match pl_deref h18 with `V _ as v -> Jit.bind_plain (v :> plTerm) k20; 1 | t -> Jit.unify_sync t k20) in if s <> 1 then s else (rv2 := t19; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k21 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in 
    (let kk16 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k15) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk16 alt) alt
 | None -> !r7 [| v3; ((pl_callable "-" [| v0; k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk16 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 (Jit.cons k22 v2) (fun alt -> flush_wakeups (fun alt -> (let kk16 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v3) (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k15) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk16 alt) alt
 | None -> !r7 [| v3; ((pl_callable "-" [| v0; k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk16 alt) alt))) alt) alt) alt) alt

(* ==========================================================================
   user:split/4

   %% clause 0:  split(0,[V1|V0],V1,V0):-!.
   %% clause 1:  split(V0,[V2|V1],V3,[V2|V4]):-V5isV0-1,split(V5,V1,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p3_c1 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> p3_c1 a0 a1 a2 a3 ctx cc alt
  | `Int z -> if Z.equal z k35 then p3_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 ctx cc alt) alt) else p3_c1 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> p3_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> p3_c1 a0 a1 a2 a3 ctx cc alt

(* clause 0:  split(0,[V1|V0],V1,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k24; 1 | t -> Jit.atomic_status t k24) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h25 = head_of_CONS c and t26 = tail_of_CONS c in
                     let s = (rv1 := h25; 1) in if s <> 1 then s else (rv0 := t26; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 k27 (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt

(* clause 1:  split(V0,[V2|V1],V3,[V2|V4]):-V5isV0-1,split(V5,V1,V3,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h31 = head_of_CONS c and t32 = tail_of_CONS c in
                     let s = (rv2 := h31; 1) in if s <> 1 then s else (rv1 := t32; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h33 = head_of_CONS c and t34 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv2 h33) in if s <> 1 then s else (rv4 := t34; 1)
  | `V _ as v -> (rv4 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv2 !rv4))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let kk29 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k28) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk29 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k30 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt)) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v2 v1) (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> (let kk29 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v5) (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k28) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk29 alt) alt
 | None -> !r7 [| v5; ((pl_callable "-" [| v0; k30 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt))) alt) alt) alt) alt) alt

(* ==========================================================================
   user:p_investigate/2

   %% clause 0:  p_investigate([],V0).
   %% clause 1:  p_investigate([V2|V1],V0):-p_match(V0,V2),p_investigate(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p4_c0 a0 a1 ctx cc alt
  | #is_CONS -> p4_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  p_investigate([],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  p_investigate([V2|V1],V0):-p_match(V0,V2),p_investigate(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h36 = head_of_CONS c and t37 = tail_of_CONS c in
                     let s = (rv2 := h36; 1) in if s <> 1 then s else (rv1 := t37; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]],[a,a,a,b,[b,a],b,a,b,a]],V12),randomize(V12,V11,21),!,investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a,star(V2),star(V3)],[star(V3),star(V2),star(V2),star(V3),[star(V3)],[star(V2)]],[V9,V4,star(V5),[b,a],star(V6),V7,V8]]).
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

(* clause 0:  benchmark(V1,V0):-init(100,10,4,[[a,a,a,b,b,b,b,a,a,a,a,a,b,b,a,a,a],[a,a,b,b,b,b,a,a,[a,a],[b,b]],[a,a,a,b,[b,a],b,a,b,a]],V12),randomize(V12,V11,21),!,investigate(V11,[[star(V3),V10,star(V2),V10,a,star(V3),a,star(V2),star(V3)],[star(V3),star(V2),star(V2),star(V3),[star(V3)],[star(V2)]],[V9,V4,star(V5),[b,a],star(V6),V7,V8]]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in let v2 = plFreshVar () in let v10 = plFreshVar () in let v3 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k50) (k51) (k52) (k53) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v12) (v11) (k45) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons k43 (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons k42 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.dummy) Jit.dummy)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k41 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.dummy))))))) Jit.dummy)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons k43 (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons k42 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.dummy) Jit.dummy)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k41 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.dummy))))))) Jit.dummy)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v9 = plFreshVar () in let v2 = plFreshVar () in let v10 = plFreshVar () in let v3 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k50) (k51) (k52) (k53) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v12) (v11) (k45) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons k43 (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons k42 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.dummy) Jit.dummy)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k41 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.dummy))))))) Jit.dummy)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v11) ((Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons v10 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons v10 (Jit.cons k43 (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons k42 (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy))))))))) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) (Jit.cons (Jit.cons ((pl_callable "star" [| v3 |]) :> plTerm) Jit.dummy) (Jit.cons (Jit.cons ((pl_callable "star" [| v2 |]) :> plTerm) Jit.dummy) Jit.dummy)))))) (Jit.cons (Jit.cons v9 (Jit.cons v4 (Jit.cons ((pl_callable "star" [| v5 |]) :> plTerm) (Jit.cons k41 (Jit.cons ((pl_callable "star" [| v6 |]) :> plTerm) (Jit.cons v7 (Jit.cons v8 Jit.dummy))))))) Jit.dummy)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:p_match/2

   %% clause 0:  p_match([],V0).
   %% clause 1:  p_match([V2|V1],V0):-(match(V0,V2),fail;true),p_match(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 a1 ctx cc alt
  | #is_CONS -> p6_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  p_match([],V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt

(* clause 1:  p_match([V2|V1],V0):-(match(V0,V2),fail;true),p_match(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h55 = head_of_CONS c and t56 = tail_of_CONS c in
                     let s = (rv2 := h55; 1) in if s <> 1 then s else (rv1 := t56; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let kk54 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> kk54 alt) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt))) end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let kk54 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> kk54 alt) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)))) alt) alt) alt

(* ==========================================================================
   user:property/3

   %% clause 0:  property([],V0,V1):-fail.
   %% clause 1:  property([V1|V0],V2,V3):-functor(V1,V2,V4),!,arg(1,V1,V3).
   %% clause 2:  property([V1|V0],V2,V3):-property(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  property([],V0,V1):-fail. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    plFail alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> plFail alt) alt) alt) alt) alt

(* clause 1:  property([V1|V0],V2,V3):-functor(V1,V2,V4),!,arg(1,V1,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h60 = head_of_CONS c and t61 = tail_of_CONS c in
                     let s = (rv1 := h60; 1) in if s <> 1 then s else (rv0 := t61; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r59 [| v1; v2; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r58 [| k57; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r58 [| k57; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r59 [| v1; v2; v4 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r58 [| k57; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r58 [| k57; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  property([V1|V0],V2,V3):-property(V0,V2,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h62 = head_of_CONS c and t63 = tail_of_CONS c in
                     let s = (rv1 := h62; 1) in if s <> 1 then s else (rv0 := t63; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:match/2

   %% clause 0:  match([],[]):-!.
   %% clause 1:  match([V3|V2],[V1|V0]):-var(V1),!,V3=V1,match(V2,V0).
   %% clause 2:  match(V2,[V1|V0]):-nonvar(V1),V1=star(V4),!,append(V4,V3,V2),match(V3,V0).
   %% clause 3:  match([V3|V2],[V1|V0]):-(atom(V3)->V3=V1;match(V3,V1)),match(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p8_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 ctx cc alt) alt)) alt)
  | `Atom s -> p8_c2 a0 a1 ctx cc alt
  | `Int z -> p8_c2 a0 a1 ctx cc alt
  | #is_compound as c -> p8_c2 a0 a1 ctx cc alt
  | _ -> p8_c2 a0 a1 ctx cc alt

(* clause 0:  match([],[]):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 1:  match([V3|V2],[V1|V0]):-var(V1),!,V3=V1,match(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h65 = head_of_CONS c and t66 = tail_of_CONS c in
                     let s = (rv3 := h65; 1) in if s <> 1 then s else (rv2 := t66; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h67 = head_of_CONS c and t68 = tail_of_CONS c in
                     let s = (rv1 := h67; 1) in if s <> 1 then s else (rv0 := t68; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r64 [| v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v1 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v1 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v3 v2) (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r64 [| v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v1 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v1 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt else plFail alt)) alt) alt) alt

(* clause 2:  match(V2,[V1|V0]):-nonvar(V1),V1=star(V4),!,append(V4,V3,V2),match(V3,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv2 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h71 = head_of_CONS c and t72 = tail_of_CONS c in
                     let s = (rv1 := h71; 1) in if s <> 1 then s else (rv0 := t72; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r70 [| v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 ((pl_callable "star" [| v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r69 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r69 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v2 (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r70 [| v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 ((pl_callable "star" [| v4 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r69 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r69 [| v4; v3; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt

(* clause 3:  match([V3|V2],[V1|V0]):-(atom(V3)->V3=V1;match(V3,V1)),match(V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 ctx cc alt | [] ->
  let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h76 = head_of_CONS c and t77 = tail_of_CONS c in
                     let s = (rv3 := h76; 1) in if s <> 1 then s else (rv2 := t77; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h78 = head_of_CONS c and t79 = tail_of_CONS c in
                     let s = (rv1 := h78; 1) in if s <> 1 then s else (rv0 := t79; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v3 = !rv3 in let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in 
    (let kk74 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt73 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk74 alt) alt else plFail alt)) alt73 in (if not !limits_active || limits_check (ctx.depth + 1) then !r75 [| v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt73; let alt = alt73 in plUnify v3 v1 (fun alt -> flush_wakeups kk74 alt) alt) alt) alt else plFail alt))) end
  else if st = 0 then plFail alt
  else p8_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons v3 v2) (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (let kk74 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt73 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk74 alt) alt else plFail alt)) alt73 in (if not !limits_active || limits_check (ctx.depth + 1) then !r75 [| v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt73; let alt = alt73 in plUnify v3 v1 (fun alt -> flush_wakeups kk74 alt) alt) alt) alt else plFail alt)))) alt) alt) alt

(* ==========================================================================
   user:init/6

   %% clause 0:  init(0,V0,V1,V2,V3,V4):-!.
   %% clause 1:  init(V0,V1,V2,V3,V4,[V6|V5]):-fill(V1,[],V10),get_pats(V3,V4,V11),V9isV2-V1,fill(V9,[pattern(V11)|V10],V6),V7isV0-1,(V1=:=0->V8isV2;V8isV1-1),init(V7,V8,V2,V3,V4,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_CONS -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt
  | `Atom s -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt
  | `Int z -> if Z.equal z k96 then p9_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt) else p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt
  | #is_compound as c -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt
  | _ -> p9_c1 a0 a1 a2 a3 a4 a5 ctx cc alt

(* clause 0:  init(0,V0,V1,V2,V3,V4):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k80; 1 | t -> Jit.atomic_status t k80) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 k81 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  init(V0,V1,V2,V3,V4,[V6|V5]):-fill(V1,[],V10),get_pats(V3,V4,V11),V9isV2-V1,fill(V9,[pattern(V11)|V10],V6),V7isV0-1,(V1=:=0->V8isV2;V8isV1-1),init(V7,V8,V2,V3,V4,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h94 = head_of_CONS c and t95 = tail_of_CONS c in
                     let s = (rv6 := h94; 1) in if s <> 1 then s else (rv5 := t95; 1)
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv6 !rv5); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = !rv6 in let v5 = !rv5 in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (Jit.dummy) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v3) (v4) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk93 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) ((Jit.cons ((pl_callable "pattern" [| v11 |]) :> plTerm) v10)) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk91 = (fun alt ->
      (let kk83 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v7) (v8) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt82 = alt in let alt = plPushAlt (fun alt -> (match (try Some (Z.sub (Jit.int_of v1) k88) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk83 alt) alt
 | None -> !r7 [| v8; ((pl_callable "-" [| v1; k89 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk83 alt) alt)) alt82 in (let kk85 = (fun _ -> scc_prune alt82; let alt = alt82 in (match (try Some (Jit.int_of v2) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk83 alt) alt
 | None -> !r7 [| v8; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk83 alt) alt)) in (match (try Some (Z.compare (Jit.int_of v1) k84) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk85 alt else plFail alt
 | None -> !r87 [| v1; k86 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk85 alt) alt))))) in (match (try Some (Z.sub (Jit.int_of v0) k90) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk91 alt) alt
 | None -> !r7 [| v7; ((pl_callable "-" [| v0; k92 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk91 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk93 alt) alt
 | None -> !r7 [| v9; ((pl_callable "-" [| v2; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk93 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p9_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (Jit.dummy) (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v3) (v4) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk93 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v9) ((Jit.cons ((pl_callable "pattern" [| v11 |]) :> plTerm) v10)) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk91 = (fun alt ->
      (let kk83 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v7) (v8) (v2) (v3) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt82 = alt in let alt = plPushAlt (fun alt -> (match (try Some (Z.sub (Jit.int_of v1) k88) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk83 alt) alt
 | None -> !r7 [| v8; ((pl_callable "-" [| v1; k89 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk83 alt) alt)) alt82 in (let kk85 = (fun _ -> scc_prune alt82; let alt = alt82 in (match (try Some (Jit.int_of v2) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk83 alt) alt
 | None -> !r7 [| v8; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk83 alt) alt)) in (match (try Some (Z.compare (Jit.int_of v1) k84) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk85 alt else plFail alt
 | None -> !r87 [| v1; k86 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk85 alt) alt))))) in (match (try Some (Z.sub (Jit.int_of v0) k90) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk91 alt) alt
 | None -> !r7 [| v7; ((pl_callable "-" [| v0; k92 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk91 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v2) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk93 alt) alt
 | None -> !r7 [| v9; ((pl_callable "-" [| v2; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk93 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:randomize/3

   %% clause 0:  randomize([],[],V0):-!.
   %% clause 1:  randomize(V0,[V2|V1],V3):-length(V0,V7),V5isV3*17 mod 251,V6isV5modV7,split(V6,V0,V2,V4),randomize(V4,V1,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_CONS -> p10_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> p10_c1 a0 a1 a2 ctx cc alt
  | `Int z -> p10_c1 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p10_c1 a0 a1 a2 ctx cc alt
  | _ -> p10_c1 a0 a1 a2 ctx cc alt

(* clause 0:  randomize([],[],V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt

(* clause 1:  randomize(V0,[V2|V1],V3):-length(V0,V7),V5isV3*17 mod 251,V6isV5modV7,split(V6,V0,V2,V4),randomize(V4,V1,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h100 = head_of_CONS c and t101 = tail_of_CONS c in
                     let s = (rv2 := h100; 1) in if s <> 1 then s else (rv1 := t101; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = !rv2 in let v1 = !rv1 in let v3 = !rv3 in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r99 [| v0; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r7 [| v5; ((pl_callable "mod" [| ((pl_callable "*" [| v3; k97 |]) :> plTerm); k98 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r7 [| v6; ((pl_callable "mod" [| v5; v7 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v4) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 (Jit.cons v2 v1) (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r99 [| v0; v7 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r7 [| v5; ((pl_callable "mod" [| ((pl_callable "*" [| v3; k97 |]) :> plTerm); k98 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r7 [| v6; ((pl_callable "mod" [| v5; v7 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v6) (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v4) (v1) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:get_pats/3

   %% clause 0:  get_pats(V0,V1,V2):-get_pats(V0,V1,V2,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p11_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p11_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p11_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p11_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p11_c0 a0 a1 a2 ctx cc alt
  | _ -> p11_c0 a0 a1 a2 ctx cc alt

(* clause 0:  get_pats(V0,V1,V2):-get_pats(V0,V1,V2,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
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

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:investigate/2

   %% clause 0:  investigate([],V0):-!.
   %% clause 1:  investigate([V2|V1],V0):-property(V2,pattern,V3),p_investigate(V3,V0),investigate(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p13_c0 a0 a1 ctx cc alt
  | #is_CONS -> p13_c1 a0 a1 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  investigate([],V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt

(* clause 1:  investigate([V2|V1],V0):-property(V2,pattern,V3),p_investigate(V3,V0),investigate(V1,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h104 = head_of_CONS c and t105 = tail_of_CONS c in
                     let s = (rv2 := h104; 1) in if s <> 1 then s else (rv1 := t105; 1)
  | `V _ as v -> (rv1 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (k103) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p13_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 (Jit.cons v2 v1) (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v2) (k103) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

let () = Jit.register "d02c5f482d0bac38a261515d7bd8da3a" (fun () ->
  Jit.install "user" "init" 5 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "get_pats" 4 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "fill" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "split" 4 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "p_investigate" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p5 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "p_match" 2 (fun args ctx cc alt -> p6 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "property" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "match" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "init" 6 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "randomize" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "get_pats" 3 (fun args ctx cc alt -> p11 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p12 args.(0) ctx cc alt);
  Jit.install "user" "investigate" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  ())
