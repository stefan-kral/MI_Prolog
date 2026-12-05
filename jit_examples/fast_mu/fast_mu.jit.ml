[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "<" 2
let k3 : plTerm = (plIntTerm (1))
let k4 : plTerm = (plIntTerm (1))
let k5 : plTerm = (plIntTerm (2))
let k6 : plTerm = (plIntTerm (2))
let k8 : plTerm = (plIntTerm (1))
let r9 = Jit.find_ref "user" "is" 2
let k10 : Z.t = (Z.of_string "0")
let k12 : plTerm = (plIntTerm (0))
let r13 = Jit.find_ref "user" "=:=" 2
let k14 : Z.t = (Z.of_string "1")
let k15 : plTerm = (plIntTerm (1))
let k16 : plTerm = (plIntTerm (1))
let k17 : plTerm = (plIntTerm (1))
let k18 : plTerm = (plIntTerm (1))
let r21 = Jit.find_ref "user" ">" 2
let k22 : plTerm = (plIntTerm (1))
let k23 : plTerm = (plIntTerm (2))
let k24 : plTerm = (plIntTerm (1))
let k25 : plTerm = (plIntTerm (2))
let k26 : Z.t = (Z.of_string "1")
let k27 : plTerm = (plIntTerm (1))
let k28 : Z.t = (Z.of_string "2")
let k30 : plTerm = (plIntTerm (2))
let r32 = Jit.find_ref "user" ">=" 2
let k33 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)
let k34 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k35 : plTerm = (plIntTerm (1))
let k36 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)
let k37 : plTerm = (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k38 : plTerm = (plIntTerm (1))
let k39 : Z.t = (Z.of_string "2")
let k40 : plTerm = (plIntTerm (2))
let k41 : Z.t = (Z.of_string "1")
let k43 : plTerm = (plIntTerm (1))
let k47 : plTerm = (`Atom "i" : plTerm)
let k50 : plTerm = (`Atom "i" : plTerm)
let k53 : plTerm = (`Atom "i" : plTerm)
let k54 : plTerm = (`Atom "i" : plTerm)
let k55 : plTerm = (`Atom "i" : plTerm)
let k56 : plTerm = (`Atom "i" : plTerm)
let k57 : plTerm = (`Atom "i" : plTerm)
let k58 : plTerm = (`Atom "i" : plTerm)
let k59 : plTerm = (`Atom "i" : plTerm)
let k62 : plTerm = (`Atom "u" : plTerm)
let k63 : plTerm = (`Atom "u" : plTerm)
let k64 : plTerm = (plIntTerm (3))
let k65 : plTerm = (`Atom "i" : plTerm)
let k66 : plTerm = (`Atom "i" : plTerm)
let k67 : plTerm = (`Atom "i" : plTerm)
let k68 : plTerm = (`Atom "u" : plTerm)
let k69 : plTerm = (plIntTerm (3))
let k70 : Z.t = (Z.of_string "2")
let k71 : plTerm = (plIntTerm (2))
let k72 : Z.t = (Z.of_string "2")
let k74 : plTerm = (plIntTerm (2))
let k78 : plTerm = (`Atom "u" : plTerm)
let k81 : plTerm = (`Atom "u" : plTerm)
let k82 : plTerm = (`Atom "u" : plTerm)
let k83 : plTerm = (`Atom "u" : plTerm)
let k84 : plTerm = (`Atom "u" : plTerm)
let k85 : plTerm = (`Atom "i" : plTerm)
let k86 : plTerm = (plIntTerm (4))
let k87 : plTerm = (`Atom "u" : plTerm)
let k88 : plTerm = (`Atom "u" : plTerm)
let k89 : plTerm = (`Atom "i" : plTerm)
let k90 : plTerm = (plIntTerm (4))
let k91 : Z.t = (Z.of_string "1")
let k93 : plTerm = (plIntTerm (1))
let k100 : plTerm = (plIntTerm (1))
let k101 : plTerm = (plIntTerm (1))
let k102 : Z.t = (Z.of_string "1")
let k104 : plTerm = (plIntTerm (1))
let k105 : plTerm = (plIntTerm (1))
let k106 : plTerm = (`Atom "i" : plTerm)
let k107 : plTerm = (plIntTerm (1))
let k108 : plTerm = (`Atom "i" : plTerm)
let k111 : plTerm = (`Atom "m" : plTerm)
let k112 : plTerm = (`Atom "m" : plTerm)
let k115 : plTerm = (`Atom "m" : plTerm)
let k116 : plTerm = (`Atom "m" : plTerm)
let k117 : plTerm = (`Atom "m" : plTerm)
let k118 : plTerm = (`Atom "m" : plTerm)
let k119 : Z.t = (Z.of_string "1")
let k121 : plTerm = (plIntTerm (1))
let k127 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k128 : plTerm = (plIntTerm (1))
let k129 : plTerm = (plIntTerm (0))
let k130 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)
let k131 : plTerm = (plIntTerm (1))
let k132 : plTerm = (plIntTerm (0))
let k133 : Z.t = (Z.of_string "1")
let k135 : plTerm = (plIntTerm (1))
let r136 = Jit.find_ref "user" "length" 2
let k137 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)
let k138 : plTerm = (`Cons ((`Atom "m" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "i" : plTerm), (`Cons ((`Atom "u" : plTerm), (`Nil () : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)) : plTerm)

let rec jit_dummy () = ()

(* ==========================================================================
   user:lower_bound/3

   %% clause 0:  lower_bound(V0,V1,1):-V0<V1.
   %% clause 1:  lower_bound(V0,V0,2).
   %% clause 2:  lower_bound(V0,V1,V2):-V0>V1,V3isV0-V1,V4isV3/\1,(V4=:=0->V2isV3>>1;V2is(V3+1)>>1+1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  lower_bound(V0,V1,1):-V0<V1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k3; 1 | t -> Jit.atomic_status t k3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r2 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 k4 (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r2 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt) alt

(* clause 1:  lower_bound(V0,V0,2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k5; 1 | t -> Jit.atomic_status t k5) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 k6 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 2:  lower_bound(V0,V1,V2):-V0>V1,V3isV0-V1,V4isV3/\1,(V4=:=0->V2isV3>>1;V2is(V3+1)>>1+1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = plFreshVar () in let v3 = plFreshVar () in 
    (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      !r9 [| v4; ((pl_callable "/\\" [| v3; k18 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt7 = alt in let alt = plPushAlt (fun alt -> !r9 [| v2; ((pl_callable "+" [| ((pl_callable ">>" [| ((pl_callable "+" [| v3; k15 |]) :> plTerm); k16 |]) :> plTerm); k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt7 in (let kk11 = (fun _ -> scc_prune alt7; let alt = alt7 in !r9 [| v2; ((pl_callable ">>" [| v3; k8 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) in (match (try Some (Z.compare (Jit.int_of v4) k10) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk11 alt else plFail alt
 | None -> !r13 [| v4; k12 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk11 alt) alt)))) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk19 alt) alt
 | None -> !r9 [| v3; ((pl_callable "-" [| v0; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk20 alt else plFail alt
 | None -> !r21 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk20 alt) alt)) end
  else if st = 0 then plFail alt
  else p0_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      !r9 [| v4; ((pl_callable "/\\" [| v3; k18 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt7 = alt in let alt = plPushAlt (fun alt -> !r9 [| v2; ((pl_callable "+" [| ((pl_callable ">>" [| ((pl_callable "+" [| v3; k15 |]) :> plTerm); k16 |]) :> plTerm); k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt7 in (let kk11 = (fun _ -> scc_prune alt7; let alt = alt7 in !r9 [| v2; ((pl_callable ">>" [| v3; k8 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) in (match (try Some (Z.compare (Jit.int_of v4) k10) with Jit.Slow -> None) with
 | Some c -> if c = 0 then kk11 alt else plFail alt
 | None -> !r13 [| v4; k12 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk11 alt) alt)))) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk19 alt) alt
 | None -> !r9 [| v3; ((pl_callable "-" [| v0; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk20 alt else plFail alt
 | None -> !r21 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk20 alt) alt))) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-theorem(V1).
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

(* clause 0:  benchmark(V1,V0):-theorem(V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:rule/11

   %% clause 0:  rule([],V0,V1,V2,V3,1,V4,V5,2,V0,[]):-V2isV1+V1.
   %% clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3isV4-2,V1isV0+1.
   %% clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4isV5-1,V2isV1-2.
   %% clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4isV5-2,V2isV1-2.
   %% clause 4:  rule([V1|V0],[V1|V2],V3,V4,V5,V6,V7,V8,V9,V10,[V1|V11]):-V12isV7+1,rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
  | #is_CONS -> p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule([],V0,V1,V2,V3,1,V4,V5,2,V0,[]):-V2isV1+V1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) k22; 1 | t -> Jit.atomic_status t k22) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (rv5 := a7; 1) in if s <> 1 then s else
    let s = (match pl_deref a8 with `V _ as v -> Jit.bind_plain (v :> plTerm) k23; 1 | t -> Jit.atomic_status t k23) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a9) in if s <> 1 then s else
    let s = (match pl_deref a10 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v2; ((pl_callable "+" [| v1; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 k24 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v5 (fun alt -> plUnify a8 k25 (fun alt -> plUnify a9 v0 (fun alt -> plUnify a10 Jit.dummy (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v2; ((pl_callable "+" [| v1; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3isV4-2,V1isV0+1. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k33; 1 | t -> Jit.unify_sync t k33) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k34; 1 | t -> Jit.unify_sync t k34) in if s <> 1 then s else
    let s = (rv0 := a2; 1) in if s <> 1 then s else
    let s = (rv1 := a3; 1) in if s <> 1 then s else
    let s = (rv2 := a4; 1) in if s <> 1 then s else
    let s = (rv3 := a5; 1) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (rv5 := a7; 1) in if s <> 1 then s else
    let s = (match pl_deref a8 with `V _ as v -> Jit.bind_plain (v :> plTerm) k35; 1 | t -> Jit.atomic_status t k35) in if s <> 1 then s else
    let s = (rv6 := a9; 1) in if s <> 1 then s else
    let s = (rv7 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in 
    (let kk31 = (fun alt ->
      (let kk29 = (fun alt ->
      (match (try Some (Z.add (Jit.int_of v0) k26) with Jit.Slow -> None) with
 | Some z -> plUnify v1 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v1; ((pl_callable "+" [| v0; k27 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v4) k28) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk29 alt) alt
 | None -> !r9 [| v3; ((pl_callable "-" [| v4; k30 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk31 alt else plFail alt
 | None -> !r32 [| v4; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk31 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 k36 (fun alt -> plUnify a1 k37 (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 v3 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v5 (fun alt -> plUnify a8 k38 (fun alt -> plUnify a9 v6 (fun alt -> plUnify a10 v7 (fun alt -> flush_wakeups (fun alt -> (let kk31 = (fun alt ->
      (let kk29 = (fun alt ->
      (match (try Some (Z.add (Jit.int_of v0) k26) with Jit.Slow -> None) with
 | Some z -> plUnify v1 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v1; ((pl_callable "+" [| v0; k27 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v4) k28) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk29 alt) alt
 | None -> !r9 [| v3; ((pl_callable "-" [| v4; k30 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk31 alt else plFail alt
 | None -> !r32 [| v4; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk31 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4isV5-1,V2isV1-2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h45 = head_of_CONS c and t46 = tail_of_CONS c in
                     let s = (match pl_deref h45 with `V _ as v -> Jit.bind_plain (v :> plTerm) k47; 1 | t -> Jit.atomic_status t k47) in if s <> 1 then s else (match pl_deref t46 with
  | #is_CONS as c -> let h48 = head_of_CONS c and t49 = tail_of_CONS c in
                     let s = (match pl_deref h48 with `V _ as v -> Jit.bind_plain (v :> plTerm) k50; 1 | t -> Jit.atomic_status t k50) in if s <> 1 then s else (match pl_deref t49 with
  | #is_CONS as c -> let h51 = head_of_CONS c and t52 = tail_of_CONS c in
                     let s = (match pl_deref h51 with `V _ as v -> Jit.bind_plain (v :> plTerm) k53; 1 | t -> Jit.atomic_status t k53) in if s <> 1 then s else (rv0 := t52; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k54 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k56 (Jit.cons k55 !rv0)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k59 (Jit.cons k58 (Jit.cons k57 !rv0))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h60 = head_of_CONS c and t61 = tail_of_CONS c in
                     let s = (match pl_deref h60 with `V _ as v -> Jit.bind_plain (v :> plTerm) k62; 1 | t -> Jit.atomic_status t k62) in if s <> 1 then s else (Jit.unify_sync !rv0 t61)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons k63 !rv0))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (rv5 := a6; 1) in if s <> 1 then s else
    let s = (rv6 := a7; 1) in if s <> 1 then s else
    let s = (match pl_deref a8 with `V _ as v -> Jit.bind_plain (v :> plTerm) k64; 1 | t -> Jit.atomic_status t k64) in if s <> 1 then s else
    let s = (rv7 := a9; 1) in if s <> 1 then s else
    let s = (rv8 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in 
    (let kk44 = (fun alt ->
      (let kk42 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k39) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v2; ((pl_callable "-" [| v1; k40 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v5) k41) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk42 alt) alt
 | None -> !r9 [| v4; ((pl_callable "-" [| v5; k43 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk42 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk44 alt else plFail alt
 | None -> !r32 [| v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk44 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 (Jit.cons k67 (Jit.cons k66 (Jit.cons k65 v0))) (fun alt -> plUnify a1 (Jit.cons k68 v0) (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v5 (fun alt -> plUnify a7 v6 (fun alt -> plUnify a8 k69 (fun alt -> plUnify a9 v7 (fun alt -> plUnify a10 v8 (fun alt -> flush_wakeups (fun alt -> (let kk44 = (fun alt ->
      (let kk42 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k39) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v2; ((pl_callable "-" [| v1; k40 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v5) k41) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk42 alt) alt
 | None -> !r9 [| v4; ((pl_callable "-" [| v5; k43 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk42 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk44 alt else plFail alt
 | None -> !r32 [| v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk44 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4isV5-2,V2isV1-2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h76 = head_of_CONS c and t77 = tail_of_CONS c in
                     let s = (match pl_deref h76 with `V _ as v -> Jit.bind_plain (v :> plTerm) k78; 1 | t -> Jit.atomic_status t k78) in if s <> 1 then s else (match pl_deref t77 with
  | #is_CONS as c -> let h79 = head_of_CONS c and t80 = tail_of_CONS c in
                     let s = (match pl_deref h79 with `V _ as v -> Jit.bind_plain (v :> plTerm) k81; 1 | t -> Jit.atomic_status t k81) in if s <> 1 then s else (rv0 := t80; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k82 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k84 (Jit.cons k83 !rv0)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (rv5 := a6; 1) in if s <> 1 then s else
    let s = (match pl_deref a7 with `V _ as v -> Jit.bind_plain (v :> plTerm) k85; 1 | t -> Jit.atomic_status t k85) in if s <> 1 then s else
    let s = (match pl_deref a8 with `V _ as v -> Jit.bind_plain (v :> plTerm) k86; 1 | t -> Jit.atomic_status t k86) in if s <> 1 then s else
    let s = (rv6 := a9; 1) in if s <> 1 then s else
    let s = (rv7 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in 
    (let kk75 = (fun alt ->
      (let kk73 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k70) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v2; ((pl_callable "-" [| v1; k71 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v5) k72) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk73 alt) alt
 | None -> !r9 [| v4; ((pl_callable "-" [| v5; k74 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk73 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk75 alt else plFail alt
 | None -> !r32 [| v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk75 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 (Jit.cons k88 (Jit.cons k87 v0)) (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v5 (fun alt -> plUnify a7 k89 (fun alt -> plUnify a8 k90 (fun alt -> plUnify a9 v6 (fun alt -> plUnify a10 v7 (fun alt -> flush_wakeups (fun alt -> (let kk75 = (fun alt ->
      (let kk73 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k70) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r9 [| v2; ((pl_callable "-" [| v1; k71 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v5) k72) with Jit.Slow -> None) with
 | Some z -> plUnify v4 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk73 alt) alt
 | None -> !r9 [| v4; ((pl_callable "-" [| v5; k74 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk73 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk75 alt else plFail alt
 | None -> !r32 [| v5; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk75 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 4:  rule([V1|V0],[V1|V2],V3,V4,V5,V6,V7,V8,V9,V10,[V1|V11]):-V12isV7+1,rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in let rv11 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h94 = head_of_CONS c and t95 = tail_of_CONS c in
                     let s = (rv1 := h94; 1) in if s <> 1 then s else (rv0 := t95; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h96 = head_of_CONS c and t97 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h96) in if s <> 1 then s else (rv2 := t97; 1)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (rv4 := a3; 1) in if s <> 1 then s else
    let s = (rv5 := a4; 1) in if s <> 1 then s else
    let s = (rv6 := a5; 1) in if s <> 1 then s else
    let s = (rv7 := a6; 1) in if s <> 1 then s else
    let s = (rv8 := a7; 1) in if s <> 1 then s else
    let s = (rv9 := a8; 1) in if s <> 1 then s else
    let s = (rv10 := a9; 1) in if s <> 1 then s else
    let s = (match pl_deref a10 with
  | #is_CONS as c -> let h98 = head_of_CONS c and t99 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h98) in if s <> 1 then s else (rv11 := t99; 1)
  | `V _ as v -> (rv11 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv11))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v10 = !rv10 in let v11 = !rv11 in let v12 = plFreshVar () in 
    (let kk92 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) (v4) (v5) (v6) (v12) (v1) (v9) (v10) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v7) k91) with Jit.Slow -> None) with
 | Some z -> plUnify v12 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk92 alt) alt
 | None -> !r9 [| v12; ((pl_callable "+" [| v7; k93 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk92 alt) alt)) end
  else if st = 0 then plFail alt
  else p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 (Jit.cons v1 v2) (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 v4 (fun alt -> plUnify a4 v5 (fun alt -> plUnify a5 v6 (fun alt -> plUnify a6 v7 (fun alt -> plUnify a7 v8 (fun alt -> plUnify a8 v9 (fun alt -> plUnify a9 v10 (fun alt -> plUnify a10 (Jit.cons v1 v11) (fun alt -> flush_wakeups (fun alt -> (let kk92 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) (v4) (v5) (v6) (v12) (v1) (v9) (v10) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v7) k91) with Jit.Slow -> None) with
 | Some z -> plUnify v12 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk92 alt) alt
 | None -> !r9 [| v12; ((pl_callable "+" [| v7; k93 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk92 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:derive/6

   %% clause 0:  derive(V0,V1,V2,V3,V4,V5):-derive2(V0,V1,V2,V3,1,V4,V5).
   %% clause 1:  derive(V0,V1,V2,V3,V4,V5):-V6isV5+1,derive(V0,V1,V2,V3,V4,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_CONS -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Atom s -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | _ -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  derive(V0,V1,V2,V3,V4,V5):-derive2(V0,V1,V2,V3,1,V4,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) (v3) (k101) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) (v3) (k101) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  derive(V0,V1,V2,V3,V4,V5):-V6isV5+1,derive(V0,V1,V2,V3,V4,V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in 
    (let kk103 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) (v3) (v4) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v5) k102) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk103 alt) alt
 | None -> !r9 [| v6; ((pl_callable "+" [| v5; k104 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk103 alt) alt)) end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (let kk103 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) (v3) (v4) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v5) k102) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk103 alt) alt
 | None -> !r9 [| v6; ((pl_callable "+" [| v5; k104 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk103 alt) alt))) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:rule/7

   %% clause 0:  rule([m|V0],[m|V1],V2,V3,V4,V5,V6):-rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p4_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  rule([m|V0],[m|V1],V2,V3,V4,V5,V6):-rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h109 = head_of_CONS c and t110 = tail_of_CONS c in
                     let s = (match pl_deref h109 with `V _ as v -> Jit.bind_plain (v :> plTerm) k111; 1 | t -> Jit.atomic_status t k111) in if s <> 1 then s else (rv0 := t110; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k112 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h113 = head_of_CONS c and t114 = tail_of_CONS c in
                     let s = (match pl_deref h113 with `V _ as v -> Jit.bind_plain (v :> plTerm) k115; 1 | t -> Jit.atomic_status t k115) in if s <> 1 then s else (rv1 := t114; 1)
  | `V _ as v -> (rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k116 !rv1); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (v3) (v4) (v5) (k107) (k108) (v6) (v7) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 (Jit.cons k117 v0) (fun alt -> plUnify a1 (Jit.cons k118 v1) (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (v3) (v4) (v5) (k107) (k108) (v6) (v7) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:derive2/7

   %% clause 0:  derive2(V0,V0,V1,V1,V2,[],V3).
   %% clause 1:  derive2(V0,V1,V2,V3,V4,[rule(V7,V6)|V5],V8):-lower_bound(V2,V3,V12),V8>=V12,V11isV8-1,rule(V0,V6,V2,V9,V4,V10,V7),derive2(V6,V1,V9,V3,V10,V5,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Nil _ -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_CONS -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Atom s -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Int z -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_compound as c -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | _ -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  derive2(V0,V0,V1,V1,V2,[],V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a3) in if s <> 1 then s else
    let s = (rv2 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv3 := a6; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v1 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 Jit.dummy (fun alt -> plUnify a6 v3 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  derive2(V0,V1,V2,V3,V4,[rule(V7,V6)|V5],V8):-lower_bound(V2,V3,V12),V8>=V12,V11isV8-1,rule(V0,V6,V2,V9,V4,V10,V7),derive2(V6,V1,V9,V3,V10,V5,V11). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h123 = head_of_CONS c and t124 = tail_of_CONS c in
                     let s = (match pl_deref h123 with
  | `Compound2 ("rule", x125, x126) -> let s = (rv7 := x125; 1) in if s <> 1 then s else let s = (rv6 := x126; 1) in if s <> 1 then s else 1
  | `V _ as v -> (rv6 := plFreshVar (); rv7 := plFreshVar (); Jit.bind_plain (v :> plTerm) ((pl_callable "rule" [| !rv7; !rv6 |]) :> plTerm); 1)
  | t -> Jit.compound_mismatch t "rule" 2) in if s <> 1 then s else (rv5 := t124; 1)
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); rv7 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "rule" [| !rv7; !rv6 |]) :> plTerm) !rv5); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv8 := a6; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v7 = !rv7 in let v6 = !rv6 in let v5 = !rv5 in let v8 = !rv8 in let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk122 = (fun alt ->
      (let kk120 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v6) (v2) (v9) (v4) (v10) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) (v1) (v9) (v3) (v10) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v8) k119) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk120 alt) alt
 | None -> !r9 [| v11; ((pl_callable "-" [| v8; k121 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk120 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v12)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk122 alt else plFail alt
 | None -> !r32 [| v8; v12 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk122 alt) alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 (Jit.cons ((pl_callable "rule" [| v7; v6 |]) :> plTerm) v5) (fun alt -> plUnify a6 v8 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk122 = (fun alt ->
      (let kk120 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v6) (v2) (v9) (v4) (v10) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) (v1) (v9) (v3) (v10) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v8) k119) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk120 alt) alt
 | None -> !r9 [| v11; ((pl_callable "-" [| v8; k121 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk120 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v12)) with Jit.Slow -> None) with
 | Some c -> if c >= 0 then kk122 alt else plFail alt
 | None -> !r32 [| v8; v12 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk122 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:theorem/1

   %% clause 0:  theorem(V0):-length(V0,V3),V1isV3-1,derive([m,i],V0,1,V1,V2,0).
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

(* clause 0:  theorem(V0):-length(V0,V3),V1isV3-1,derive([m,i],V0,1,V1,V2,0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r136 [| v0; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk134 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (k130) (v0) (k131) (v1) (v2) (k132) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v3) k133) with Jit.Slow -> None) with
 | Some z -> plUnify v1 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk134 alt) alt
 | None -> !r9 [| v1; ((pl_callable "-" [| v3; k135 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk134 alt) alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r136 [| v0; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk134 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (k130) (v0) (k131) (v1) (v2) (k132) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v3) k133) with Jit.Slow -> None) with
 | Some z -> plUnify v1 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk134 alt) alt
 | None -> !r9 [| v1; ((pl_callable "-" [| v3; k135 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk134 alt) alt))) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data([m,u,i,i,u]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p7_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  data([m,u,i,i,u]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k137; 1 | t -> Jit.unify_sync t k137) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k138 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

let () = Jit.register "b0987acaecce6f9341a0604d845c1a62" (fun () ->
  Jit.install "user" "lower_bound" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "rule" 11 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install "user" "derive" 6 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "rule" 7 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install "user" "derive2" 7 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install "user" "theorem" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  ())
