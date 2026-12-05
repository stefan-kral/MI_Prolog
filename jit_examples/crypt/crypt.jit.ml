[@@@warning "-a"]
open MI_Pl
let m1 = Jit.module_ "user"
let k2 : plTerm = (plIntTerm (0))
let k3 : plTerm = (plIntTerm (0))
let k36 : plTerm = (plIntTerm (10))
let r37 = Jit.find_ref "user" "is" 2
let k38 : plTerm = (plIntTerm (10))
let k43 : plTerm = (plIntTerm (10))
let k44 : plTerm = (plIntTerm (10))
let k50 : plTerm = (plIntTerm (2))
let k51 : plTerm = (plIntTerm (2))
let k52 : plTerm = (plIntTerm (4))
let k53 : plTerm = (plIntTerm (4))
let k54 : plTerm = (plIntTerm (6))
let k55 : plTerm = (plIntTerm (6))
let k56 : plTerm = (plIntTerm (8))
let k57 : plTerm = (plIntTerm (8))
let k58 : Z.t = (Z.of_string "8")
let k59 : Z.t = (Z.of_string "6")
let k60 : Z.t = (Z.of_string "4")
let k61 : Z.t = (Z.of_string "2")
let k62 : plTerm = (plIntTerm (1))
let k63 : plTerm = (plIntTerm (1))
let k64 : plTerm = (plIntTerm (3))
let k65 : plTerm = (plIntTerm (3))
let k66 : plTerm = (plIntTerm (5))
let k67 : plTerm = (plIntTerm (5))
let k68 : plTerm = (plIntTerm (7))
let k69 : plTerm = (plIntTerm (7))
let k70 : plTerm = (plIntTerm (9))
let k71 : plTerm = (plIntTerm (9))
let k72 : Z.t = (Z.of_string "9")
let k73 : Z.t = (Z.of_string "7")
let k74 : Z.t = (Z.of_string "5")
let k75 : Z.t = (Z.of_string "3")
let k76 : Z.t = (Z.of_string "1")
let k77 : plTerm = (plIntTerm (0))
let k78 : plTerm = (plIntTerm (0))
let k79 : plTerm = (plIntTerm (2))
let k80 : plTerm = (plIntTerm (2))
let k81 : plTerm = (plIntTerm (4))
let k82 : plTerm = (plIntTerm (4))
let k83 : plTerm = (plIntTerm (6))
let k84 : plTerm = (plIntTerm (6))
let k85 : plTerm = (plIntTerm (8))
let k86 : plTerm = (plIntTerm (8))
let k87 : Z.t = (Z.of_string "8")
let k88 : Z.t = (Z.of_string "6")
let k89 : Z.t = (Z.of_string "4")
let k90 : Z.t = (Z.of_string "2")
let k91 : Z.t = (Z.of_string "0")
let k94 : plTerm = (plIntTerm (0))
let k95 : plTerm = (plIntTerm (0))
let k96 : plTerm = (plIntTerm (0))
let k97 : plTerm = (plIntTerm (0))
let k98 : plTerm = (plIntTerm (0))
let k99 : plTerm = (plIntTerm (0))
let k100 : plTerm = (plIntTerm (0))
let k101 : plTerm = (plIntTerm (10))
let k102 : plTerm = (plIntTerm (10))
let k110 : plTerm = (plIntTerm (0))
let k111 : plTerm = (plIntTerm (0))
let k112 : plTerm = (plIntTerm (0))
let k113 : plTerm = (plIntTerm (0))
let k114 : plTerm = (plIntTerm (10))
let k115 : plTerm = (plIntTerm (10))
let k121 : plTerm = (plIntTerm (10))
let k122 : plTerm = (plIntTerm (10))

let rec jit_dummy () = ()

(* ==========================================================================
   user:crypt/1

   %% clause 0:  crypt([V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14]):-odd(V15),even(V0),even(V1),even(V3),mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]),lefteven(V4),odd(V5),even(V6),even(V7),zero(V18),lefteven(V2),mult([V1,V0,V15],V2,[V10,V9,V8|V17]),lefteven(V8),odd(V9),even(V10),zero(V17),sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]),odd(V11),odd(V12),even(V13),even(V14),zero(V16).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p0 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 ctx cc alt
  | `Nil _ -> plFail alt
  | #is_CONS -> p0_c0 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  crypt([V15,V0,V1,V2,V3,V4,V5,V6,V7,V8,V9,V10,V11,V12,V13,V14]):-odd(V15),even(V0),even(V1),even(V3),mult([V1,V0,V15],V3,[V7,V6,V5,V4|V18]),lefteven(V4),odd(V5),even(V6),even(V7),zero(V18),lefteven(V2),mult([V1,V0,V15],V2,[V10,V9,V8|V17]),lefteven(V8),odd(V9),even(V10),zero(V17),sum2([V7,V6,V5,V4],[0,V10,V9,V8],[V14,V13,V12,V11|V16]),odd(V11),odd(V12),even(V13),even(V14),zero(V16). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p0_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 ctx cc alt | [] ->
  let rv15 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv7 = ref Jit.dummy in let rv8 = ref Jit.dummy in let rv9 = ref Jit.dummy in let rv10 = ref Jit.dummy in let rv11 = ref Jit.dummy in let rv12 = ref Jit.dummy in let rv13 = ref Jit.dummy in let rv14 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h4 = head_of_CONS c and t5 = tail_of_CONS c in
                     let s = (rv15 := h4; 1) in if s <> 1 then s else (match pl_deref t5 with
  | #is_CONS as c -> let h6 = head_of_CONS c and t7 = tail_of_CONS c in
                     let s = (rv0 := h6; 1) in if s <> 1 then s else (match pl_deref t7 with
  | #is_CONS as c -> let h8 = head_of_CONS c and t9 = tail_of_CONS c in
                     let s = (rv1 := h8; 1) in if s <> 1 then s else (match pl_deref t9 with
  | #is_CONS as c -> let h10 = head_of_CONS c and t11 = tail_of_CONS c in
                     let s = (rv2 := h10; 1) in if s <> 1 then s else (match pl_deref t11 with
  | #is_CONS as c -> let h12 = head_of_CONS c and t13 = tail_of_CONS c in
                     let s = (rv3 := h12; 1) in if s <> 1 then s else (match pl_deref t13 with
  | #is_CONS as c -> let h14 = head_of_CONS c and t15 = tail_of_CONS c in
                     let s = (rv4 := h14; 1) in if s <> 1 then s else (match pl_deref t15 with
  | #is_CONS as c -> let h16 = head_of_CONS c and t17 = tail_of_CONS c in
                     let s = (rv5 := h16; 1) in if s <> 1 then s else (match pl_deref t17 with
  | #is_CONS as c -> let h18 = head_of_CONS c and t19 = tail_of_CONS c in
                     let s = (rv6 := h18; 1) in if s <> 1 then s else (match pl_deref t19 with
  | #is_CONS as c -> let h20 = head_of_CONS c and t21 = tail_of_CONS c in
                     let s = (rv7 := h20; 1) in if s <> 1 then s else (match pl_deref t21 with
  | #is_CONS as c -> let h22 = head_of_CONS c and t23 = tail_of_CONS c in
                     let s = (rv8 := h22; 1) in if s <> 1 then s else (match pl_deref t23 with
  | #is_CONS as c -> let h24 = head_of_CONS c and t25 = tail_of_CONS c in
                     let s = (rv9 := h24; 1) in if s <> 1 then s else (match pl_deref t25 with
  | #is_CONS as c -> let h26 = head_of_CONS c and t27 = tail_of_CONS c in
                     let s = (rv10 := h26; 1) in if s <> 1 then s else (match pl_deref t27 with
  | #is_CONS as c -> let h28 = head_of_CONS c and t29 = tail_of_CONS c in
                     let s = (rv11 := h28; 1) in if s <> 1 then s else (match pl_deref t29 with
  | #is_CONS as c -> let h30 = head_of_CONS c and t31 = tail_of_CONS c in
                     let s = (rv12 := h30; 1) in if s <> 1 then s else (match pl_deref t31 with
  | #is_CONS as c -> let h32 = head_of_CONS c and t33 = tail_of_CONS c in
                     let s = (rv13 := h32; 1) in if s <> 1 then s else (match pl_deref t33 with
  | #is_CONS as c -> let h34 = head_of_CONS c and t35 = tail_of_CONS c in
                     let s = (rv14 := h34; 1) in if s <> 1 then s else (match pl_deref t35 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (rv14 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv14 Jit.dummy); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 (Jit.cons !rv4 (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 (Jit.cons !rv3 (Jit.cons !rv4 (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))))))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 (Jit.cons !rv2 (Jit.cons !rv3 (Jit.cons !rv4 (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))))))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv0 (Jit.cons !rv1 (Jit.cons !rv2 (Jit.cons !rv3 (Jit.cons !rv4 (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy))))))))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv14 := plFreshVar (); rv13 := plFreshVar (); rv12 := plFreshVar (); rv11 := plFreshVar (); rv10 := plFreshVar (); rv9 := plFreshVar (); rv8 := plFreshVar (); rv7 := plFreshVar (); rv6 := plFreshVar (); rv5 := plFreshVar (); rv4 := plFreshVar (); rv3 := plFreshVar (); rv2 := plFreshVar (); rv1 := plFreshVar (); rv0 := plFreshVar (); rv15 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv15 (Jit.cons !rv0 (Jit.cons !rv1 (Jit.cons !rv2 (Jit.cons !rv3 (Jit.cons !rv4 (Jit.cons !rv5 (Jit.cons !rv6 (Jit.cons !rv7 (Jit.cons !rv8 (Jit.cons !rv9 (Jit.cons !rv10 (Jit.cons !rv11 (Jit.cons !rv12 (Jit.cons !rv13 (Jit.cons !rv14 Jit.dummy)))))))))))))))); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v15 = !rv15 in let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in let v3 = !rv3 in let v4 = !rv4 in let v5 = !rv5 in let v6 = !rv6 in let v7 = !rv7 in let v8 = !rv8 in let v9 = !rv9 in let v10 = !rv10 in let v11 = !rv11 in let v12 = !rv12 in let v13 = !rv13 in let v14 = !rv14 in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.dummy)))) (v3) ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 v18))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.dummy)))) (v2) ((Jit.cons v10 (Jit.cons v9 (Jit.cons v8 v17)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 Jit.dummy))))) ((Jit.cons k3 (Jit.cons v10 (Jit.cons v9 (Jit.cons v8 Jit.dummy))))) ((Jit.cons v14 (Jit.cons v13 (Jit.cons v12 (Jit.cons v11 v16))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt) end
  else if st = 0 then plFail alt
  else p0_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 (ctx:pl_context) cc alt =
  let v15 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in 
  plUnify a0 (Jit.cons v15 (Jit.cons v0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v3 (Jit.cons v4 (Jit.cons v5 (Jit.cons v6 (Jit.cons v7 (Jit.cons v8 (Jit.cons v9 (Jit.cons v10 (Jit.cons v11 (Jit.cons v12 (Jit.cons v13 (Jit.cons v14 Jit.dummy)))))))))))))))) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v15) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.dummy)))) (v3) ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 v18))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v18) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 ((Jit.cons v1 (Jit.cons v0 (Jit.cons v15 Jit.dummy)))) (v2) ((Jit.cons v10 (Jit.cons v9 (Jit.cons v8 v17)))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v10) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v17) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v7 (Jit.cons v6 (Jit.cons v5 (Jit.cons v4 Jit.dummy))))) ((Jit.cons k3 (Jit.cons v10 (Jit.cons v9 (Jit.cons v8 Jit.dummy))))) ((Jit.cons v14 (Jit.cons v13 (Jit.cons v12 (Jit.cons v11 v16))))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v11) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v12) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v13) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v14) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v16) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt

(* ==========================================================================
   user:mult/4

   %% clause 0:  mult([],V0,V1,[V3,V2]):-V3isV1mod 10,V2isV1//10.
   %% clause 1:  mult([V1|V0],V2,V3,[V5|V4]):-V7isV1*V2+V3,V5isV7mod 10,V6isV7//10,mult(V0,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p1_c1 a0 a1 a2 a3 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  mult([],V0,V1,[V3,V2]):-V3isV1mod 10,V2isV1//10. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (rv1 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h39 = head_of_CONS c and t40 = tail_of_CONS c in
                     let s = (rv3 := h39; 1) in if s <> 1 then s else (match pl_deref t40 with
  | #is_CONS as c -> let h41 = head_of_CONS c and t42 = tail_of_CONS c in
                     let s = (rv2 := h41; 1) in if s <> 1 then s else (match pl_deref t42 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (rv2 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv2 Jit.dummy); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 (Jit.cons !rv2 Jit.dummy)); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v3 = !rv3 in let v2 = !rv2 in 
    !r37 [| v3; ((pl_callable "mod" [| v1; k38 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v2; ((pl_callable "//" [| v1; k36 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt) alt end
  else if st = 0 then plFail alt
  else p1_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 v1 (fun alt -> plUnify a3 (Jit.cons v3 (Jit.cons v2 Jit.dummy)) (fun alt -> flush_wakeups (fun alt -> !r37 [| v3; ((pl_callable "mod" [| v1; k38 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v2; ((pl_callable "//" [| v1; k36 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt) alt) alt) alt) alt) alt) alt) alt

(* clause 1:  mult([V1|V0],V2,V3,[V5|V4]):-V7isV1*V2+V3,V5isV7mod 10,V6isV7//10,mult(V0,V2,V6,V4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p1_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv5 = ref Jit.dummy in let rv4 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h46 = head_of_CONS c and t47 = tail_of_CONS c in
                     let s = (rv1 := h46; 1) in if s <> 1 then s else (rv0 := t47; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a1; 1) in if s <> 1 then s else
    let s = (rv3 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h48 = head_of_CONS c and t49 = tail_of_CONS c in
                     let s = (rv5 := h48; 1) in if s <> 1 then s else (rv4 := t49; 1)
  | `V _ as v -> (rv4 := plFreshVar (); rv5 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv5 !rv4); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v3 = !rv3 in let v5 = !rv5 in let v4 = !rv4 in let v6 = plFreshVar () in let v7 = plFreshVar () in 
    (let kk45 = (fun alt ->
      !r37 [| v5; ((pl_callable "mod" [| v7; k44 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v6; ((pl_callable "//" [| v7; k43 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Z.mul (Jit.int_of v1) (Jit.int_of v2)) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk45 alt) alt
 | None -> !r37 [| v7; ((pl_callable "+" [| ((pl_callable "*" [| v1; v2 |]) :> plTerm); v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk45 alt) alt)) end
  else if st = 0 then plFail alt
  else p1_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 v2 (fun alt -> plUnify a2 v3 (fun alt -> plUnify a3 (Jit.cons v5 v4) (fun alt -> flush_wakeups (fun alt -> (let kk45 = (fun alt ->
      !r37 [| v5; ((pl_callable "mod" [| v7; k44 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v6; ((pl_callable "//" [| v7; k43 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v2) (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Z.mul (Jit.int_of v1) (Jit.int_of v2)) (Jit.int_of v3)) with Jit.Slow -> None) with
 | Some z -> plUnify v7 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk45 alt) alt
 | None -> !r37 [| v7; ((pl_callable "+" [| ((pl_callable "*" [| v1; v2 |]) :> plTerm); v3 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk45 alt) alt))) alt) alt) alt) alt) alt

(* ==========================================================================
   user:lefteven/1

   %% clause 0:  lefteven(2).
   %% clause 1:  lefteven(4).
   %% clause 2:  lefteven(6).
   %% clause 3:  lefteven(8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p2_c0 a0 ctx cc (plPushAlt (fun alt -> p2_c1 a0 ctx cc (plPushAlt (fun alt -> p2_c2 a0 ctx cc (plPushAlt (fun alt -> p2_c3 a0 ctx cc alt) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k61 then p2_c0 a0 ctx cc alt else if Z.equal z k60 then p2_c1 a0 ctx cc alt else if Z.equal z k59 then p2_c2 a0 ctx cc alt else if Z.equal z k58 then p2_c3 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  lefteven(2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k50; 1 | t -> Jit.atomic_status t k50) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p2_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k51 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  lefteven(4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k52; 1 | t -> Jit.atomic_status t k52) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p2_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k53 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 2:  lefteven(6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k54; 1 | t -> Jit.atomic_status t k54) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p2_c2_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k55 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 3:  lefteven(8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p2_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k56; 1 | t -> Jit.atomic_status t k56) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p2_c3_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k57 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-crypt(V0).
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

(* clause 0:  benchmark(V1,V0):-crypt(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p3_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in 
  let st = (let s = (rv1 := a0; 1) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p3_c0_slow a0 a1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  plUnify a0 v1 (fun alt -> plUnify a1 v0 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt

(* ==========================================================================
   user:odd/1

   %% clause 0:  odd(1).
   %% clause 1:  odd(3).
   %% clause 2:  odd(5).
   %% clause 3:  odd(7).
   %% clause 4:  odd(9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 ctx cc (plPushAlt (fun alt -> p4_c1 a0 ctx cc (plPushAlt (fun alt -> p4_c2 a0 ctx cc (plPushAlt (fun alt -> p4_c3 a0 ctx cc (plPushAlt (fun alt -> p4_c4 a0 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k76 then p4_c0 a0 ctx cc alt else if Z.equal z k75 then p4_c1 a0 ctx cc alt else if Z.equal z k74 then p4_c2 a0 ctx cc alt else if Z.equal z k73 then p4_c3 a0 ctx cc alt else if Z.equal z k72 then p4_c4 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  odd(1). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k62; 1 | t -> Jit.atomic_status t k62) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k63 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  odd(3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k64; 1 | t -> Jit.atomic_status t k64) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k65 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 2:  odd(5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k66; 1 | t -> Jit.atomic_status t k66) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c2_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k67 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 3:  odd(7). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k68; 1 | t -> Jit.atomic_status t k68) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c3_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k69 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 4:  odd(9). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p4_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k70; 1 | t -> Jit.atomic_status t k70) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p4_c4_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k71 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:even/1

   %% clause 0:  even(0).
   %% clause 1:  even(2).
   %% clause 2:  even(4).
   %% clause 3:  even(6).
   %% clause 4:  even(8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 ctx cc (plPushAlt (fun alt -> p5_c1 a0 ctx cc (plPushAlt (fun alt -> p5_c2 a0 ctx cc (plPushAlt (fun alt -> p5_c3 a0 ctx cc (plPushAlt (fun alt -> p5_c4 a0 ctx cc alt) alt)) alt)) alt)) alt)
  | `Nil _ -> plFail alt
  | #is_CONS -> plFail alt
  | `Atom s -> plFail alt
  | `Int z -> if Z.equal z k91 then p5_c0 a0 ctx cc alt else if Z.equal z k90 then p5_c1 a0 ctx cc alt else if Z.equal z k89 then p5_c2 a0 ctx cc alt else if Z.equal z k88 then p5_c3 a0 ctx cc alt else if Z.equal z k87 then p5_c4 a0 ctx cc alt else plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  even(0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k77; 1 | t -> Jit.atomic_status t k77) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k78 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  even(2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k79; 1 | t -> Jit.atomic_status t k79) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k80 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 2:  even(4). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c2 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k81; 1 | t -> Jit.atomic_status t k81) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c2_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k82 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 3:  even(6). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c3 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c3_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k83; 1 | t -> Jit.atomic_status t k83) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c3_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c3_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k84 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 4:  even(8). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p5_c4 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c4_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) k85; 1 | t -> Jit.atomic_status t k85) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p5_c4_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c4_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 k86 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:zero/1

   %% clause 0:  zero([]).
   %% clause 1:  zero([0|V0]):-zero(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 ctx cc (plPushAlt (fun alt -> p6_c1 a0 ctx cc alt) alt)
  | `Nil _ -> p6_c0 a0 ctx cc alt
  | #is_CONS -> p6_c1 a0 ctx cc alt
  | `Atom s -> plFail alt
  | `Int z -> plFail alt
  | #is_compound as c -> plFail alt
  | _ -> plFail alt

(* clause 0:  zero([]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 ctx cc alt | [] ->
  
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    
    cc alt end
  else if st = 0 then plFail alt
  else p6_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 (ctx:pl_context) cc alt =
  
  plUnify a0 Jit.dummy (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* clause 1:  zero([0|V0]):-zero(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p6_c1 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h92 = head_of_CONS c and t93 = tail_of_CONS c in
                     let s = (match pl_deref h92 with `V _ as v -> Jit.bind_plain (v :> plTerm) k94; 1 | t -> Jit.atomic_status t k94) in if s <> 1 then s else (rv0 := t93; 1)
  | `V _ as v -> (rv0 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons k95 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p6_c1_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 (Jit.cons k96 v0) (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt

(* ==========================================================================
   user:mult/3

   %% clause 0:  mult(V0,V1,V2):-mult(V0,V1,0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p7_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p7_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p7_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p7_c0 a0 a1 a2 ctx cc alt
  | _ -> p7_c0 a0 a1 a2 ctx cc alt

(* clause 0:  mult(V0,V1,V2):-mult(V0,V1,0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (k98) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p7_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (k98) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:sum2/3

   %% clause 0:  sum2(V0,V1,V2):-sum2(V0,V1,0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc alt
  | `Nil _ -> p8_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p8_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> p8_c0 a0 a1 a2 ctx cc alt
  | `Int z -> p8_c0 a0 a1 a2 ctx cc alt
  | #is_compound as c -> p8_c0 a0 a1 a2 ctx cc alt
  | _ -> p8_c0 a0 a1 a2 ctx cc alt

(* clause 0:  sum2(V0,V1,V2):-sum2(V0,V1,0,V2). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in let rv1 = ref Jit.dummy in let rv2 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (rv1 := a1; 1) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in let v1 = !rv1 in let v2 = !rv2 in 
    (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (k100) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt) end
  else if st = 0 then plFail alt
  else p8_c0_slow a0 a1 a2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 v1 (fun alt -> plUnify a2 v2 (fun alt -> flush_wakeups (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (k100) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt

(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 ctx cc alt
  | `Nil _ -> p9_c0 a0 ctx cc alt
  | #is_CONS -> p9_c0 a0 ctx cc alt
  | `Atom s -> p9_c0 a0 ctx cc alt
  | `Int z -> p9_c0 a0 ctx cc alt
  | #is_compound as c -> p9_c0 a0 ctx cc alt
  | _ -> p9_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p9_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p9_c0_slow a0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt

(* ==========================================================================
   user:sum2/4

   %% clause 0:  sum2([V1|V0],[V3|V2],V4,[V6|V5]):-!,V8isV1+V3+V4,V6isV8mod 10,V7isV8//10,sum2(V0,V2,V7,V5).
   %% clause 1:  sum2([],V0,0,V0):-!.
   %% clause 2:  sum2(V0,[],0,V0):-!.
   %% clause 3:  sum2([],[V1|V0],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3).
   %% clause 4:  sum2([V1|V0],[],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3).
   %% clause 5:  sum2([],[],V0,[V0]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p10 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Nil _ -> p10_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c5 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p10_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p10_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)
  | `Atom s -> p10_c2 a0 a1 a2 a3 ctx cc alt
  | `Int z -> p10_c2 a0 a1 a2 a3 ctx cc alt
  | #is_compound as c -> p10_c2 a0 a1 a2 a3 ctx cc alt
  | _ -> p10_c2 a0 a1 a2 a3 ctx cc alt

(* clause 0:  sum2([V1|V0],[V3|V2],V4,[V6|V5]):-!,V8isV1+V3+V4,V6isV8mod 10,V7isV8//10,sum2(V0,V2,V7,V5). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv3 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv6 = ref Jit.dummy in let rv5 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h104 = head_of_CONS c and t105 = tail_of_CONS c in
                     let s = (rv1 := h104; 1) in if s <> 1 then s else (rv0 := t105; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h106 = head_of_CONS c and t107 = tail_of_CONS c in
                     let s = (rv3 := h106; 1) in if s <> 1 then s else (rv2 := t107; 1)
  | `V _ as v -> (rv2 := plFreshVar (); rv3 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv3 !rv2); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv4 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h108 = head_of_CONS c and t109 = tail_of_CONS c in
                     let s = (rv6 := h108; 1) in if s <> 1 then s else (rv5 := t109; 1)
  | `V _ as v -> (rv5 := plFreshVar (); rv6 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv6 !rv5); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v3 = !rv3 in let v2 = !rv2 in let v4 = !rv4 in let v6 = !rv6 in let v5 = !rv5 in let v7 = plFreshVar () in let v8 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk103 = (fun alt ->
      !r37 [| v6; ((pl_callable "mod" [| v8; k102 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v7; ((pl_callable "//" [| v8; k101 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk103 alt) alt
 | None -> !r37 [| v8; ((pl_callable "+" [| ((pl_callable "+" [| v1; v3 |]) :> plTerm); v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk103 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk103 = (fun alt ->
      !r37 [| v6; ((pl_callable "mod" [| v8; k102 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v7; ((pl_callable "//" [| v8; k101 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk103 alt) alt
 | None -> !r37 [| v8; ((pl_callable "+" [| ((pl_callable "+" [| v1; v3 |]) :> plTerm); v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk103 alt) alt))), cp))) end
  else if st = 0 then plFail alt
  else p10_c0_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 (Jit.cons v3 v2) (fun alt -> plUnify a2 v4 (fun alt -> plUnify a3 (Jit.cons v6 v5) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk103 = (fun alt ->
      !r37 [| v6; ((pl_callable "mod" [| v8; k102 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v7; ((pl_callable "//" [| v8; k101 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk103 alt) alt
 | None -> !r37 [| v8; ((pl_callable "+" [| ((pl_callable "+" [| v1; v3 |]) :> plTerm); v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk103 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk103 = (fun alt ->
      !r37 [| v6; ((pl_callable "mod" [| v8; k102 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v7; ((pl_callable "//" [| v8; k101 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v2) (v7) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v3)) (Jit.int_of v4)) with Jit.Slow -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk103 alt) alt
 | None -> !r37 [| v8; ((pl_callable "+" [| ((pl_callable "+" [| v1; v3 |]) :> plTerm); v4 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk103 alt) alt))), cp)))) alt) alt) alt) alt) alt

(* clause 1:  sum2([],V0,0,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a1; 1) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k110; 1 | t -> Jit.atomic_status t k110) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p10_c1_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 v0 (fun alt -> plUnify a2 k111 (fun alt -> plUnify a3 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt

(* clause 2:  sum2(V0,[],0,V0):-!. *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (rv0 := a0; 1) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a2 with `V _ as v -> Jit.bind_plain (v :> plTerm) k112; 1 | t -> Jit.atomic_status t k112) in if s <> 1 then s else
    let s = (Jit.unify_sync !rv0 a3) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp))) end
  else if st = 0 then plFail alt
  else p10_c2_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 v0 (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 k113 (fun alt -> plUnify a3 v0 (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt) alt

(* clause 3:  sum2([],[V1|V0],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with
  | #is_CONS as c -> let h117 = head_of_CONS c and t118 = tail_of_CONS c in
                     let s = (rv1 := h117; 1) in if s <> 1 then s else (rv0 := t118; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h119 = head_of_CONS c and t120 = tail_of_CONS c in
                     let s = (rv4 := h119; 1) in if s <> 1 then s else (rv3 := t120; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 !rv3); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in let v5 = plFreshVar () in let v6 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk116 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k115 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k114 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk116 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk116 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk116 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k115 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k114 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk116 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk116 alt) alt))), cp))) end
  else if st = 0 then plFail alt
  else p10_c3_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 (Jit.cons v1 v0) (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk116 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k115 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k114 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk116 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk116 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk116 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k115 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k114 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk116 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk116 alt) alt))), cp)))) alt) alt) alt) alt) alt

(* clause 4:  sum2([V1|V0],[],V2,[V4|V3]):-!,V6isV1+V2,V5isV6//10,V4isV6mod 10,sum2([],V0,V5,V3). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv1 = ref Jit.dummy in let rv0 = ref Jit.dummy in let rv2 = ref Jit.dummy in let rv4 = ref Jit.dummy in let rv3 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with
  | #is_CONS as c -> let h124 = head_of_CONS c and t125 = tail_of_CONS c in
                     let s = (rv1 := h124; 1) in if s <> 1 then s else (rv0 := t125; 1)
  | `V _ as v -> (rv0 := plFreshVar (); rv1 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv1 !rv0); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv2 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h126 = head_of_CONS c and t127 = tail_of_CONS c in
                     let s = (rv4 := h126; 1) in if s <> 1 then s else (rv3 := t127; 1)
  | `V _ as v -> (rv3 := plFreshVar (); rv4 := plFreshVar (); Jit.bind_plain (v :> plTerm) (Jit.cons !rv4 !rv3); 1)
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v1 = !rv1 in let v0 = !rv0 in let v2 = !rv2 in let v4 = !rv4 in let v3 = !rv3 in let v5 = plFreshVar () in let v6 = plFreshVar () in 
    (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk123 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k122 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k121 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk123 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk123 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k122 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k121 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk123 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt))), cp))) end
  else if st = 0 then plFail alt
  else p10_c4_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  plUnify a0 (Jit.cons v1 v0) (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 v2 (fun alt -> plUnify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk123 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k122 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k121 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk123 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk123 = (fun alt ->
      !r37 [| v5; ((pl_callable "//" [| v6; k122 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      !r37 [| v4; ((pl_callable "mod" [| v6; k121 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (Jit.dummy) (v0) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Slow -> None) with
 | Some z -> plUnify v6 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk123 alt) alt
 | None -> !r37 [| v6; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk123 alt) alt))), cp)))) alt) alt) alt) alt) alt

(* clause 5:  sum2([],[],V0,[V0]). *)
(* fast path: synchronous head unification (1 = ok, 0 = fail, 2 = slow path) *)
and p10_c5 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c5_slow a0 a1 a2 a3 ctx cc alt | [] ->
  let rv0 = ref Jit.dummy in 
  let st = (let s = (match pl_deref a0 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (match pl_deref a1 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy) in if s <> 1 then s else
    let s = (rv0 := a2; 1) in if s <> 1 then s else
    let s = (match pl_deref a3 with
  | #is_CONS as c -> let h128 = head_of_CONS c and t129 = tail_of_CONS c in
                     let s = (Jit.unify_sync !rv0 h128) in if s <> 1 then s else (match pl_deref t129 with `V _ as v -> Jit.bind_plain (v :> plTerm) Jit.dummy; 1 | t -> Jit.atomic_status t Jit.dummy)
  | `V _ as v -> (Jit.bind_checked (v :> plTerm) (Jit.cons !rv0 Jit.dummy))
  | `AV _ | `Mut _ -> 2
  | _ -> 0) in if s <> 1 then s else
    1) in
  if st = 1 then begin
    let v0 = !rv0 in 
    cc alt end
  else if st = 0 then plFail alt
  else p10_c5_slow a0 a1 a2 a3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c5_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  plUnify a0 Jit.dummy (fun alt -> plUnify a1 Jit.dummy (fun alt -> plUnify a2 v0 (fun alt -> plUnify a3 (Jit.cons v0 Jit.dummy) (fun alt -> flush_wakeups (fun alt -> cc alt) alt) alt) alt) alt) alt

let () = Jit.register "991d3241937c29f604b517c015dec2c4" (fun () ->
  Jit.install "user" "crypt" 1 (fun args ctx cc alt -> p0 args.(0) ctx cc alt);
  Jit.install "user" "mult" 4 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install "user" "lefteven" 1 (fun args ctx cc alt -> p2 args.(0) ctx cc alt);
  Jit.install "user" "benchmark" 2 (fun args ctx cc alt -> p3 args.(0) args.(1) ctx cc alt);
  Jit.install "user" "odd" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install "user" "even" 1 (fun args ctx cc alt -> p5 args.(0) ctx cc alt);
  Jit.install "user" "zero" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install "user" "mult" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "sum2" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install "user" "data" 1 (fun args ctx cc alt -> p9 args.(0) ctx cc alt);
  Jit.install "user" "sum2" 4 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  ())
