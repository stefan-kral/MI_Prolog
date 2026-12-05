[@@@warning "-a"]
open MI_Pl
let k2 : plTerm = (plIntTerm (0))
let k3 : Z.t = (Z.of_string "10")
let k5 : plTerm = (plIntTerm (10))
let m6 = Jit.module_ "user"
let r7 = Jit.find_ref "user" "<" 2
let k8 : plTerm = (plIntTerm (1))
let k9 : Z.t = (Z.of_string "10")
let k11 : plTerm = (plIntTerm (10))
let r12 = Jit.find_ref "user" "is" 2
let r15 = Jit.find_ref "user" "=\\=" 2
let k40 : plTerm = (plIntTerm (0))
let k41 : plTerm = (plIntTerm (0))
let k43 : plTerm = (plIntTerm (1))
let k44 : plTerm = (plIntTerm (1))
let k45 : plTerm = (plIntTerm (2))
let k46 : plTerm = (plIntTerm (2))
let k47 : plTerm = (plIntTerm (3))
let k48 : plTerm = (plIntTerm (3))
let k49 : plTerm = (plIntTerm (4))
let k50 : plTerm = (plIntTerm (4))
let k51 : plTerm = (plIntTerm (5))
let k52 : plTerm = (plIntTerm (5))
let k53 : plTerm = (plIntTerm (6))
let k54 : plTerm = (plIntTerm (6))
let k55 : plTerm = (plIntTerm (7))
let k56 : plTerm = (plIntTerm (7))
let k57 : plTerm = (plIntTerm (8))
let k58 : plTerm = (plIntTerm (8))
let k59 : plTerm = (plIntTerm (9))
let k60 : plTerm = (plIntTerm (9))
let k61 : Z.t = (Z.of_string "9")
let k62 : Z.t = (Z.of_string "8")
let k63 : Z.t = (Z.of_string "7")
let k64 : Z.t = (Z.of_string "6")
let k65 : Z.t = (Z.of_string "5")
let k66 : Z.t = (Z.of_string "4")
let k67 : Z.t = (Z.of_string "3")
let k68 : Z.t = (Z.of_string "2")
let k69 : Z.t = (Z.of_string "1")
let k70 : plTerm = (plIntTerm (0))
let k71 : plTerm = (plIntTerm (0))
let k72 : plTerm = (plIntTerm (1))
let k73 : plTerm = (plIntTerm (1))
let k74 : plTerm = (plIntTerm (2))
let k75 : plTerm = (plIntTerm (2))
let k76 : plTerm = (plIntTerm (3))
let k77 : plTerm = (plIntTerm (3))
let k78 : plTerm = (plIntTerm (4))
let k79 : plTerm = (plIntTerm (4))
let k80 : plTerm = (plIntTerm (5))
let k81 : plTerm = (plIntTerm (5))
let k82 : plTerm = (plIntTerm (6))
let k83 : plTerm = (plIntTerm (6))
let k84 : plTerm = (plIntTerm (7))
let k85 : plTerm = (plIntTerm (7))
let k86 : plTerm = (plIntTerm (8))
let k87 : plTerm = (plIntTerm (8))
let k88 : plTerm = (plIntTerm (9))
let k89 : plTerm = (plIntTerm (9))
let k90 : Z.t = (Z.of_string "9")
let k91 : Z.t = (Z.of_string "8")
let k92 : Z.t = (Z.of_string "7")
let k93 : Z.t = (Z.of_string "6")
let k94 : Z.t = (Z.of_string "5")
let k95 : Z.t = (Z.of_string "4")
let k96 : Z.t = (Z.of_string "3")
let k97 : Z.t = (Z.of_string "2")
let k98 : Z.t = (Z.of_string "1")
let k99 : Z.t = (Z.of_string "0")

let rec jit_dummy () = ()

(* ==========================================================================
   user:sumdigit/5

   %% clause 0:  sumdigit(V0,V1,V2,V3,V4):-V5isV0+V1+V2,(V5<10->V3=V5,V4=0;V3isV5-10,V4=1).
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

(* clause 0:  sumdigit(V0,V1,V2,V3,V4):-V5isV0+V1+V2,(V5<10->V3=V5,V4=0;V3isV5-10,V4=1). *)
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
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let kk13 = (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> (let kk10 = (fun alt ->
      plUnify v4 k8 cc alt) in (match (try Some (Z.sub (Jit.int_of v5) k9) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk10 alt) alt
 | None -> !r12 [| v3; ((pl_callable "-" [| v5; k11 |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk10 alt) alt))) alt1 in (let kk4 = (fun _ -> scc_prune alt1; let alt = alt1 in plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 k2 cc alt) alt) alt) in (match (try Some (Z.compare (Jit.int_of v5) k3) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk4 alt else plFail alt
 | None -> !r7 [| v5; k5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk4 alt) alt)))) in (match (try Some (Z.add (Z.add (Jit.int_of v0) (Jit.int_of v1)) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk13 alt) alt
 | None -> !r12 [| v5; ((pl_callable "+" [| ((pl_callable "+" [| v0; v1 |]) :> plTerm); v2 |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk13 alt) alt)) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk13 = (fun alt ->
      (let alt1 = alt in let alt = plPushAlt (fun alt -> (let kk10 = (fun alt ->
      plUnify v4 k8 cc alt) in (match (try Some (Z.sub (Jit.int_of v5) k9) with Jit.Slow -> None) with
 | Some z -> plUnify v3 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk10 alt) alt
 | None -> !r12 [| v3; ((pl_callable "-" [| v5; k11 |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk10 alt) alt))) alt1 in (let kk4 = (fun _ -> scc_prune alt1; let alt = alt1 in plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 k2 cc alt) alt) alt) in (match (try Some (Z.compare (Jit.int_of v5) k3) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk4 alt else plFail alt
 | None -> !r7 [| v5; k5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk4 alt) alt)))) in (match (try Some (Z.add (Z.add (Jit.int_of v0) (Jit.int_of v1)) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk13 alt) alt
 | None -> !r12 [| v5; ((pl_callable "+" [| ((pl_callable "+" [| v0; v1 |]) :> plTerm); v2 |]) :> plTerm) |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk13 alt) alt))) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:top/0

   %% clause 0:  top:-digit(V4),digit(V5),V4=\=V5,sumdigit(0,V4,V5,V6,V10),digit(V7),V7=\=V6,V7=\=V5,V7=\=V4,digit(V8),V8=\=V7,V8=\=V6,V8=\=V5,V8=\=V4,sumdigit(V10,V7,V8,V5,V9),digit(V3),V3=\=V8,V3=\=V7,V3=\=V6,V3=\=V5,V3=\=V4,sumdigit(V9,V5,V3,V7,V0),leftdigit(V1),V1=\=V3,V1=\=V8,V1=\=V7,V1=\=V6,V1=\=V5,V1=\=V4,leftdigit(V2),V2=\=V1,V2=\=V3,V2=\=V8,V2=\=V7,V2=\=V6,V2=\=V5,V2=\=V4,sumdigit(V0,V1,V2,V3,V2),fail.
   %% clause 1:  top.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1  (ctx:pl_context) cc alt =
  p1_c0  ctx cc (plPushAlt (fun alt -> p1_c1  ctx cc alt) alt)

(* clause 0:  top:-digit(V4),digit(V5),V4=\=V5,sumdigit(0,V4,V5,V6,V10),digit(V7),V7=\=V6,V7=\=V5,V7=\=V4,digit(V8),V8=\=V7,V8=\=V6,V8=\=V5,V8=\=V4,sumdigit(V10,V7,V8,V5,V9),digit(V3),V3=\=V8,V3=\=V7,V3=\=V6,V3=\=V5,V3=\=V4,sumdigit(V9,V5,V3,V7,V0),leftdigit(V1),V1=\=V3,V1=\=V8,V1=\=V7,V1=\=V6,V1=\=V5,V1=\=V4,leftdigit(V2),V2=\=V1,V2=\=V3,V2=\=V8,V2=\=V7,V2=\=V6,V2=\=V5,V2=\=V4,sumdigit(V0,V1,V2,V3,V2),fail. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow  ctx cc alt | [] ->
  
  let st = (1) in
  if st = 1 then begin
    let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk42 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k41) (v4) (v5) (v6) (v10) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk39 = (fun alt ->
      (let kk38 = (fun alt ->
      (let kk37 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v8) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk36 = (fun alt ->
      (let kk35 = (fun alt ->
      (let kk34 = (fun alt ->
      (let kk33 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v10) (v7) (v8) (v5) (v9) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk32 = (fun alt ->
      (let kk31 = (fun alt ->
      (let kk30 = (fun alt ->
      (let kk29 = (fun alt ->
      (let kk28 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v5) (v3) (v7) (v0) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk27 = (fun alt ->
      (let kk26 = (fun alt ->
      (let kk25 = (fun alt ->
      (let kk24 = (fun alt ->
      (let kk23 = (fun alt ->
      (let kk22 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk21 = (fun alt ->
      (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      (let kk18 = (fun alt ->
      (let kk17 = (fun alt ->
      (let kk16 = (fun alt ->
      (let kk14 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v2) (v3) (v2) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk14 alt else plFail alt
 | None -> !r15 [| v2; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk14 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk16 alt else plFail alt
 | None -> !r15 [| v2; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk16 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk17 alt else plFail alt
 | None -> !r15 [| v2; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk17 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk18 alt else plFail alt
 | None -> !r15 [| v2; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk18 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v8)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk19 alt else plFail alt
 | None -> !r15 [| v2; v8 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk20 alt else plFail alt
 | None -> !r15 [| v2; v3 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk20 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk21 alt else plFail alt
 | None -> !r15 [| v2; v1 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk21 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk22 alt else plFail alt
 | None -> !r15 [| v1; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk22 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk23 alt else plFail alt
 | None -> !r15 [| v1; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk23 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk24 alt else plFail alt
 | None -> !r15 [| v1; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk24 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk25 alt else plFail alt
 | None -> !r15 [| v1; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk25 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v8)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk26 alt else plFail alt
 | None -> !r15 [| v1; v8 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk26 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk27 alt else plFail alt
 | None -> !r15 [| v1; v3 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk27 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk28 alt else plFail alt
 | None -> !r15 [| v3; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk28 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk29 alt else plFail alt
 | None -> !r15 [| v3; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk30 alt else plFail alt
 | None -> !r15 [| v3; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk30 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk31 alt else plFail alt
 | None -> !r15 [| v3; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk31 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v8)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk32 alt else plFail alt
 | None -> !r15 [| v3; v8 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk32 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk33 alt else plFail alt
 | None -> !r15 [| v8; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk33 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk34 alt else plFail alt
 | None -> !r15 [| v8; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk34 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk35 alt else plFail alt
 | None -> !r15 [| v8; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk35 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk36 alt else plFail alt
 | None -> !r15 [| v8; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk36 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk37 alt else plFail alt
 | None -> !r15 [| v7; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk37 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk38 alt else plFail alt
 | None -> !r15 [| v7; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk38 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk39 alt else plFail alt
 | None -> !r15 [| v7; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk39 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk42 alt else plFail alt
 | None -> !r15 [| v4; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk42 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow  ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow  (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v10 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v5) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk42 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (k41) (v4) (v5) (v6) (v10) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk39 = (fun alt ->
      (let kk38 = (fun alt ->
      (let kk37 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v8) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk36 = (fun alt ->
      (let kk35 = (fun alt ->
      (let kk34 = (fun alt ->
      (let kk33 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v10) (v7) (v8) (v5) (v9) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk32 = (fun alt ->
      (let kk31 = (fun alt ->
      (let kk30 = (fun alt ->
      (let kk29 = (fun alt ->
      (let kk28 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v9) (v5) (v3) (v7) (v0) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk27 = (fun alt ->
      (let kk26 = (fun alt ->
      (let kk25 = (fun alt ->
      (let kk24 = (fun alt ->
      (let kk23 = (fun alt ->
      (let kk22 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk21 = (fun alt ->
      (let kk20 = (fun alt ->
      (let kk19 = (fun alt ->
      (let kk18 = (fun alt ->
      (let kk17 = (fun alt ->
      (let kk16 = (fun alt ->
      (let kk14 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v1) (v2) (v3) (v2) { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plFail alt) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk14 alt else plFail alt
 | None -> !r15 [| v2; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk14 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk16 alt else plFail alt
 | None -> !r15 [| v2; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk16 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk17 alt else plFail alt
 | None -> !r15 [| v2; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk17 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk18 alt else plFail alt
 | None -> !r15 [| v2; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk18 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v8)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk19 alt else plFail alt
 | None -> !r15 [| v2; v8 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk19 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk20 alt else plFail alt
 | None -> !r15 [| v2; v3 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk20 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v2) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk21 alt else plFail alt
 | None -> !r15 [| v2; v1 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk21 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk22 alt else plFail alt
 | None -> !r15 [| v1; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk22 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk23 alt else plFail alt
 | None -> !r15 [| v1; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk23 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk24 alt else plFail alt
 | None -> !r15 [| v1; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk24 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk25 alt else plFail alt
 | None -> !r15 [| v1; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk25 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v8)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk26 alt else plFail alt
 | None -> !r15 [| v1; v8 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk26 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v1) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk27 alt else plFail alt
 | None -> !r15 [| v1; v3 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk27 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk28 alt else plFail alt
 | None -> !r15 [| v3; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk28 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk29 alt else plFail alt
 | None -> !r15 [| v3; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk29 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk30 alt else plFail alt
 | None -> !r15 [| v3; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk30 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk31 alt else plFail alt
 | None -> !r15 [| v3; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk31 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v3) (Jit.int_of v8)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk32 alt else plFail alt
 | None -> !r15 [| v3; v8 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk32 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk33 alt else plFail alt
 | None -> !r15 [| v8; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk33 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk34 alt else plFail alt
 | None -> !r15 [| v8; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk34 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk35 alt else plFail alt
 | None -> !r15 [| v8; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk35 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v7)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk36 alt else plFail alt
 | None -> !r15 [| v8; v7 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk36 alt) alt))) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk37 alt else plFail alt
 | None -> !r15 [| v7; v4 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk37 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk38 alt else plFail alt
 | None -> !r15 [| v7; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk38 alt) alt))) in (match (try Some (Z.compare (Jit.int_of v7) (Jit.int_of v6)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk39 alt else plFail alt
 | None -> !r15 [| v7; v6 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk39 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v5)) with Jit.Slow -> None) with
 | Some c -> if c <> 0 then kk42 alt else plFail alt
 | None -> !r15 [| v4; v5 |] { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk42 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt

(* clause 1:  top. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1  (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow  ctx cc alt | [] ->
  
  let st = (1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p1_c1_slow  ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow  (ctx:pl_context) cc alt =
  
  flush_wakeups (fun alt -> cc alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-top.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 a1 ctx cc alt
  | `Nil _ -> p2_c0 a0 a1 ctx cc alt
  | #is_CONS -> p2_c0 a0 a1 ctx cc alt
  | `Atom s -> p2_c0 a0 a1 ctx cc alt
  | `Int z -> p2_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p2_c0 a0 a1 ctx cc alt
  | _ -> p2_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-top. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1  { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1  { source_module = m6; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:leftdigit/1

   %% clause 0:  leftdigit(1).
   %% clause 1:  leftdigit(2).
   %% clause 2:  leftdigit(3).
   %% clause 3:  leftdigit(4).
   %% clause 4:  leftdigit(5).
   %% clause 5:  leftdigit(6).
   %% clause 6:  leftdigit(7).
   %% clause 7:  leftdigit(8).
   %% clause 8:  leftdigit(9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 ctx cc (plPushAlt (fun alt -> p3_c1 a0 ctx cc (plPushAlt (fun alt -> p3_c2 a0 ctx cc (plPushAlt (fun alt -> p3_c3 a0 ctx cc (plPushAlt (fun alt -> p3_c4 a0 ctx cc (plPushAlt (fun alt -> p3_c5 a0 ctx cc (plPushAlt (fun alt -> p3_c6 a0 ctx cc (plPushAlt (fun alt -> p3_c7 a0 ctx cc (plPushAlt (fun alt -> p3_c8 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k69 then p3_c0 a0 ctx cc alt else if Z.equal z k68 then p3_c1 a0 ctx cc alt else if Z.equal z k67 then p3_c2 a0 ctx cc alt else if Z.equal z k66 then p3_c3 a0 ctx cc alt else if Z.equal z k65 then p3_c4 a0 ctx cc alt else if Z.equal z k64 then p3_c5 a0 ctx cc alt else if Z.equal z k63 then p3_c6 a0 ctx cc alt else if Z.equal z k62 then p3_c7 a0 ctx cc alt else if Z.equal z k61 then p3_c8 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  leftdigit(1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k43; 1 | t -> Jit.atomic_status t k43) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k44 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  leftdigit(2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k45; 1 | t -> Jit.atomic_status t k45) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k46 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 2:  leftdigit(3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k47; 1 | t -> Jit.atomic_status t k47) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c2_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k48 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 3:  leftdigit(4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c3_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k49; 1 | t -> Jit.atomic_status t k49) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c3_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c3_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k50 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 4:  leftdigit(5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c4_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k51; 1 | t -> Jit.atomic_status t k51) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c4_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c4_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k52 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 5:  leftdigit(6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c5_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k53; 1 | t -> Jit.atomic_status t k53) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c5_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c5_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k54 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 6:  leftdigit(7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c6_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k55; 1 | t -> Jit.atomic_status t k55) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c6_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c6_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k56 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 7:  leftdigit(8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c7_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k57; 1 | t -> Jit.atomic_status t k57) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c7_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c7_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k58 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 8:  leftdigit(9). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c8_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k59; 1 | t -> Jit.atomic_status t k59) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p3_c8_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c8_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k60 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc alt
  | `Nil _ -> p4_c0 a0 ctx cc alt
  | #is_CONS -> p4_c0 a0 ctx cc alt
  | `Atom s -> p4_c0 a0 ctx cc alt
  | `Int z -> p4_c0 a0 ctx cc alt
  | #is_compound as c -> p4_c0 a0 ctx cc alt
  | _ -> p4_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:digit/1

   %% clause 0:  digit(0).
   %% clause 1:  digit(1).
   %% clause 2:  digit(2).
   %% clause 3:  digit(3).
   %% clause 4:  digit(4).
   %% clause 5:  digit(5).
   %% clause 6:  digit(6).
   %% clause 7:  digit(7).
   %% clause 8:  digit(8).
   %% clause 9:  digit(9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc (plPushAlt (fun alt -> p5_c1 a0 ctx cc (plPushAlt (fun alt -> p5_c2 a0 ctx cc (plPushAlt (fun alt -> p5_c3 a0 ctx cc (plPushAlt (fun alt -> p5_c4 a0 ctx cc (plPushAlt (fun alt -> p5_c5 a0 ctx cc (plPushAlt (fun alt -> p5_c6 a0 ctx cc (plPushAlt (fun alt -> p5_c7 a0 ctx cc (plPushAlt (fun alt -> p5_c8 a0 ctx cc (plPushAlt (fun alt -> p5_c9 a0 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k99 then p5_c0 a0 ctx cc alt else if Z.equal z k98 then p5_c1 a0 ctx cc alt else if Z.equal z k97 then p5_c2 a0 ctx cc alt else if Z.equal z k96 then p5_c3 a0 ctx cc alt else if Z.equal z k95 then p5_c4 a0 ctx cc alt else if Z.equal z k94 then p5_c5 a0 ctx cc alt else if Z.equal z k93 then p5_c6 a0 ctx cc alt else if Z.equal z k92 then p5_c7 a0 ctx cc alt else if Z.equal z k91 then p5_c8 a0 ctx cc alt else if Z.equal z k90 then p5_c9 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  digit(0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k70; 1 | t -> Jit.atomic_status t k70) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k71 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  digit(1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k72; 1 | t -> Jit.atomic_status t k72) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k73 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 2:  digit(2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k74; 1 | t -> Jit.atomic_status t k74) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c2_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k75 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 3:  digit(3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k76; 1 | t -> Jit.atomic_status t k76) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c3_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k77 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 4:  digit(4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k78; 1 | t -> Jit.atomic_status t k78) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c4_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k79 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 5:  digit(5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c5 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c5_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k80; 1 | t -> Jit.atomic_status t k80) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c5_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c5_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k81 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 6:  digit(6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c6 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c6_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k82; 1 | t -> Jit.atomic_status t k82) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c6_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c6_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k83 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 7:  digit(7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c7 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c7_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k84; 1 | t -> Jit.atomic_status t k84) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c7_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c7_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k85 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 8:  digit(8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c8 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c8_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k86; 1 | t -> Jit.atomic_status t k86) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c8_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c8_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k87 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 9:  digit(9). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c9 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c9_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k88; 1 | t -> Jit.atomic_status t k88) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c9_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c9_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k89 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

let () = Jit.register "e9f5c82d6509035b480a87cc69e17d5c" (fun () ->
  Jit.install "user" "sumdigit" 5 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "top" 0 (fun args ctx cc alt -> p1  ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "leftdigit" 1 (fun args ctx cc alt -> p3 args.(0) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install "user" "digit" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  ())
