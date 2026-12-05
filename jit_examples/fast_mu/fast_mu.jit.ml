[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "<" 2
(* 1 *)
let k3 : plTerm = (plIntTerm 1)
(* 1 *)
let k4 : plTerm = (plIntTerm 1)
(* 2 *)
let k5 : plTerm = (plIntTerm 2)
(* 2 *)
let k6 : plTerm = (plIntTerm 2)
(* 1 *)
let k8 : plTerm = (plIntTerm 1)
let r9 = Jit.find_ref "user" "is" 2
let k10 : Z.t = (Z.of_string "0")
(* 0 *)
let k12 : plTerm = (plIntTerm 0)
let s13 = Jit.find_semidet "user" "=:=" 2
let k14 : Z.t = (Z.of_string "1")
(* 1 *)
let k15 : plTerm = (plIntTerm 1)
(* 1 *)
let k16 : plTerm = (plIntTerm 1)
(* 1 *)
let k17 : plTerm = (plIntTerm 1)
(* 1 *)
let k18 : plTerm = (plIntTerm 1)
let s21 = Jit.find_semidet "user" ">" 2
(* 1 *)
let k22 : plTerm = (plIntTerm 1)
(* 2 *)
let k23 : plTerm = (plIntTerm 2)
(* 1 *)
let k24 : plTerm = (plIntTerm 1)
(* 2 *)
let k25 : plTerm = (plIntTerm 2)
let k26 : Z.t = (Z.of_string "1")
(* 1 *)
let k27 : plTerm = (plIntTerm 1)
let k28 : Z.t = (Z.of_string "2")
(* 2 *)
let k30 : plTerm = (plIntTerm 2)
let s32 = Jit.find_semidet "user" ">=" 2
(* [i] *)
let k33 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [i,u] *)
let k34 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k35 : plTerm = (plIntTerm 1)
(* [i] *)
let k36 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [i,u] *)
let k37 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k38 : plTerm = (plIntTerm 1)
let k39 : Z.t = (Z.of_string "2")
(* 2 *)
let k40 : plTerm = (plIntTerm 2)
let k41 : Z.t = (Z.of_string "1")
(* 1 *)
let k43 : plTerm = (plIntTerm 1)
(* i *)
let k46 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k49 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k52 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k53 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k54 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k55 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k56 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k57 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k58 : plTerm = (`Atom "i" : plTerm)
(* u *)
let k60 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k62 : plTerm = (`Atom "u" : plTerm)
(* 3 *)
let k63 : plTerm = (plIntTerm 3)
(* i *)
let k64 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k65 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k66 : plTerm = (`Atom "i" : plTerm)
(* u *)
let k67 : plTerm = (`Atom "u" : plTerm)
(* 3 *)
let k68 : plTerm = (plIntTerm 3)
let k69 : Z.t = (Z.of_string "2")
(* 2 *)
let k70 : plTerm = (plIntTerm 2)
let k71 : Z.t = (Z.of_string "2")
(* 2 *)
let k73 : plTerm = (plIntTerm 2)
(* u *)
let k76 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k79 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k80 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k81 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k82 : plTerm = (`Atom "u" : plTerm)
(* i *)
let k83 : plTerm = (`Atom "i" : plTerm)
(* 4 *)
let k84 : plTerm = (plIntTerm 4)
(* u *)
let k85 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k86 : plTerm = (`Atom "u" : plTerm)
(* i *)
let k87 : plTerm = (`Atom "i" : plTerm)
(* 4 *)
let k88 : plTerm = (plIntTerm 4)
let k89 : Z.t = (Z.of_string "1")
(* 1 *)
let k91 : plTerm = (plIntTerm 1)
(* 1 *)
let k94 : plTerm = (plIntTerm 1)
(* 1 *)
let k95 : plTerm = (plIntTerm 1)
let k96 : Z.t = (Z.of_string "1")
(* 1 *)
let k98 : plTerm = (plIntTerm 1)
(* 1 *)
let k99 : plTerm = (plIntTerm 1)
(* i *)
let k100 : plTerm = (`Atom "i" : plTerm)
(* 1 *)
let k101 : plTerm = (plIntTerm 1)
(* i *)
let k102 : plTerm = (`Atom "i" : plTerm)
(* m *)
let k104 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k105 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k107 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k108 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k109 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k110 : plTerm = (`Atom "m" : plTerm)
let k111 : Z.t = (Z.of_string "1")
(* 1 *)
let k113 : plTerm = (plIntTerm 1)
(* [m,i] *)
let k116 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k117 : plTerm = (plIntTerm 1)
(* 0 *)
let k118 : plTerm = (plIntTerm 0)
(* [m,i] *)
let k119 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k120 : plTerm = (plIntTerm 1)
(* 0 *)
let k121 : plTerm = (plIntTerm 0)
let k122 : Z.t = (Z.of_string "1")
(* 1 *)
let k124 : plTerm = (plIntTerm 1)
let r125 = Jit.find_ref "user" "length" 2
(* [m,u,i,i,u] *)
let k126 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* [m,u,i,i,u] *)
let k127 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))



(* ==========================================================================
   user:lower_bound/3

   %% clause 0:  lower_bound(V0,V1,1):-V0<V1.
   %% clause 1:  lower_bound(V0,V0,2).
   %% clause 2:  lower_bound(V0,V1,V2):-V0>V1,V3isV0-V1,V4isV3/\1,(V4=:=0->V2isV3>>1;V2is(V3+1)>>1+1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  lower_bound(V0,V1,1):-V0<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: 1 *)
  match Jit.match_atomic a2 k3 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k4 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r2 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 1:  lower_bound(V0,V0,2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: 2 *)
  match Jit.match_atomic a2 k5 with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k6 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  lower_bound(V0,V1,V2):-V0>V1,V3isV0-V1,V4isV3/\1,(V4=:=0->V2isV3>>1;V2is(V3+1)>>1+1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      !r9 [| v4; ((pl_callable "/\\" [| v3; k18 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt7 = alt in let alt = plPushAlt (fun alt -> !r9 [| v2; ((pl_callable "+" [| ((pl_callable ">>" [| ((pl_callable "+" [| v3; k15 |]) :> plTerm); k16 |]) :> plTerm); k17 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt7 in (let kk11 = (fun _ -> scc_prune alt7; let alt = alt7 in !r9 [| v2; ((pl_callable ">>" [| v3; k8 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) in (match (try Some (Z.compare (Jit.int_of v4) k10) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk11 alt else plFail alt
 | None -> (if s13 [| v4; k12 |] ctx alt then (match !pending_wakeups with [] -> kk11 alt | _ -> flush_wakeups kk11 alt) else plFail alt))))) alt) alt) in (match (try Some (Z.sub (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk19 alt | _ -> flush_wakeups kk19 alt) else plFail alt
 | None -> !r9 [| v3; ((pl_callable "-" [| v0; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk20 alt else plFail alt
 | None -> (if s21 [| v0; v1 |] ctx alt then (match !pending_wakeups with [] -> kk20 alt | _ -> flush_wakeups kk20 alt) else plFail alt)))


(* ==========================================================================
   user:rule/11

   %% clause 0:  rule([],V0,V1,V2,V3,1,V4,V5,2,V0,[]):-V2isV1+V1.
   %% clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3isV4-2,V1isV0+1.
   %% clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4isV5-1,V2isV1-2.
   %% clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4isV5-2,V2isV1-2.
   %% clause 4:  rule([V1|V0],[V1|V2],V3,V4,V5,V6,V7,V8,V9,V10,[V1|V11]):-V12isV7+1,rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
  | #is_CONS -> p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)) alt)
  | _ -> plFail alt

(* clause 0:  rule([],V0,V1,V2,V3,1,V4,V5,2,V0,[]):-V2isV1+V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: 1 *)
  match Jit.match_atomic a5 k22 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 2 *)
  match Jit.match_atomic a8 k23 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V0 *)
  match Jit.unify_sync v0 a9 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 11: [] *)
  match Jit.match_atomic a10 Jit.nil with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 k24 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 k25 (fun alt -> Jit.unify a9 v0 (fun alt -> Jit.unify a10 Jit.nil (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> !r9 [| v2; ((pl_callable "+" [| v1; v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3isV4-2,V1isV0+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [i] *)
  match Jit.match_ground a0 k33 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k34 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V0 *)
  let v0 = a2 in
  (* arg 4: V1 *)
  let v1 = a3 in
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: V3 *)
  let v3 = a5 in
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 1 *)
  match Jit.match_atomic a8 k35 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 k36 (fun alt -> Jit.unify a1 k37 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 k38 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk31 = (fun alt ->
      (let kk29 = (fun alt ->
      (match (try Some (Z.add (Jit.int_of v0) k26) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v1 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> !r9 [| v1; ((pl_callable "+" [| v0; k27 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v4) k28) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk29 alt | _ -> flush_wakeups kk29 alt) else plFail alt
 | None -> !r9 [| v3; ((pl_callable "-" [| v4; k30 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk31 alt else plFail alt
 | None -> (if s32 [| v4; v2 |] ctx alt then (match !pending_wakeups with [] -> kk31 alt | _ -> flush_wakeups kk31 alt) else plFail alt)))

(* clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4isV5-1,V2isV1-2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [i,i,i|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h45 = head_of_CONS c and t47 = tail_of_CONS c in
        match Jit.match_atomic h45 k46 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v0 = match pl_deref t47 with
          | #is_CONS as c ->
              (let h48 = head_of_CONS c and t50 = tail_of_CONS c in
              match Jit.match_atomic h48 k49 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              let st, v0 = match pl_deref t50 with
                | #is_CONS as c ->
                    (let h51 = head_of_CONS c and v0 = tail_of_CONS c in
                    match Jit.match_atomic h51 k52 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k53 v0); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k55 (Jit.cons k54 v0)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k58 (Jit.cons k57 (Jit.cons k56 v0))); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h59 = head_of_CONS c and t61 = tail_of_CONS c in
        match Jit.match_atomic h59 k60 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 t61 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons k62 v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: 3 *)
  match Jit.match_atomic a8 k63 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k66 (Jit.cons k65 (Jit.cons k64 v0))) (fun alt -> Jit.unify a1 (Jit.cons k67 v0) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 k68 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk44 = (fun alt ->
      (let kk42 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k39) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> !r9 [| v2; ((pl_callable "-" [| v1; k40 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v5) k41) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk42 alt | _ -> flush_wakeups kk42 alt) else plFail alt
 | None -> !r9 [| v4; ((pl_callable "-" [| v5; k43 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk42 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk44 alt else plFail alt
 | None -> (if s32 [| v5; v3 |] ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt)))

(* clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4isV5-2,V2isV1-2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [u,u|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h75 = head_of_CONS c and t77 = tail_of_CONS c in
        match Jit.match_atomic h75 k76 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v0 = match pl_deref t77 with
          | #is_CONS as c ->
              (let h78 = head_of_CONS c and v0 = tail_of_CONS c in
              match Jit.match_atomic h78 k79 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k80 v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k82 (Jit.cons k81 v0)); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: i *)
  match Jit.match_atomic a7 k83 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 9: 4 *)
  match Jit.match_atomic a8 k84 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k86 (Jit.cons k85 v0)) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 k87 (fun alt -> Jit.unify a8 k88 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> flush_wakeups (fun alt -> p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk74 = (fun alt ->
      (let kk72 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k69) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> !r9 [| v2; ((pl_callable "-" [| v1; k70 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) in (match (try Some (Z.sub (Jit.int_of v5) k71) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk72 alt | _ -> flush_wakeups kk72 alt) else plFail alt
 | None -> !r9 [| v4; ((pl_callable "-" [| v5; k73 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk72 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk74 alt else plFail alt
 | None -> (if s32 [| v5; v3 |] ctx alt then (match !pending_wakeups with [] -> kk74 alt | _ -> flush_wakeups kk74 alt) else plFail alt)))

(* clause 4:  rule([V1|V0],[V1|V2],V3,V4,V5,V6,V7,V8,V9,V10,[V1|V11]):-V12isV7+1,rule(V0,V2,V3,V4,V5,V6,V12,V1,V9,V10,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [V1|V0] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: [V1|V2] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h92 = head_of_CONS c and v2 = tail_of_CONS c in
        match Jit.unify_sync v1 h92 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  (* arg 5: V5 *)
  let v5 = a4 in
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  (* arg 11: [V1|V11] *)
  let st, v11 = match pl_deref a10 with
    | #is_CONS as c ->
        (let h93 = head_of_CONS c and v11 = tail_of_CONS c in
        match Jit.unify_sync v1 h93 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v11))
    | `V _ as v ->
        let v11 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v11), v11)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 (Jit.cons v1 v2) (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> Jit.unify a4 v5 (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> Jit.unify a10 (Jit.cons v1 v11) (fun alt -> flush_wakeups (fun alt -> p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c4_body v1 v0 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in 
  (let kk90 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) (v4) (v5) (v6) (v12) (v1) (v9) (v10) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v7) k89) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v12 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk90 alt | _ -> flush_wakeups kk90 alt) else plFail alt
 | None -> !r9 [| v12; ((pl_callable "+" [| v7; k91 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk90 alt) alt))


(* ==========================================================================
   user:rule/7

   %% clause 0:  rule([m|V0],[m|V1],V2,V3,V4,V5,V6):-rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | #is_CONS -> p4_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc alt
  | _ -> plFail alt

(* clause 0:  rule([m|V0],[m|V1],V2,V3,V4,V5,V6):-rule(V0,V1,V2,V3,V4,V5,1,i,V6,V7,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: [m|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h103 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.match_atomic h103 k104 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k105 v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: [m|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h106 = head_of_CONS c and v1 = tail_of_CONS c in
        match Jit.match_atomic h106 k107 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k108 v1); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  p4_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k109 v0) (fun alt -> Jit.unify a1 (Jit.cons k110 v1) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (v3) (v4) (v5) (k101) (k102) (v6) (v7) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:derive2/7

   %% clause 0:  derive2(V0,V0,V1,V1,V2,[],V3).
   %% clause 1:  derive2(V0,V1,V2,V3,V4,[rule(V7,V6)|V5],V8):-lower_bound(V2,V3,V12),V8>=V12,V11isV8-1,rule(V0,V6,V2,V9,V4,V10,V7),derive2(V6,V1,V9,V3,V10,V5,V11).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  derive2(V0,V0,V1,V1,V2,[],V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 5: V2 *)
  let v2 = a4 in
  (* arg 6: [] *)
  match Jit.match_atomic a5 Jit.nil with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 7: V3 *)
  let v3 = a6 in
  p5_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 Jit.nil (fun alt -> Jit.unify a6 v3 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  derive2(V0,V1,V2,V3,V4,[rule(V7,V6)|V5],V8):-lower_bound(V2,V3,V12),V8>=V12,V11isV8-1,rule(V0,V6,V2,V9,V4,V10,V7),derive2(V6,V1,V9,V3,V10,V5,V11). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: [rule(V7,V6)|V5] *)
  let st, v7, v6, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h115 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v7, v6 = match pl_deref h115 with
          | `Compound2 ("rule", v7, v6) ->
              (Ok, v7, v6)
          | `V _ as v ->
              let v7 = plFreshVar () and v6 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "rule" [| v7; v6 |]) :> plTerm); (Ok, v7, v6)
          | t -> (Jit.compound_mismatch t "rule" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v7, v6, v5))
    | `V _ as v ->
        let v7 = plFreshVar () and v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons ((pl_callable "rule" [| v7; v6 |]) :> plTerm) v5); (Ok, v7, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 7: V8 *)
  let v8 = a6 in
  p5_c1_body v0 v1 v2 v3 v4 v7 v6 v5 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons ((pl_callable "rule" [| v7; v6 |]) :> plTerm) v5) (fun alt -> Jit.unify a6 v8 (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 v3 v4 v7 v6 v5 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 v3 v4 v7 v6 v5 v8 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk114 = (fun alt ->
      (let kk112 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v6) (v2) (v9) (v4) (v10) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) (v1) (v9) (v3) (v10) (v5) (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v8) k111) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v11 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk112 alt | _ -> flush_wakeups kk112 alt) else plFail alt
 | None -> !r9 [| v11; ((pl_callable "-" [| v8; k113 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk112 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v12)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk114 alt else plFail alt
 | None -> (if s32 [| v8; v12 |] ctx alt then (match !pending_wakeups with [] -> kk114 alt | _ -> flush_wakeups kk114 alt) else plFail alt)))) alt) alt else plFail alt)


(* ==========================================================================
   user:derive/6

   %% clause 0:  derive(V0,V1,V2,V3,V4,V5):-derive2(V0,V1,V2,V3,1,V4,V5).
   %% clause 1:  derive(V0,V1,V2,V3,V4,V5):-V6isV5+1,derive(V0,V1,V2,V3,V4,V6).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  derive(V0,V1,V2,V3,V4,V5):-derive2(V0,V1,V2,V3,1,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p3_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) (v3) (k95) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  derive(V0,V1,V2,V3,V4,V5):-V6isV5+1,derive(V0,V1,V2,V3,V4,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  p3_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in 
  (let kk97 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) (v3) (v4) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v5) k96) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt
 | None -> !r9 [| v6; ((pl_callable "+" [| v5; k98 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk97 alt) alt))


(* ==========================================================================
   user:theorem/1

   %% clause 0:  theorem(V0):-length(V0,V3),V1isV3-1,derive([m,i],V0,1,V1,V2,0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p6_c0 a0 ctx cc alt

(* clause 0:  theorem(V0):-length(V0,V3),V1isV3-1,derive([m,i],V0,1,V1,V2,0). *)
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
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r125 [| v0; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk123 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (k119) (v0) (k120) (v1) (v2) (k121) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v3) k122) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v1 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk123 alt | _ -> flush_wakeups kk123 alt) else plFail alt
 | None -> !r9 [| v1; ((pl_callable "-" [| v3; k124 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-theorem(V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-theorem(V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([m,u,i,i,u]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 ctx cc alt
  | #is_CONS -> p7_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  data([m,u,i,i,u]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [m,u,i,i,u] *)
  match Jit.match_ground a0 k126 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 ctx cc alt | Ok ->
  p7_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k127 (fun alt -> flush_wakeups (fun alt -> p7_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "fb7d357963c43aa4f10fe9f12742610e" (fun () ->
  let batch = "fb7d357963c43aa4f10fe9f12742610e" in
  Jit.install batch "user" "lower_bound" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule" 11 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "derive" 6 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "rule" 7 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "derive2" 7 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "theorem" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  ())
