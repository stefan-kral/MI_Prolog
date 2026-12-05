[@@@warning "-a"]
open MI_Pl
let k1 : plTerm = (`Atom "=" : plTerm)
let k2 : plTerm = (`Atom "=" : plTerm)
let m3 = Jit.module_ "user"
let k4 : plTerm = (`Atom ">" : plTerm)
let k5 : plTerm = (`Atom ">" : plTerm)
let k6 : plTerm = (`Atom "fail" : plTerm)
let r7 = Jit.find_ref "user" "nonvar" 1
let r8 = Jit.find_ref "user" "var" 1
let r9 = Jit.find_ref "user" "compare" 3
let k12 : plTerm = (`Atom "tstr" : plTerm)
let k13 : plTerm = (`Atom "tstr" : plTerm)
let k14 : plTerm = (`Atom "tlst" : plTerm)
let k15 : plTerm = (`Atom "tlst" : plTerm)
let r16 = Jit.find_ref "user" "atomic" 1
let k17 : plTerm = (`Atom "tatm" : plTerm)
let k18 : plTerm = (`Atom "tatm" : plTerm)
let k19 : plTerm = (`Atom "tvar" : plTerm)
let k20 : plTerm = (`Atom "tvar" : plTerm)
let k21 : plTerm = (`Atom "<" : plTerm)
let k26 : plTerm = (`Atom "<" : plTerm)
let k27 : plTerm = (`Atom "=" : plTerm)
let k30 : plTerm = (`Atom "=" : plTerm)
let k31 : plTerm = (`Atom ">" : plTerm)
let k34 : plTerm = (`Atom ">" : plTerm)
let k41 : plTerm = (`Atom "h" : plTerm)
let k42 : plTerm = (`Atom "h" : plTerm)
let k43 : plTerm = (`Atom "h" : plTerm)
let k44 : plTerm = (`Atom "h" : plTerm)
let k47 : plTerm = (`Atom "tatm" : plTerm)
let k48 : plTerm = (`Atom "tatm" : plTerm)
let k49 : plTerm = (`Atom "tatm" : plTerm)
let k50 : plTerm = (`Atom "tvar" : plTerm)
let k51 : plTerm = (`Atom "h" : plTerm)
let k54 : plTerm = (plIntTerm (0))
let k55 : plTerm = (plIntTerm (0))
let k56 : plTerm = (`Atom "h" : plTerm)
let k57 : plTerm = (`Atom "last" : plTerm)
let k60 : plTerm = (`Atom "last" : plTerm)
let k61 : plTerm = (plIntTerm (0))
let k62 : plTerm = (plIntTerm (0))
let r64 = Jit.find_ref "user" "is" 2
let k65 : plTerm = (plIntTerm (0))
let k66 : plTerm = (plIntTerm (0))
let k67 : plTerm = (`Atom "h" : plTerm)
let k68 : plTerm = (`Atom "nonlast" : plTerm)
let k71 : plTerm = (`Atom "nonlast" : plTerm)
let k72 : plTerm = (`Atom "nonlast" : plTerm)
let k73 : plTerm = (`Atom "nonlast" : plTerm)
let k74 : plTerm = (`Atom "h" : plTerm)
let k75 : plTerm = (`Atom "tatm" : plTerm)
let k76 : plTerm = (plIntTerm (0))
let k77 : plTerm = (plIntTerm (0))
let k78 : plTerm = (plIntTerm (1))
let k79 : plTerm = (plIntTerm (1))
let k80 : plTerm = (plIntTerm (1))
let k81 : plTerm = (plIntTerm (0))
let k82 : plTerm = (plIntTerm (1))
let k83 : plTerm = (plIntTerm (0))
let r84 = Jit.find_ref "user" "functor" 3
let k85 : plTerm = (`Atom "tatm" : plTerm)
let k86 : plTerm = (`Atom "fail" : plTerm)
let k87 : plTerm = (plIntTerm (1))
let k88 : plTerm = (plIntTerm (2))
let k89 : plTerm = (plIntTerm (-1))
let k90 : plTerm = (plIntTerm (1))
let k91 : plTerm = (plIntTerm (2))
let k92 : plTerm = (plIntTerm (-1))
let k93 : plTerm = (`Atom "tatm" : plTerm)
let k94 : plTerm = (`Atom "fail" : plTerm)
let r96 = Jit.find_ref "user" ">" 2
let k97 : plTerm = (`Atom "last" : plTerm)
let k98 : plTerm = (`Atom "last" : plTerm)
let k101 : Z.t = (Z.of_string "1")
let k103 : plTerm = (plIntTerm (1))
let k104 : plTerm = (`Atom "nonlast" : plTerm)
let k105 : plTerm = (`Atom "nonlast" : plTerm)
let r107 = Jit.find_ref "user" "<" 2
let r113 = Jit.find_ref "user" "arg" 3
let k118 : Z.t = (Z.of_string "1")
let k120 : plTerm = (plIntTerm (1))
let k126 : plTerm = (`Atom "fail" : plTerm)
let k131 : plTerm = (`Cons (((pl_callable "-" [| (`Atom "h" : plTerm); (plIntTerm (1)) |]) :> plTerm), (`Nil () : plTerm)) : plTerm)
let k132 : plTerm = ((pl_callable "add" [| (plIntTerm (1)); (`Atom "h" : plTerm) |]) :> plTerm)
let k133 : plTerm = ((pl_callable "^" [| (`Atom "tvar" : plTerm); (`Atom "h" : plTerm) |]) :> plTerm)
let k134 : plTerm = ((pl_callable "^" [| (`Atom "tvar" : plTerm); (`Atom "h" : plTerm) |]) :> plTerm)
let k140 : Z.t = (Z.of_string "1")
let k142 : plTerm = (plIntTerm (1))
let r144 = Jit.find_ref "user" "=<" 2
let k145 : plTerm = (`Atom "h" : plTerm)
let k146 : plTerm = (`Atom "tatm" : plTerm)
let k149 : plTerm = (`Atom "nonlast" : plTerm)
let k150 : plTerm = (`Atom "nonlast" : plTerm)
let k151 : plTerm = (plIntTerm (1))
let k152 : plTerm = (plIntTerm (1))
let k153 : plTerm = (plIntTerm (1))
let k154 : plTerm = (plIntTerm (1))
let k155 : Z.t = (Z.of_string "1")
let k157 : plTerm = (plIntTerm (1))
let k158 : Z.t = (Z.of_string "1")
let k160 : plTerm = (plIntTerm (1))
let k161 : plTerm = (`Atom "tatm" : plTerm)
let k162 : plTerm = (`Atom "h" : plTerm)
let k163 : plTerm = (plIntTerm (1))
let k164 : plTerm = (plIntTerm (2))
let k165 : plTerm = (plIntTerm (1))
let k166 : plTerm = (plIntTerm (2))
let k167 : plTerm = (plIntTerm (1))
let k168 : plTerm = (plIntTerm (2))
let k169 : plTerm = (plIntTerm (1))
let k170 : plTerm = (plIntTerm (2))
let k171 : Z.t = (Z.of_string "2")
let k173 : plTerm = (plIntTerm (2))
let k175 : Z.t = (Z.of_string "1")
let k177 : plTerm = (plIntTerm (1))
let k178 : Z.t = (Z.of_string "1")
let k180 : plTerm = (plIntTerm (1))
let k181 : plTerm = (`Atom "h" : plTerm)
let k186 : plTerm = (plIntTerm (1))
let k187 : plTerm = (plIntTerm (1))
let k188 : plTerm = (plIntTerm (1))
let k189 : plTerm = (plIntTerm (1))
let k190 : plTerm = (plIntTerm (1))
let k191 : plTerm = (plIntTerm (2))
let k192 : plTerm = (plIntTerm (1))
let k193 : plTerm = (plIntTerm (2))
let k194 : plTerm = (plIntTerm (2))
let k195 : plTerm = (plIntTerm (2))

let rec jit_dummy () = ()

(* ==========================================================================
   user:in_2/3

   %% clause 0:  in_2(=,V0,V1).
   %% clause 1:  in_2(>,V0,V1):-in(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "=" -> p0_c0 a0 a1 a2 ctx cc alt | ">" -> p0_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  in_2(=,V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k1; 1 | t -> Jit.atomic_status t k1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    cc alt end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k2 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  in_2(>,V0,V1):-in(V0,V1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k4; 1 | t -> Jit.atomic_status t k4) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 k5 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:init/8

   %% clause 0:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(nonvar(V1),V6=V15),(!,V15=V14),(termtag(V1,V12),V14=V13),V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10],(unify_writemode(V0,V1,V2,V4,V5,V11,[]),V10=V8),unify_readmode(V0,V1,V2,V3,V5,V9,[]),V8=V7.
   %% clause 1:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(var(V1),V6=V9),(!,V9=V8),unify_var(V0,V1,V2,V3,V8,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | #is_CONS -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Atom s -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Int z -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | #is_compound as c -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | _ -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)

(* clause 0:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(nonvar(V1),V6=V15),(!,V15=V14),(termtag(V1,V12),V14=V13),V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10],(unify_writemode(V0,V1,V2,V4,V5,V11,[]),V10=V8),unify_readmode(V0,V1,V2,V3,V5,V9,[]),V8=V7. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v15 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k6 |]) :> plTerm) v10)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 v7 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k6 |]) :> plTerm) v10)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 v7 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v15 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k6 |]) :> plTerm) v10)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 v7 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k6 |]) :> plTerm) v10)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 v7 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(var(V1),V6=V9),(!,V9=V8),unify_var(V0,V1,V2,V3,V8,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:in/2

   %% clause 0:  in(V2,[V1|V0]):-compare(V3,V2,V1),in_2(V3,V2,V0).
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

(* clause 0:  in(V2,[V1|V0]):-compare(V3,V2,V1),in_2(V3,V2,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  let rv2 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv2 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h10 = head_of_CONS c and t11 = tail_of_CONS c in
                     let s = (rv1 := h10; 1) in if s <> 1 then s else (rv0 := t11; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v2 = !rv2 in let v1 = !rv1 in let v0 = !rv0 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r9 [| v3; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v2 (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r9 [| v3; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:incl/3

   %% clause 0:  incl(V0,V1,V2):-incl_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p3_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p3_c0 a0 a1 a2 ctx cc alt
  | _ -> p3_c0 a0 a1 a2 ctx cc alt

(* clause 0:  incl(V0,V1,V2):-incl_2(V1,V0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:termtag/2

   %% clause 0:  termtag(V0,tstr):-structure(V0).
   %% clause 1:  termtag(V0,tlst):-cons(V0).
   %% clause 2:  termtag(V0,tatm):-atomic(V0).
   %% clause 3:  termtag(V0,tvar):-var(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | `Int z -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | _ -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)

(* clause 0:  termtag(V0,tstr):-structure(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k12; 1 | t -> Jit.atomic_status t k12) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k13 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* clause 1:  termtag(V0,tlst):-cons(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k14; 1 | t -> Jit.atomic_status t k14) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k15 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* clause 2:  termtag(V0,tatm):-atomic(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k17; 1 | t -> Jit.atomic_status t k17) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c2_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k18 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* clause 3:  termtag(V0,tvar):-var(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) k19; 1 | t -> Jit.atomic_status t k19) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p4_c3_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 k20 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:incl_3/5

   %% clause 0:  incl_3(<,V0,V1,V2,[V0,V1|V2]).
   %% clause 1:  incl_3(=,V0,V1,V2,[V1|V2]).
   %% clause 2:  incl_3(>,V0,V1,V2,[V1|V3]):-incl_2(V2,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "<" -> p5_c0 a0 a1 a2 a3 a4 ctx cc alt | "=" -> p5_c1 a0 a1 a2 a3 a4 ctx cc alt | ">" -> p5_c2 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  incl_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k21; 1 | t -> Jit.atomic_status t k21) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h22 = head_of_CONS c and t23 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h22) in if s <> 1 then s else (match pl_deref t23 with
  | #is_CONS as c -> let h24 = head_of_CONS c and t25 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h24) in if s <> 1 then s else (Jit.unify_sync !rv2 t25)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 (Jit.cons !rv1 !rv2)))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k26 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt

(* clause 1:  incl_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k27; 1 | t -> Jit.atomic_status t k27) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h28 = head_of_CONS c and t29 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h28) in if s <> 1 then s else (Jit.unify_sync !rv2 t29)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv2))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    cc alt end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 k30 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt) alt

(* clause 2:  incl_3(>,V0,V1,V2,[V1|V3]):-incl_2(V2,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k31; 1 | t -> Jit.atomic_status t k31) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h32 = head_of_CONS c and t33 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv1 h32) in if s <> 1 then s else (rv3 := t33; 1)
  | `V _ as v -> (rv3 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv1 !rv3))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v2) (v0) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 k34 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v2) (v0) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:my_compound/1

   %% clause 0:  my_compound(V0):-nonvar(V0),\+atomic(V0).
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

(* clause 0:  my_compound(V0):-nonvar(V0),\+atomic(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt36 = alt in let alt = plPushAlt cc alt36 in let cut35 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt36; plFail alt36) alt) alt else plFail alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt36 = alt in let alt = plPushAlt cc alt36 in let cut35 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt36; plFail alt36) alt) alt else plFail alt))) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:make_word/3

   %% clause 0:  make_word(V0,V1,V2^(h+V1)):-my_compound(V0),!,termtag(V0,V2).
   %% clause 1:  make_word(V0,V1,V0):-var(V0),!.
   %% clause 2:  make_word(V0,V1,tatm^V0):-atomic(V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_CONS -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Atom s -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Int z -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | _ -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  make_word(V0,V1,V2^(h+V1)):-my_compound(V0),!,termtag(V0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("^", x37, x38) -> let s = (rv2 := x37; 1) in if s <> 1 then s else let s = (match pl_deref x38 with
  | `Compound2 ("+", x39, x40) -> let s = (match pl_deref x39 with `V _ as v -> Jit.bind_plain (v :> plTerm) k41; 1 | t -> Jit.atomic_status t k41) in if s <> 1 then s else let s = (Jit.unify_sync !rv1 x40) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| k42; !rv1 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "+" 2) in if s <> 1 then s else 1
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| !rv2; ((pl_callable "+" [| k43; !rv1 |]) :> plTerm) |]) :> plTerm))
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 ((pl_callable "^" [| v2; ((pl_callable "+" [| k44; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  make_word(V0,V1,V0):-var(V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  make_word(V0,V1,tatm^V0):-atomic(V0),!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | `Compound2 ("^", x45, x46) -> let s = (match pl_deref x45 with `V _ as v -> Jit.bind_plain (v :> plTerm) k47; 1 | t -> Jit.atomic_status t k47) in if s <> 1 then s else let s = (Jit.unify_sync !rv0 x46) in if s <> 1 then s else 1
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| k48; !rv0 |]) :> plTerm))
  | t -> Jit.compound_mismatch t "^" 2) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 ((pl_callable "^" [| k49; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:init_var/5

   %% clause 0:  init_var(V0,V1,V2,V3,V4):-((var(V0),\+in(V0,V2)),V3=V6),(!,V6=V5),V5=[move(tvar^(h+V1),V0)|V4].
   %% clause 1:  init_var(V0,V1,V2,V3,V4):-((var(V0),in(V0,V2)),V3=V5),!,V5=V4.
   %% clause 2:  init_var(V0,V1,V2,V3,V4):-(nonvar(V0),V3=V5),!,V5=V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Nil _ -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | #is_CONS -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Atom s -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | `Int z -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | #is_compound as c -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)
  | _ -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)

(* clause 0:  init_var(V0,V1,V2,V3,V4):-((var(V0),\+in(V0,V2)),V3=V6),(!,V6=V5),V5=[move(tvar^(h+V1),V0)|V4]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in let v6 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt53 = alt in let alt = plPushAlt (fun alt ->
      plUnify v3 v6 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k50; ((pl_callable "+" [| k51; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k50; ((pl_callable "+" [| k51; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) cc alt) alt) alt), cp)))) alt) alt) alt53 in let cut52 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt53; plFail alt53) alt) alt else plFail alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt53 = alt in let alt = plPushAlt (fun alt ->
      plUnify v3 v6 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k50; ((pl_callable "+" [| k51; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k50; ((pl_callable "+" [| k51; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) cc alt) alt) alt), cp)))) alt) alt) alt53 in let cut52 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt53; plFail alt53) alt) alt else plFail alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* clause 1:  init_var(V0,V1,V2,V3,V4):-((var(V0),in(V0,V2)),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* clause 2:  init_var(V0,V1,V2,V3,V4):-(nonvar(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c2_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unify_block/8

   %% clause 0:  unify_block(last,V0,V1,V2,V2,[V4|V3],V5,V6):-(!,V5=V8),V8=[add(V1,h),jump(V4)|V7],size(V0,0,V1),V7=V6.
   %% clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> (match s with "last" -> p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | "nonlast" -> p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | _ -> plFail alt)
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  unify_block(last,V0,V1,V2,V2,[V4|V3],V5,V6):-(!,V5=V8),V8=[add(V1,h),jump(V4)|V7],size(V0,0,V1),V7=V6. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k57; 1 | t -> Jit.atomic_status t k57) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a4) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h58 = head_of_CONS c and t59 = tail_of_CONS c in
                     let s = (rv4 := h58; 1) in if s <> 1 then s else (rv3 := t59; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 !rv3); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv5 := a6; 1) in if s <> 1 then s else
    let s = (rv6 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "add" [| v1; k56 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k55) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "add" [| v1; k56 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k55) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp))) end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 k60 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 (Jit.cons v4 v3) (fun alt -> plUnify a6 v5 (fun alt -> plUnify a7 v6 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "add" [| v1; k56 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k55) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "add" [| v1; k56 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k55) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k68; 1 | t -> Jit.atomic_status t k68) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h69 = head_of_CONS c and t70 = tail_of_CONS c in
                     let s = (rv5 := h69; 1) in if s <> 1 then s else (rv4 := t70; 1)
  | `V _ as v -> (rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv5 !rv4); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v5 = !rv5 in let v4 = !rv4 in let v6 = !rv6 in let v7 = !rv7 in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "add" [| v1; k67 |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k66) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk63 = (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k62) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk63 alt) alt
 | None -> !r64 [| v8; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk63 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "add" [| v1; k67 |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k66) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk63 = (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k62) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk63 alt) alt
 | None -> !r64 [| v8; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk63 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt), cp))) end
  else if st = 0 then plFail alt
  else p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  plUnify a0 k71 (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 (Jit.cons v5 v4) (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "add" [| v1; k67 |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k66) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk63 = (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k62) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk63 alt) alt
 | None -> !r64 [| v8; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk63 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "add" [| v1; k67 |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k66) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk63 = (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k62) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk63 alt) alt
 | None -> !r64 [| v8; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk63 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:uninit/6

   %% clause 0:  uninit(V0,V1,V2,V3,V4,V5):-(my_compound(V1),V4=V14),(!,V14=V13),V13=[move(V12^h,V0)|V11],(termtag(V1,V12),V11=V10),unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6),incl(V0,V7,V3),V6=V5.
   %% clause 1:  uninit(V0,V1,V2,V3,V4,V5):-(atomic(V1),V4=V8),(!,V8=V7),V7=[move(tatm^V1,V0)|V6],incl(V0,V2,V3),V6=V5.
   %% clause 2:  uninit(V0,V1,V2,V3,V4,V5):-(var(V1),V4=V7),(!,V7=V6),unify_var(V0,V1,V2,V3,V6,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Nil _ -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_CONS -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Int z -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | #is_compound as c -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | _ -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  uninit(V0,V1,V2,V3,V4,V5):-(my_compound(V1),V4=V14),(!,V14=V13),V13=[move(V12^h,V0)|V11],(termtag(V1,V12),V11=V10),unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6),incl(V0,V7,V3),V6=V5. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v14 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k74 |]) :> plTerm); v0 |]) :> plTerm) v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k73) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k74 |]) :> plTerm); v0 |]) :> plTerm) v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k73) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v14 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k74 |]) :> plTerm); v0 |]) :> plTerm) v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k73) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k74 |]) :> plTerm); v0 |]) :> plTerm) v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k73) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  uninit(V0,V1,V2,V3,V4,V5):-(atomic(V1),V4=V8),(!,V8=V7),V7=[move(tatm^V1,V0)|V6],incl(V0,V2,V3),V6=V5. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k75; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k75; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k75; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k75; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  uninit(V0,V1,V2,V3,V4,V5):-(var(V1),V4=V7),(!,V7=V6),unify_var(V0,V1,V2,V3,V6,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-u(V3,[1,V4],[V3],V2),size(V2,0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 ctx cc alt
  | `Nil _ -> p11_c0 a0 a1 ctx cc alt
  | #is_CONS -> p11_c0 a0 a1 ctx cc alt
  | `Atom s -> p11_c0 a0 a1 ctx cc alt
  | `Int z -> p11_c0 a0 a1 ctx cc alt
  | #is_compound as c -> p11_c0 a0 a1 ctx cc alt
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-u(V3,[1,V4],[V3],V2),size(V2,0,V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v3) ((Jit.cons k79 (Jit.cons v4 Jit.dummy))) ((Jit.cons v3 Jit.dummy)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (k77) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p11_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v3) ((Jit.cons k79 (Jit.cons v4 Jit.dummy))) ((Jit.cons v3 Jit.dummy)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (k77) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:unify_readmode/7

   %% clause 0:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(structure(V1),V5=V12),(!,V12=V11),V11=[equal([V0],tatm^(V10/V7),fail)|V9],(functor(V1,V10,V7),V9=V8),unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6).
   %% clause 1:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(cons(V1),V5=V8),(!,V8=V7),unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6).
   %% clause 2:  unify_readmode(V0,V1,V2,V2,V3,V4,V5):-(atomic(V1),V4=V7),(!,V7=V6),V6=[equal(V0,tatm^V1,fail)|V5].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | `Nil _ -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | #is_CONS -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | `Atom s -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | `Int z -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | #is_compound as c -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)
  | _ -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)

(* clause 0:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(structure(V1),V5=V12),(!,V12=V11),V11=[equal([V0],tatm^(V10/V7),fail)|V9],(functor(V1,V10,V7),V9=V8),unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v8 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.dummy); ((pl_callable "^" [| k85; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k86 |]) :> plTerm) v9) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v1; v10; v7 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k82) (v7) (v1) (v2) (v3) (k83) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.dummy); ((pl_callable "^" [| k85; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k86 |]) :> plTerm) v9) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v1; v10; v7 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k82) (v7) (v1) (v2) (v3) (k83) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p12_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.dummy); ((pl_callable "^" [| k85; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k86 |]) :> plTerm) v9) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v1; v10; v7 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k82) (v7) (v1) (v2) (v3) (k83) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.dummy); ((pl_callable "^" [| k85; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k86 |]) :> plTerm) v9) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v1; v10; v7 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k82) (v7) (v1) (v2) (v3) (k83) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(cons(V1),V5=V8),(!,V8=V7),unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k90) (k91) (v1) (v2) (v3) (k92) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k90) (k91) (v1) (v2) (v3) (k92) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p12_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k90) (k91) (v1) (v2) (v3) (k92) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k90) (k91) (v1) (v2) (v3) (k92) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  unify_readmode(V0,V1,V2,V2,V3,V4,V5):-(atomic(V1),V4=V7),(!,V7=V6),V6=[equal(V0,tatm^V1,fail)|V5]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p12_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (rv5 := a6; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k93; v1 |]) :> plTerm); k94 |]) :> plTerm) v5) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k93; v1 |]) :> plTerm); k94 |]) :> plTerm) v5) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p12_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k93; v1 |]) :> plTerm); k94 |]) :> plTerm) v5) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k93; v1 |]) :> plTerm); k94 |]) :> plTerm) v5) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unify_args/10

   %% clause 0:  unify_args(V0,V1,V2,V3,V3,V4,V5,V6,V7,V8):-(V0>V1,V7=V9),!,V9=V8.
   %% clause 1:  unify_args(V0,V1,V2,V3,V4,V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V12),(!,V12=V11),unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10).
   %% clause 2:  unify_args(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-(V0<V1,V8=V16),(!,V16=V15),unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13),(V10isV0+1,V13=V12),unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | `Nil _ -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | #is_CONS -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | `Atom s -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | `Int z -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | #is_compound as c -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)
  | _ -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)

(* clause 0:  unify_args(V0,V1,V2,V3,V3,V4,V5,V6,V7,V8):-(V0>V1,V7=V9),!,V9=V8. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a4) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (rv5 := a6; 1) in if s <> 1 then s else
    let s = (rv6 := a7; 1) in if s <> 1 then s else
    let s = (rv7 := a8; 1) in if s <> 1 then s else
    let s = (rv8 := a9; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = plFreshVar () in 
    (let kk95 = (fun alt ->
      plUnify v7 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk95 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk95 alt) alt)) end
  else if st = 0 then plFail alt
  else p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v5 (fun alt -> plUnify a7 v6 (fun alt -> plUnify a8 v7 (fun alt -> plUnify a9 v8 (fun alt -> flush_wakeups (fun alt -> (let kk95 = (fun alt ->
      plUnify v7 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk95 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk95 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unify_args(V0,V1,V2,V3,V4,V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V12),(!,V12=V11),unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (match pl_deref a7 with
  | #is_CONS as c -> let h99 = head_of_CONS c and t100 = tail_of_CONS c in
                     let s = (rv8 := h99; 1) in if s <> 1 then s else (rv7 := t100; 1)
  | `V _ as v -> (rv7 := plFreshVar (); rv8 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv8 !rv7); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv9 := a8; 1) in if s <> 1 then s else
    let s = (rv10 := a9; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v8 = !rv8 in let v7 = !rv7 in let v9 = !rv9 in let v10 = !rv10 in let v11 = plFreshVar () in let v12 = plFreshVar () in 
    plUnify v0 v1 (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k98) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k98) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt end
  else if st = 0 then plFail alt
  else p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 (Jit.cons v8 v7) (fun alt -> plUnify a8 v9 (fun alt -> plUnify a9 v10 (fun alt -> flush_wakeups (fun alt -> plUnify v0 v1 (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k98) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k98) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  unify_args(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-(V0<V1,V8=V16),(!,V16=V15),unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13),(V10isV0+1,V13=V12),unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    let s = (rv8 := a8; 1) in if s <> 1 then s else
    let s = (rv9 := a9; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v12 = plFreshVar () in let v10 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v11 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in 
    (let kk106 = (fun alt ->
      plUnify v8 v16 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v16 v15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k105) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk102 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k101) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk102 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k103 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk102 alt) alt))) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v16 v15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k105) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk102 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k101) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk102 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k103 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk102 alt) alt))) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk106 alt else plFail alt
 | None -> !r107 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk106 alt) alt)) end
  else if st = 0 then plFail alt
  else p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v10 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v11 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> plUnify a8 v8 (fun alt -> plUnify a9 v9 (fun alt -> flush_wakeups (fun alt -> (let kk106 = (fun alt ->
      plUnify v8 v16 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v16 v15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k105) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk102 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k101) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk102 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k103 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk102 alt) alt))) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v16 v15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k105) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk102 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k101) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk102 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k103 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk102 alt) alt))) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk106 alt else plFail alt
 | None -> !r107 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk106 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:u/4

   %% clause 0:  u(V0,V1,V2,V3):-unify(V0,V1,V2,V4,V3,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p14 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 a3 ctx cc alt
  | `Nil _ -> p14_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p14_c0 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> p14_c0 a0 a1 a2 a3 ctx cc alt
  | `Int z -> p14_c0 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> p14_c0 a0 a1 a2 a3 ctx cc alt
  | _ -> p14_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  u(V0,V1,V2,V3):-unify(V0,V1,V2,V4,V3,[]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p14_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v1) (v2) (v4) (v3) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p14_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v1) (v2) (v4) (v3) (Jit.dummy) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt

(* ==========================================================================
   user:incl_2/3

   %% clause 0:  incl_2([],V0,[V0]).
   %% clause 1:  incl_2([V1|V0],V2,V3):-compare(V4,V2,V1),incl_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p15_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p15_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  incl_2([],V0,[V0]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with
  | #is_CONS as c -> let h108 = head_of_CONS c and t109 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h108) in if s <> 1 then s else (match pl_deref t109 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 Jit.dummy))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p15_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 (Jit.cons v0 Jit.dummy) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt

(* clause 1:  incl_2([V1|V0],V2,V3):-compare(V4,V2,V1),incl_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p15_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h110 = head_of_CONS c and t111 = tail_of_CONS c in
                     let s = (rv1 := h110; 1) in if s <> 1 then s else (rv0 := t111; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v4 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r9 [| v4; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) (v2) (v1) (v0) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p15_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r9 [| v4; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) (v2) (v1) (v0) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:block_args/11

   %% clause 0:  block_args(V0,V1,V2,V3,V3,[],V4,V4,[],V5,V6):-(V0>V1,V5=V7),!,V7=V6.
   %% clause 1:  block_args(V0,V1,V2,V3,V4,[V3],V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V15),(!,V15=V14),V14=[label(V8)|V13],(arg(V0,V2,V11),V13=V12),block(V11,V3,V4,V5,V6,V7,V12,V10).
   %% clause 2:  block_args(V0,V1,V2,V3,V4,[V3|V5],V6,V7,V8,V9,V10):-(V0<V1,V9=V20),(!,V20=V19),(arg(V0,V2,V16),V19=V18),block(V16,V3,V12,V6,V13,V17,V18,V15),(V11isV0+1,V15=V14),block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)
  | `Nil _ -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)
  | #is_CONS -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)
  | `Atom s -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)
  | `Int z -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)
  | #is_compound as c -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)
  | _ -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)

(* clause 0:  block_args(V0,V1,V2,V3,V3,[],V4,V4,[],V5,V6):-(V0>V1,V5=V7),!,V7=V6. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv3 a4) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv4 := a6; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a7) in if s <> 1 then s else
    let s = (match pl_deref a8 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv5 := a9; 1) in if s <> 1 then s else
    let s = (rv6 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in 
    (let kk112 = (fun alt ->
      plUnify v5 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk112 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk112 alt) alt)) end
  else if st = 0 then plFail alt
  else p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 Jit.dummy (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v4 (fun alt -> plUnify a8 Jit.dummy (fun alt -> plUnify a9 v5 (fun alt -> plUnify a10 v6 (fun alt -> flush_wakeups (fun alt -> (let kk112 = (fun alt ->
      plUnify v5 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk112 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk112 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  block_args(V0,V1,V2,V3,V4,[V3],V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V15),(!,V15=V14),V14=[label(V8)|V13],(arg(V0,V2,V11),V13=V12),block(V11,V3,V4,V5,V6,V7,V12,V10). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h114 = head_of_CONS c and t115 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv3 h114) in if s <> 1 then s else (match pl_deref t115 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv3 Jit.dummy))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv5 := a6; 1) in if s <> 1 then s else
    let s = (rv6 := a7; 1) in if s <> 1 then s else
    let s = (match pl_deref a8 with
  | #is_CONS as c -> let h116 = head_of_CONS c and t117 = tail_of_CONS c in
                     let s = (rv8 := h116; 1) in if s <> 1 then s else (rv7 := t117; 1)
  | `V _ as v -> (rv7 := plFreshVar (); rv8 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv8 !rv7); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv9 := a9; 1) in if s <> 1 then s else
    let s = (rv10 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v8 = !rv8 in let v7 = !rv7 in let v9 = !rv9 in let v10 = !rv10 in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in 
    plUnify v0 v1 (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v15 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt end
  else if st = 0 then plFail alt
  else p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 (Jit.cons v3 Jit.dummy) (fun alt -> plUnify a6 v5 (fun alt -> plUnify a7 v6 (fun alt -> plUnify a8 (Jit.cons v8 v7) (fun alt -> plUnify a9 v9 (fun alt -> plUnify a10 v10 (fun alt -> flush_wakeups (fun alt -> plUnify v0 v1 (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v15 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  block_args(V0,V1,V2,V3,V4,[V3|V5],V6,V7,V8,V9,V10):-(V0<V1,V9=V20),(!,V20=V19),(arg(V0,V2,V16),V19=V18),block(V16,V3,V12,V6,V13,V17,V18,V15),(V11isV0+1,V15=V14),block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (match pl_deref a5 with
  | #is_CONS as c -> let h122 = head_of_CONS c and t123 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv3 h122) in if s <> 1 then s else (rv5 := t123; 1)
  | `V _ as v -> (rv5 := plFreshVar (); Jit.bind_checked (v :> plTerm) (Jit.cons !rv3 !rv5))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    let s = (rv8 := a8; 1) in if s <> 1 then s else
    let s = (rv9 := a9; 1) in if s <> 1 then s else
    let s = (rv10 := a10; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v10 = !rv10 in let v14 = plFreshVar () in let v11 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v18 = plFreshVar () in let v16 = plFreshVar () in let v19 = plFreshVar () in let v20 = plFreshVar () in 
    (let kk121 = (fun alt ->
      plUnify v9 v20 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v16 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v19 v18 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk119 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k118) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk119 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v0; k120 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v16 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v19 v18 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk119 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k118) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk119 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v0; k120 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk121 alt else plFail alt
 | None -> !r107 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt)) end
  else if st = 0 then plFail alt
  else p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v14 = plFreshVar () in let v11 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v18 = plFreshVar () in let v16 = plFreshVar () in let v19 = plFreshVar () in let v20 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 (Jit.cons v3 v5) (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> plUnify a8 v8 (fun alt -> plUnify a9 v9 (fun alt -> plUnify a10 v10 (fun alt -> flush_wakeups (fun alt -> (let kk121 = (fun alt ->
      plUnify v9 v20 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v16 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v19 v18 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk119 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k118) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk119 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v0; k120 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v16 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v19 v18 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk119 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k118) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk119 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v0; k120 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c < 0 then kk121 alt else plFail alt
 | None -> !r107 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk121 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:structure/1

   %% clause 0:  structure(V0):-my_compound(V0),\+V0=[V2|V1].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 ctx cc alt
  | `Nil _ -> p17_c0 a0 ctx cc alt
  | #is_CONS -> p17_c0 a0 ctx cc alt
  | `Atom s -> p17_c0 a0 ctx cc alt
  | `Int z -> p17_c0 a0 ctx cc alt
  | #is_compound as c -> p17_c0 a0 ctx cc alt
  | _ -> p17_c0 a0 ctx cc alt

(* clause 0:  structure(V0):-my_compound(V0),\+V0=[V2|V1]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p17_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = plFreshVar () in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt125 = alt in let alt = plPushAlt cc alt125 in let cut124 = alt in plUnify v0 (Jit.cons v2 v1) (fun alt -> flush_wakeups (fun _ -> scc_prune alt125; plFail alt125) alt) alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p17_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt125 = alt in let alt = plPushAlt cc alt125 in let cut124 = alt in plUnify v0 (Jit.cons v2 v1) (fun alt -> flush_wakeups (fun _ -> scc_prune alt125; plFail alt125) alt) alt)) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:unify_var/6

   %% clause 0:  unify_var(V0,V1,V2,V2,V3,V4):-((in(V0,V2),in(V1,V2)),V3=V6),(!,V6=V5),V5=[unify(V0,V1,fail)|V4].
   %% clause 1:  unify_var(V0,V1,V2,V3,V4,V5):-((in(V0,V2),\+in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V0,V1)|V6],incl(V1,V2,V3),V6=V5.
   %% clause 2:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V1,V0)|V6],incl(V0,V2,V3),V6=V5.
   %% clause 3:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),\+in(V1,V2)),V4=V9),(!,V9=V8),V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h-1])|V6],(incl(V0,V2,V7),incl(V1,V7,V3)),V6=V5.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p18 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | `Int z -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)
  | _ -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)

(* clause 0:  unify_var(V0,V1,V2,V2,V3,V4):-((in(V0,V2),in(V1,V2)),V3=V6),(!,V6=V5),V5=[unify(V0,V1,fail)|V4]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a3) in if s <> 1 then s else
    let s = (rv3 := a4; 1) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in let v6 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v6 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k126 |]) :> plTerm) v4) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k126 |]) :> plTerm) v4) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p18_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v3 (fun alt -> plUnify a5 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v6 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k126 |]) :> plTerm) v4) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k126 |]) :> plTerm) v4) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unify_var(V0,V1,V2,V3,V4,V5):-((in(V0,V2),\+in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V0,V1)|V6],incl(V1,V2,V3),V6=V5. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt128 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt128 in let cut127 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt128; plFail alt128) alt) alt else plFail alt))) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p18_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt128 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt128 in let cut127 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt128; plFail alt128) alt) alt else plFail alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V1,V0)|V6],incl(V0,V2,V3),V6=V5. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (let alt130 = alt in let alt = plPushAlt (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt130 in let cut129 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt130; plFail alt130) alt) alt else plFail alt)) end
  else if st = 0 then plFail alt
  else p18_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (let alt130 = alt in let alt = plPushAlt (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt130 in let cut129 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt130; plFail alt130) alt) alt else plFail alt))) alt) alt) alt) alt) alt) alt) alt

(* clause 3:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),\+in(V1,V2)),V4=V9),(!,V9=V8),V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h-1])|V6],(incl(V0,V2,V7),incl(V1,V7,V3)),V6=V5. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p18_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
    (let alt138 = alt in let alt = plPushAlt (fun alt ->
      (let alt136 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "move" [| k134; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k133; v1 |]) :> plTerm) (Jit.cons k132 (Jit.cons ((pl_callable "move" [| v1; k131 |]) :> plTerm) v6)))) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "move" [| k134; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k133; v1 |]) :> plTerm) (Jit.cons k132 (Jit.cons ((pl_callable "move" [| v1; k131 |]) :> plTerm) v6)))) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt136 in let cut135 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt136; plFail alt136) alt) alt else plFail alt))) alt138 in let cut137 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt138; plFail alt138) alt) alt else plFail alt)) end
  else if st = 0 then plFail alt
  else p18_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (let alt138 = alt in let alt = plPushAlt (fun alt ->
      (let alt136 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "move" [| k134; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k133; v1 |]) :> plTerm) (Jit.cons k132 (Jit.cons ((pl_callable "move" [| v1; k131 |]) :> plTerm) v6)))) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "move" [| k134; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k133; v1 |]) :> plTerm) (Jit.cons k132 (Jit.cons ((pl_callable "move" [| v1; k131 |]) :> plTerm) v6)))) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt136 in let cut135 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt136; plFail alt136) alt) alt else plFail alt))) alt138 in let cut137 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt138; plFail alt138) alt) alt else plFail alt))) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:cons/1

   %% clause 0:  cons(V0):-nonvar(V0),V0=[V2|V1].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 ctx cc alt
  | `Nil _ -> p19_c0 a0 ctx cc alt
  | #is_CONS -> p19_c0 a0 ctx cc alt
  | `Atom s -> p19_c0 a0 ctx cc alt
  | `Int z -> p19_c0 a0 ctx cc alt
  | #is_compound as c -> p19_c0 a0 ctx cc alt
  | _ -> p19_c0 a0 ctx cc alt

(* clause 0:  cons(V0):-nonvar(V0),V0=[V2|V1]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p19_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = plFreshVar () in let v2 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v0 (Jit.cons v2 v1) cc alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p19_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r7 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v0 (Jit.cons v2 v1) cc alt) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:size_args/5

   %% clause 0:  size_args(V0,V1,V2,V3,V4):-(V0>V1,V3=V5),!,V5=V4.
   %% clause 1:  size_args(V0,V1,V2,V3,V4):-(V0=<V1,V3=V11),(!,V11=V10),(arg(V0,V2,V8),V10=V9),size(V8,V9,V7),(V5isV0+1,V7=V6),size_args(V5,V1,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p20 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Nil _ -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_CONS -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Atom s -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | `Int z -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | #is_compound as c -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)
  | _ -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  size_args(V0,V1,V2,V3,V4):-(V0>V1,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (let kk139 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk139 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk139 alt) alt)) end
  else if st = 0 then plFail alt
  else p20_c0_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk139 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk139 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk139 alt) alt))) alt) alt) alt) alt) alt) alt

(* clause 1:  size_args(V0,V1,V2,V3,V4):-(V0=<V1,V3=V11),(!,V11=V10),(arg(V0,V2,V8),V10=V9),size(V8,V9,V7),(V5isV0+1,V7=V6),size_args(V5,V1,V2,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p20_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
    (let kk143 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk141 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k140) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk141 alt) alt
 | None -> !r64 [| v5; ((pl_callable "+" [| v0; k142 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk141 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk141 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k140) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk141 alt) alt
 | None -> !r64 [| v5; ((pl_callable "+" [| v0; k142 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk141 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk143 alt else plFail alt
 | None -> !r144 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk143 alt) alt)) end
  else if st = 0 then plFail alt
  else p20_c1_slow a0 a1 a2 a3 a4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> flush_wakeups (fun alt -> (let kk143 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk141 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k140) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk141 alt) alt
 | None -> !r64 [| v5; ((pl_callable "+" [| v0; k142 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk141 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk141 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k140) with Jit.Slow -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk141 alt) alt
 | None -> !r64 [| v5; ((pl_callable "+" [| v0; k142 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk141 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk143 alt else plFail alt
 | None -> !r144 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk143 alt) alt))) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unify_writemode/7

   %% clause 0:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(my_compound(V1),V5=V13),(!,V13=V12),V12=[move(V11^h,[V0])|V10],(termtag(V1,V11),V10=V9),unify_block(V3,V1,V7,V2,V8,V4,V9,V6).
   %% clause 1:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(atomic(V1),V5=V8),(!,V8=V7),V7=[move(tatm^V1,[V0])|V6].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Nil _ -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_CONS -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Atom s -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | `Int z -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | #is_compound as c -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)
  | _ -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(my_compound(V1),V5=V13),(!,V13=V12),V12=[move(V11^h,[V0])|V10],(termtag(V1,V11),V10=V9),unify_block(V3,V1,V7,V2,V8,V4,V9,V6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v13 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      plUnify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k145 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      plUnify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k145 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p21_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v13 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      plUnify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k145 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      plUnify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k145 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(atomic(V1),V5=V8),(!,V8=V7),V7=[move(tatm^V1,[V0])|V6]. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p21_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k146; v1 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v6) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k146; v1 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v6) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p21_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k146; v1 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v6) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k146; v1 |]) :> plTerm); (Jit.cons v0 Jit.dummy) |]) :> plTerm) v6) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unify/6

   %% clause 0:  unify(V0,V1,V2,V3,V4,V5):-(\+in(V0,V2),V4=V7),(!,V7=V6),uninit(V0,V1,V2,V3,V6,V5).
   %% clause 1:  unify(V0,V1,V2,V3,V4,V5):-(in(V0,V2),V4=V8),(!,V8=V7),init(V0,V1,V2,V3,nonlast,V6,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p22 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Nil _ -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_CONS -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Atom s -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | `Int z -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | #is_compound as c -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)
  | _ -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  unify(V0,V1,V2,V3,V4,V5):-(\+in(V0,V2),V4=V7),(!,V7=V6),uninit(V0,V1,V2,V3,V6,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in 
    (let alt148 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt148 in let cut147 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt148; plFail alt148) alt) alt else plFail alt)) end
  else if st = 0 then plFail alt
  else p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (let alt148 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt148 in let cut147 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt148; plFail alt148) alt) alt else plFail alt))) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  unify(V0,V1,V2,V3,V4,V5):-(in(V0,V2),V4=V8),(!,V8=V7),init(V0,V1,V2,V3,nonlast,V6,V7,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p22_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k150) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k150) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k150) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k150) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:block/8

   %% clause 0:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(structure(V0),V6=V18),(!,V18=V17),V17=[move(tatm^(V16/V8),[h+V1])|V15],((functor(V0,V16,V8),V9isV1+V8+1,V13isV1+1),V15=V14),make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12),block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7).
   %% clause 1:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(cons(V0),V6=V14),(!,V14=V13),(V8isV1+2,V13=V12),make_slots(1,2,V0,V1,V9,V3,V10,V12,V11),block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7).
   %% clause 2:  block(V0,V1,V1,V2,V2,[],V3,V4):-(atomic(V0),V3=V5),!,V5=V4.
   %% clause 3:  block(V0,V1,V1,V2,V2,[],V3,V4):-(var(V0),V3=V5),!,V5=V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p23 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)
  | `Int z -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)
  | _ -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(structure(V0),V6=V18),(!,V18=V17),V17=[move(tatm^(V16/V8),[h+V1])|V15],((functor(V0,V16,V8),V9isV1+V8+1,V13isV1+1),V15=V14),make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12),block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v18 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v18 v17 (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k161; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k162; v1 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v15) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v16; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk159 = (fun alt ->
      (let kk156 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k154) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k152) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k155) with Jit.Slow -> None) with
 | Some z -> plUnify v13 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk156 alt) alt
 | None -> !r64 [| v13; ((pl_callable "+" [| v1; k157 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk156 alt) alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k158) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk159 alt) alt
 | None -> !r64 [| v9; ((pl_callable "+" [| ((pl_callable "+" [| v1; v8 |]) :> plTerm); k160 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk159 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v18 v17 (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k161; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k162; v1 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v15) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v16; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk159 = (fun alt ->
      (let kk156 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k154) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k152) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k155) with Jit.Slow -> None) with
 | Some z -> plUnify v13 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk156 alt) alt
 | None -> !r64 [| v13; ((pl_callable "+" [| v1; k157 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk156 alt) alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k158) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk159 alt) alt
 | None -> !r64 [| v9; ((pl_callable "+" [| ((pl_callable "+" [| v1; v8 |]) :> plTerm); k160 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk159 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v18 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v18 v17 (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k161; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k162; v1 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v15) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v16; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk159 = (fun alt ->
      (let kk156 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k154) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k152) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k155) with Jit.Slow -> None) with
 | Some z -> plUnify v13 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk156 alt) alt
 | None -> !r64 [| v13; ((pl_callable "+" [| v1; k157 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk156 alt) alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k158) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk159 alt) alt
 | None -> !r64 [| v9; ((pl_callable "+" [| ((pl_callable "+" [| v1; v8 |]) :> plTerm); k160 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk159 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v18 v17 (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k161; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k162; v1 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v15) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v16; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk159 = (fun alt ->
      (let kk156 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k154) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k152) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k155) with Jit.Slow -> None) with
 | Some z -> plUnify v13 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk156 alt) alt
 | None -> !r64 [| v13; ((pl_callable "+" [| v1; k157 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk156 alt) alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k158) with Jit.Slow -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk159 alt) alt
 | None -> !r64 [| v9; ((pl_callable "+" [| ((pl_callable "+" [| v1; v8 |]) :> plTerm); k160 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk159 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(cons(V0),V6=V14),(!,V14=V13),(V8isV1+2,V13=V12),make_slots(1,2,V0,V1,V9,V3,V10,V12,V11),block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v8 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v14 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (let kk172 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k169) (k170) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k165) (k166) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k171) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk172 alt) alt
 | None -> !r64 [| v8; ((pl_callable "+" [| v1; k173 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk172 alt) alt))) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (let kk172 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k169) (k170) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k165) (k166) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k171) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk172 alt) alt
 | None -> !r64 [| v8; ((pl_callable "+" [| v1; k173 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk172 alt) alt))) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v8 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v14 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (let kk172 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k169) (k170) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k165) (k166) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k171) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk172 alt) alt
 | None -> !r64 [| v8; ((pl_callable "+" [| v1; k173 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk172 alt) alt))) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (let kk172 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k169) (k170) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k165) (k166) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k171) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk172 alt) alt
 | None -> !r64 [| v8; ((pl_callable "+" [| v1; k173 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk172 alt) alt))) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 2:  block(V0,V1,V1,V2,V2,[],V3,V4):-(atomic(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a4) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv3 := a6; 1) in if s <> 1 then s else
    let s = (rv4 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 Jit.dummy (fun alt -> plUnify a6 v3 (fun alt -> plUnify a7 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 3:  block(V0,V1,V1,V2,V2,[],V3,V4):-(var(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv1 a2) in if s <> 1 then s else
    let s = (rv2 := a3; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv2 a4) in if s <> 1 then s else
    let s = (match pl_deref a5 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv3 := a6; 1) in if s <> 1 then s else
    let s = (rv4 := a7; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 v2 (fun alt -> plUnify a4 v2 (fun alt -> plUnify a5 Jit.dummy (fun alt -> plUnify a6 v3 (fun alt -> plUnify a7 v4 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:make_slots/9

   %% clause 0:  make_slots(V0,V1,V2,V3,[],V4,V4,V5,V6):-(V0>V1,V5=V7),!,V7=V6.
   %% clause 1:  make_slots(V0,V1,V2,V3,[V5|V4],V6,V7,V8,V9):-(V0=<V1,V8=V21),(!,V21=V20),(arg(V0,V2,V18),V20=V19),init_var(V18,V3,V6,V19,V17),((incl(V18,V6,V12),make_word(V18,V5,V15)),V17=V16),V16=[move(V15,[h+V3])|V14],((V11isV3+1,V10isV0+1),V14=V13),make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | `Nil _ -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | #is_CONS -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | `Atom s -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | `Int z -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | #is_compound as c -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)
  | _ -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  make_slots(V0,V1,V2,V3,[],V4,V4,V5,V6):-(V0>V1,V5=V7),!,V7=V6. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv4 := a5; 1) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv4 a6) in if s <> 1 then s else
    let s = (rv5 := a7; 1) in if s <> 1 then s else
    let s = (rv6 := a8; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = plFreshVar () in 
    (let kk174 = (fun alt ->
      plUnify v5 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk174 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk174 alt) alt)) end
  else if st = 0 then plFail alt
  else p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 Jit.dummy (fun alt -> plUnify a5 v4 (fun alt -> plUnify a6 v4 (fun alt -> plUnify a7 v5 (fun alt -> plUnify a8 v6 (fun alt -> flush_wakeups (fun alt -> (let kk174 = (fun alt ->
      plUnify v5 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c > 0 then kk174 alt else plFail alt
 | None -> !r96 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk174 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  make_slots(V0,V1,V2,V3,[V5|V4],V6,V7,V8,V9):-(V0=<V1,V8=V21),(!,V21=V20),(arg(V0,V2,V18),V20=V19),init_var(V18,V3,V6,V19,V17),((incl(V18,V6,V12),make_word(V18,V5,V15)),V17=V16),V16=[move(V15,[h+V3])|V14],((V11isV3+1,V10isV0+1),V14=V13),make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (match pl_deref a4 with
  | #is_CONS as c -> let h183 = head_of_CONS c and t184 = tail_of_CONS c in
                     let s = (rv5 := h183; 1) in if s <> 1 then s else (rv4 := t184; 1)
  | `V _ as v -> (rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv5 !rv4); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv6 := a5; 1) in if s <> 1 then s else
    let s = (rv7 := a6; 1) in if s <> 1 then s else
    let s = (rv8 := a7; 1) in if s <> 1 then s else
    let s = (rv9 := a8; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v5 = !rv5 in let v4 = !rv4 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v13 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v14 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v20 = plFreshVar () in let v21 = plFreshVar () in 
    (let kk182 = (fun alt ->
      plUnify v8 v21 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v21 v20 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v18 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 v16 (fun alt -> flush_wakeups (fun alt ->
      plUnify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k181; v3 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk179 = (fun alt ->
      (let kk176 = (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k175) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk176 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k177 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk176 alt) alt))) in (match (try Some (Z.add (Jit.int_of v3) k178) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk179 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v3; k180 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk179 alt) alt))) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v21 v20 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v18 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 v16 (fun alt -> flush_wakeups (fun alt ->
      plUnify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k181; v3 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk179 = (fun alt ->
      (let kk176 = (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k175) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk176 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k177 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk176 alt) alt))) in (match (try Some (Z.add (Jit.int_of v3) k178) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk179 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v3; k180 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk179 alt) alt))) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk182 alt else plFail alt
 | None -> !r144 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk182 alt) alt)) end
  else if st = 0 then plFail alt
  else p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v14 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v20 = plFreshVar () in let v21 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 (Jit.cons v5 v4) (fun alt -> plUnify a5 v6 (fun alt -> plUnify a6 v7 (fun alt -> plUnify a7 v8 (fun alt -> plUnify a8 v9 (fun alt -> flush_wakeups (fun alt -> (let kk182 = (fun alt ->
      plUnify v8 v21 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v21 v20 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v18 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 v16 (fun alt -> flush_wakeups (fun alt ->
      plUnify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k181; v3 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk179 = (fun alt ->
      (let kk176 = (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k175) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk176 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k177 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk176 alt) alt))) in (match (try Some (Z.add (Jit.int_of v3) k178) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk179 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v3; k180 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk179 alt) alt))) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v21 v20 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v2; v18 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 v16 (fun alt -> flush_wakeups (fun alt ->
      plUnify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k181; v3 |]) :> plTerm) Jit.dummy) |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk179 = (fun alt ->
      (let kk176 = (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k175) with Jit.Slow -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk176 alt) alt
 | None -> !r64 [| v10; ((pl_callable "+" [| v0; k177 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk176 alt) alt))) in (match (try Some (Z.add (Jit.int_of v3) k178) with Jit.Slow -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk179 alt) alt
 | None -> !r64 [| v11; ((pl_callable "+" [| v3; k180 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk179 alt) alt))) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Slow -> None) with
 | Some c -> if c <= 0 then kk182 alt else plFail alt
 | None -> !r144 [| v0; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk182 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:unify_arg/10

   %% clause 0:  unify_arg(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V8=[move([V5+V15],V10)|V14],((V15isV0+V4,incl(V10,V2,V12),arg(V0,V1,V11)),V14=V13),init(V10,V11,V12,V3,V6,V7,V13,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p25 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | `Nil _ -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | #is_CONS -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | `Atom s -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | `Int z -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | #is_compound as c -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
  | _ -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt

(* clause 0:  unify_arg(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V8=[move([V5+V15],V10)|V14],((V15isV0+V4,incl(V10,V2,V12),arg(V0,V1,V11)),V14=V13),init(V10,V11,V12,V3,V6,V7,V13,V9). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (rv3 := a3; 1) in if s <> 1 then s else
    let s = (rv4 := a4; 1) in if s <> 1 then s else
    let s = (rv5 := a5; 1) in if s <> 1 then s else
    let s = (rv6 := a6; 1) in if s <> 1 then s else
    let s = (rv7 := a7; 1) in if s <> 1 then s else
    let s = (rv8 := a8; 1) in if s <> 1 then s else
    let s = (rv9 := a9; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v13 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in let v15 = plFreshVar () in 
    plUnify v8 (Jit.cons ((pl_callable "move" [| (Jit.cons ((pl_callable "+" [| v5; v15 |]) :> plTerm) Jit.dummy); v10 |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk185 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v10) (v2) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v1; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v10) (v11) (v12) (v3) (v6) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v15 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk185 alt) alt
 | None -> !r64 [| v15; ((pl_callable "+" [| v0; v4 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk185 alt) alt))) alt) alt end
  else if st = 0 then plFail alt
  else p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v13 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in let v15 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 v3 (fun alt -> plUnify a4 v4 (fun alt -> plUnify a5 v5 (fun alt -> plUnify a6 v6 (fun alt -> plUnify a7 v7 (fun alt -> plUnify a8 v8 (fun alt -> plUnify a9 v9 (fun alt -> flush_wakeups (fun alt -> plUnify v8 (Jit.cons ((pl_callable "move" [| (Jit.cons ((pl_callable "+" [| v5; v15 |]) :> plTerm) Jit.dummy); v10 |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk185 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v10) (v2) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r113 [| v0; v1; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v10) (v11) (v12) (v3) (v6) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v15 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk185 alt) alt
 | None -> !r64 [| v15; ((pl_callable "+" [| v0; v4 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk185 alt) alt))) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:add/3

   %% clause 0:  add(V0,V1,V2):-V2isV1+V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p26 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p26_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p26_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p26_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p26_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p26_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p26_c0 a0 a1 a2 ctx cc alt
  | _ -> p26_c0 a0 a1 a2 ctx cc alt

(* clause 0:  add(V0,V1,V2):-V2isV1+V0. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p26_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r64 [| v2; ((pl_callable "+" [| v1; v0 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt) end
  else if st = 0 then plFail alt
  else p26_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v0)) with Jit.Slow -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r64 [| v2; ((pl_callable "+" [| v1; v0 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt)) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p27 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p27_c0 a0 ctx cc alt
  | `Nil _ -> p27_c0 a0 ctx cc alt
  | #is_CONS -> p27_c0 a0 ctx cc alt
  | `Atom s -> p27_c0 a0 ctx cc alt
  | `Int z -> p27_c0 a0 ctx cc alt
  | #is_compound as c -> p27_c0 a0 ctx cc alt
  | _ -> p27_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p27_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p27_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:size/3

   %% clause 0:  size(V0,V1,V2):-(structure(V0),V1=V9),(!,V9=V7),(functor(V0,V8,V3),V7=V6),add(1,V6,V5),add(V3,V5,V4),size_args(1,V3,V0,V4,V2).
   %% clause 1:  size(V0,V1,V2):-(cons(V0),V1=V5),(!,V5=V4),add(2,V4,V3),size_args(1,2,V0,V3,V2).
   %% clause 2:  size(V0,V1,V2):-(atomic(V0),V1=V3),!,V3=V2.
   %% clause 3:  size(V0,V1,V2):-(var(V0),V1=V3),!,V3=V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p28 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Atom s -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | `Int z -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | _ -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)

(* clause 0:  size(V0,V1,V2):-(structure(V0),V1=V9),(!,V9=V7),(functor(V0,V8,V3),V7=V6),add(1,V6,V5),add(V3,V5,V4),size_args(1,V3,V0,V4,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p28_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v3 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v8; v3 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k189) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k187) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v8; v3 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k189) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k187) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p28_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v3 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v8; v3 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k189) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k187) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0; v8; v3 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k189) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k187) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 1:  size(V0,V1,V2):-(cons(V0),V1=V5),(!,V5=V4),add(2,V4,V3),size_args(1,2,V0,V3,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p28_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k195) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k192) (k193) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k195) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k192) (k193) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p28_c1_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k195) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k192) (k193) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k195) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k192) (k193) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 2:  size(V0,V1,V2):-(atomic(V0),V1=V3),!,V3=V2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p28_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c2_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v3 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v2 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v2 cc alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p28_c2_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v3 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v2 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v2 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

(* clause 3:  size(V0,V1,V2):-(var(V0),V1=V3),!,V3=V2. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p28_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c3_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v3 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v2 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v2 cc alt), cp)))) alt) alt) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p28_c3_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then !r8 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v3 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v2 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v2 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt

let () = Jit.register "4d8e3822e957da659c70cf15deab2145" (fun () ->
  Jit.install "user" "in_2" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "init" 8 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install "user" "in" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "incl" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "termtag" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "incl_3" 5 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "my_compound" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install "user" "make_word" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "init_var" 5 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "unify_block" 8 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install "user" "uninit" 6 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "unify_readmode" 7 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install "user" "unify_args" 10 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install "user" "u" 4 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "incl_2" 3 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "block_args" 11 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install "user" "structure" 1 (fun args ctx cc alt -> p17 args.(0) ctx cc alt);
  Jit.install "user" "unify_var" 6 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "cons" 1 (fun args ctx cc alt -> p19 args.(0) ctx cc alt);
  Jit.install "user" "size_args" 5 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install "user" "unify_writemode" 7 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install "user" "unify" 6 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install "user" "block" 8 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install "user" "make_slots" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install "user" "unify_arg" 10 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install "user" "add" 3 (fun args ctx cc alt -> p26 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p27 args.(0) ctx cc alt);
  Jit.install "user" "size" 3 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) ctx cc alt);
  ())
