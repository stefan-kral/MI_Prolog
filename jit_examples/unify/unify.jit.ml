[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* = *)
let k1 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k2 : plTerm = (`Atom "=" : plTerm)
let m3 = Jit.module_ "user"
(* > *)
let k4 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k5 : plTerm = (`Atom ">" : plTerm)
(* fail *)
let k6 : plTerm = (`Atom "fail" : plTerm)
let s8 = Jit.find_semidet "user" "nonvar" 1
let s10 = Jit.find_semidet "user" "var" 1
let r11 = Jit.find_ref "user" "compare" 3
(* tstr *)
let k12 : plTerm = (`Atom "tstr" : plTerm)
(* tstr *)
let k13 : plTerm = (`Atom "tstr" : plTerm)
(* tlst *)
let k14 : plTerm = (`Atom "tlst" : plTerm)
(* tlst *)
let k15 : plTerm = (`Atom "tlst" : plTerm)
let r16 = Jit.find_ref "user" "atomic" 1
(* tatm *)
let k17 : plTerm = (`Atom "tatm" : plTerm)
(* tatm *)
let k18 : plTerm = (`Atom "tatm" : plTerm)
let r19 = Jit.find_ref "user" "var" 1
(* tvar *)
let k20 : plTerm = (`Atom "tvar" : plTerm)
(* tvar *)
let k21 : plTerm = (`Atom "tvar" : plTerm)
(* < *)
let k22 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k27 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k28 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k31 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k32 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k34 : plTerm = (`Atom ">" : plTerm)
let s38 = Jit.find_semidet "user" "atomic" 1
(* h *)
let k42 : plTerm = (`Atom "h" : plTerm)
(* h *)
let k44 : plTerm = (`Atom "h" : plTerm)
(* h *)
let k45 : plTerm = (`Atom "h" : plTerm)
(* h *)
let k46 : plTerm = (`Atom "h" : plTerm)
(* tatm *)
let k50 : plTerm = (`Atom "tatm" : plTerm)
(* tatm *)
let k52 : plTerm = (`Atom "tatm" : plTerm)
(* tatm *)
let k53 : plTerm = (`Atom "tatm" : plTerm)
(* tvar *)
let k54 : plTerm = (`Atom "tvar" : plTerm)
(* h *)
let k55 : plTerm = (`Atom "h" : plTerm)
(* 0 *)
let k61 : plTerm = (plIntTerm 0)
(* 0 *)
let k62 : plTerm = (plIntTerm 0)
(* h *)
let k63 : plTerm = (`Atom "h" : plTerm)
(* last *)
let k64 : plTerm = (`Atom "last" : plTerm)
(* last *)
let k65 : plTerm = (`Atom "last" : plTerm)
(* 0 *)
let k66 : plTerm = (plIntTerm 0)
(* 0 *)
let k67 : plTerm = (plIntTerm 0)
let r69 = Jit.find_ref "user" "is" 2
(* 0 *)
let k70 : plTerm = (plIntTerm 0)
(* 0 *)
let k71 : plTerm = (plIntTerm 0)
(* h *)
let k72 : plTerm = (`Atom "h" : plTerm)
(* nonlast *)
let k73 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k74 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k75 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k76 : plTerm = (`Atom "nonlast" : plTerm)
(* h *)
let k77 : plTerm = (`Atom "h" : plTerm)
(* tatm *)
let k78 : plTerm = (`Atom "tatm" : plTerm)
(* 0 *)
let k81 : plTerm = (plIntTerm 0)
(* 0 *)
let k82 : plTerm = (plIntTerm 0)
(* 1 *)
let k83 : plTerm = (plIntTerm 1)
(* 1 *)
let k84 : plTerm = (plIntTerm 1)
(* 1 *)
let k85 : plTerm = (plIntTerm 1)
(* 0 *)
let k86 : plTerm = (plIntTerm 0)
(* 1 *)
let k87 : plTerm = (plIntTerm 1)
(* 0 *)
let k88 : plTerm = (plIntTerm 0)
let r89 = Jit.find_ref "user" "functor" 3
(* tatm *)
let k90 : plTerm = (`Atom "tatm" : plTerm)
(* fail *)
let k91 : plTerm = (`Atom "fail" : plTerm)
(* 1 *)
let k92 : plTerm = (plIntTerm 1)
(* 2 *)
let k93 : plTerm = (plIntTerm 2)
(* -1 *)
let k94 : plTerm = (plIntTerm (-1))
(* 1 *)
let k95 : plTerm = (plIntTerm 1)
(* 2 *)
let k96 : plTerm = (plIntTerm 2)
(* -1 *)
let k97 : plTerm = (plIntTerm (-1))
(* tatm *)
let k98 : plTerm = (`Atom "tatm" : plTerm)
(* fail *)
let k99 : plTerm = (`Atom "fail" : plTerm)
let s102 = Jit.find_semidet "user" ">" 2
(* last *)
let k103 : plTerm = (`Atom "last" : plTerm)
(* last *)
let k104 : plTerm = (`Atom "last" : plTerm)
let k105 : Z.t = (Z.of_string "1")
(* 1 *)
let k107 : plTerm = (plIntTerm 1)
(* nonlast *)
let k108 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k109 : plTerm = (`Atom "nonlast" : plTerm)
let s111 = Jit.find_semidet "user" "<" 2
let r115 = Jit.find_ref "user" "arg" 3
let k118 : Z.t = (Z.of_string "1")
(* 1 *)
let k120 : plTerm = (plIntTerm 1)
(* fail *)
let k125 : plTerm = (`Atom "fail" : plTerm)
(* [h-1] *)
let k130 : plTerm = (Jit.cons_chain [((pl_callable "-" [| (`Atom "h" : plTerm); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm))
(* add(1,h) *)
let k131 : plTerm = ((pl_callable "add" [| (plIntTerm 1); (`Atom "h" : plTerm) |]) :> plTerm)
(* tvar^h *)
let k132 : plTerm = ((pl_callable "^" [| (`Atom "tvar" : plTerm); (`Atom "h" : plTerm) |]) :> plTerm)
(* tvar^h *)
let k133 : plTerm = ((pl_callable "^" [| (`Atom "tvar" : plTerm); (`Atom "h" : plTerm) |]) :> plTerm)
let k140 : Z.t = (Z.of_string "1")
(* 1 *)
let k142 : plTerm = (plIntTerm 1)
let s144 = Jit.find_semidet "user" "=<" 2
(* h *)
let k145 : plTerm = (`Atom "h" : plTerm)
(* tatm *)
let k146 : plTerm = (`Atom "tatm" : plTerm)
(* nonlast *)
let k150 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k151 : plTerm = (`Atom "nonlast" : plTerm)
(* 1 *)
let k152 : plTerm = (plIntTerm 1)
(* 1 *)
let k153 : plTerm = (plIntTerm 1)
(* 1 *)
let k154 : plTerm = (plIntTerm 1)
(* 1 *)
let k155 : plTerm = (plIntTerm 1)
let k156 : Z.t = (Z.of_string "1")
(* 1 *)
let k158 : plTerm = (plIntTerm 1)
let k159 : Z.t = (Z.of_string "1")
(* 1 *)
let k161 : plTerm = (plIntTerm 1)
(* tatm *)
let k162 : plTerm = (`Atom "tatm" : plTerm)
(* h *)
let k163 : plTerm = (`Atom "h" : plTerm)
(* 1 *)
let k164 : plTerm = (plIntTerm 1)
(* 2 *)
let k165 : plTerm = (plIntTerm 2)
(* 1 *)
let k166 : plTerm = (plIntTerm 1)
(* 2 *)
let k167 : plTerm = (plIntTerm 2)
(* 1 *)
let k168 : plTerm = (plIntTerm 1)
(* 2 *)
let k169 : plTerm = (plIntTerm 2)
(* 1 *)
let k170 : plTerm = (plIntTerm 1)
(* 2 *)
let k171 : plTerm = (plIntTerm 2)
let k172 : Z.t = (Z.of_string "2")
(* 2 *)
let k174 : plTerm = (plIntTerm 2)
let k178 : Z.t = (Z.of_string "1")
(* 1 *)
let k180 : plTerm = (plIntTerm 1)
let k181 : Z.t = (Z.of_string "1")
(* 1 *)
let k183 : plTerm = (plIntTerm 1)
(* h *)
let k184 : plTerm = (`Atom "h" : plTerm)
(* 1 *)
let k187 : plTerm = (plIntTerm 1)
(* 1 *)
let k188 : plTerm = (plIntTerm 1)
(* 1 *)
let k189 : plTerm = (plIntTerm 1)
(* 1 *)
let k190 : plTerm = (plIntTerm 1)
(* 1 *)
let k191 : plTerm = (plIntTerm 1)
(* 2 *)
let k192 : plTerm = (plIntTerm 2)
(* 1 *)
let k193 : plTerm = (plIntTerm 1)
(* 2 *)
let k194 : plTerm = (plIntTerm 2)
(* 2 *)
let k195 : plTerm = (plIntTerm 2)
(* 2 *)
let k196 : plTerm = (plIntTerm 2)



(* ==========================================================================
   user:in_2/3

   %% clause 0:  in_2(=,V0,V1).
   %% clause 1:  in_2(>,V0,V1):-in(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p0_c0 a0 a1 a2 ctx cc alt | ">" -> p0_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  in_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k1 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k2 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  in_2(>,V0,V1):-in(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k4 with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p0_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k5 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:in/2

   %% clause 0:  in(V2,[V1|V0]):-compare(V3,V2,V1),in_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 ctx cc alt

(* clause 0:  in(V2,[V1|V0]):-compare(V3,V2,V1),in_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V2 *)
  let v2 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        let v1 = head_of_CONS c and v0 = tail_of_CONS c in
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 ctx cc alt | Ok ->
  p2_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v3; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:incl_2/3

   %% clause 0:  incl_2([],V0,[V0]).
   %% clause 1:  incl_2([V1|V0],V2,V3):-compare(V4,V2,V1),incl_3(V4,V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p15_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p15_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p15_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  incl_2([],V0,[V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [V0] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h112 = head_of_CONS c and t113 = tail_of_CONS c in
        match Jit.unify_sync v0 h112 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t113 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p15_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 (Jit.cons v0 Jit.nil) (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  incl_2([V1|V0],V2,V3):-compare(V4,V2,V1),incl_3(V4,V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p15_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p15_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r11 [| v4; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v4) (v2) (v1) (v0) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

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
  | `Atom s -> (match s with "<" -> p5_c0 a0 a1 a2 a3 a4 ctx cc alt | "=" -> p5_c1 a0 a1 a2 a3 a4 ctx cc alt | ">" -> p5_c2 a0 a1 a2 a3 a4 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  incl_3(<,V0,V1,V2,[V0,V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k22 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V0,V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h23 = head_of_CONS c and t24 = tail_of_CONS c in
        match Jit.unify_sync v0 h23 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t24 with
          | #is_CONS as c ->
              (let h25 = head_of_CONS c and t26 = tail_of_CONS c in
              match Jit.unify_sync v1 h25 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 t26 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 (Jit.cons v1 v2))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p5_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k27 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  incl_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k28 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V2] *)
  let st = match pl_deref a4 with
    | #is_CONS as c ->
        (let h29 = head_of_CONS c and t30 = tail_of_CONS c in
        match Jit.unify_sync v1 h29 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 t30 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p5_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k31 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  incl_3(>,V0,V1,V2,[V1|V3]):-incl_2(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k32 with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: [V1|V3] *)
  let st, v3 = match pl_deref a4 with
    | #is_CONS as c ->
        (let h33 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h33 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt | Ok ->
  p5_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 k34 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v2) (v0) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:incl/3

   %% clause 0:  incl(V0,V1,V2):-incl_2(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p3_c0 a0 a1 a2 ctx cc alt

(* clause 0:  incl(V0,V1,V2):-incl_2(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p3_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:my_compound/1

   %% clause 0:  my_compound(V0):-nonvar(V0),\+atomic(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p6_c0 a0 ctx cc alt

(* clause 0:  my_compound(V0):-nonvar(V0),\+atomic(V0). *)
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
  (let kk39 = (fun alt ->
      (let alt36 = alt in let alt = plPushAlt cc alt36 in let cut35 = alt in (let kk37 = (fun _ -> scc_prune alt36; plFail alt36) in (if s38 [| v0 |] ctx alt then kk37 alt else plFail alt)))) in (if s8 [| v0 |] ctx alt then kk39 alt else plFail alt))


(* ==========================================================================
   user:structure/1

   %% clause 0:  structure(V0):-my_compound(V0),\+V0=[V2|V1].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p17_c0 a0 ctx cc alt

(* clause 0:  structure(V0):-my_compound(V0),\+V0=[V2|V1]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p17_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt124 = alt in let alt = plPushAlt cc alt124 in let cut123 = alt in plUnify v0 (Jit.cons v2 v1) (fun alt -> flush_wakeups (fun _ -> scc_prune alt124; plFail alt124) alt) alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:cons/1

   %% clause 0:  cons(V0):-nonvar(V0),V0=[V2|V1].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p19_c0 a0 ctx cc alt

(* clause 0:  cons(V0):-nonvar(V0),V0=[V2|V1]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p19_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in 
  (let kk138 = (fun alt ->
      plUnify v0 (Jit.cons v2 v1) cc alt) in (if s8 [| v0 |] ctx alt then kk138 alt else plFail alt))


(* ==========================================================================
   user:unify_var/6

   %% clause 0:  unify_var(V0,V1,V2,V2,V3,V4):-((in(V0,V2),in(V1,V2)),V3=V6),(!,V6=V5),V5=[unify(V0,V1,fail)|V4].
   %% clause 1:  unify_var(V0,V1,V2,V3,V4,V5):-((in(V0,V2),\+in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V0,V1)|V6],incl(V1,V2,V3),V6=V5.
   %% clause 2:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V1,V0)|V6],incl(V0,V2,V3),V6=V5.
   %% clause 3:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),\+in(V1,V2)),V4=V9),(!,V9=V8),V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h-1])|V6],(incl(V0,V2,V7),incl(V1,V7,V3)),V6=V5.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p18_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p18_c3 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)) alt)

(* clause 0:  unify_var(V0,V1,V2,V2,V3,V4):-((in(V0,V2),in(V1,V2)),V3=V6),(!,V6=V5),V5=[unify(V0,V1,fail)|V4]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p18_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v6 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k125 |]) :> plTerm) v4) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k125 |]) :> plTerm) v4) cc alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 1:  unify_var(V0,V1,V2,V3,V4,V5):-((in(V0,V2),\+in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V0,V1)|V6],incl(V1,V2,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p18_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let alt127 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt127 in let cut126 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt127; plFail alt127) alt) alt else plFail alt))) alt) alt else plFail alt)

(* clause 2:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),in(V1,V2)),V4=V8),(!,V8=V7),V7=[move(V1,V0)|V6],incl(V0,V2,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p18_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p18_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let alt129 = alt in let alt = plPushAlt (fun alt ->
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
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)) alt129 in let cut128 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt129; plFail alt129) alt) alt else plFail alt))

(* clause 3:  unify_var(V0,V1,V2,V3,V4,V5):-((\+in(V0,V2),\+in(V1,V2)),V4=V9),(!,V9=V8),V8=[move(tvar^h,V0),move(tvar^h,V1),add(1,h),move(V1,[h-1])|V6],(incl(V0,V2,V7),incl(V1,V7,V3)),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c3 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c3_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p18_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c3_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p18_c3_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c3_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (let alt137 = alt in let alt = plPushAlt (fun alt ->
      (let alt135 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "move" [| k133; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k132; v1 |]) :> plTerm) (Jit.cons k131 (Jit.cons ((pl_callable "move" [| v1; k130 |]) :> plTerm) v6)))) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "move" [| k133; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k132; v1 |]) :> plTerm) (Jit.cons k131 (Jit.cons ((pl_callable "move" [| v1; k130 |]) :> plTerm) v6)))) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt135 in let cut134 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt135; plFail alt135) alt) alt else plFail alt))) alt137 in let cut136 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt137; plFail alt137) alt) alt else plFail alt))


(* ==========================================================================
   user:termtag/2

   %% clause 0:  termtag(V0,tstr):-structure(V0).
   %% clause 1:  termtag(V0,tlst):-cons(V0).
   %% clause 2:  termtag(V0,tatm):-atomic(V0).
   %% clause 3:  termtag(V0,tvar):-var(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 ctx cc alt) alt)) alt)) alt)

(* clause 0:  termtag(V0,tstr):-structure(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tstr *)
  match Jit.match_atomic a1 k12 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 ctx cc alt | Ok ->
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k13 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  termtag(V0,tlst):-cons(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tlst *)
  match Jit.match_atomic a1 k14 with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 ctx cc alt | Ok ->
  p4_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k15 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  termtag(V0,tatm):-atomic(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tatm *)
  match Jit.match_atomic a1 k17 with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 ctx cc alt | Ok ->
  p4_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k18 (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r16 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  termtag(V0,tvar):-var(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tvar *)
  match Jit.match_atomic a1 k20 with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 ctx cc alt | Ok ->
  p4_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k21 (fun alt -> flush_wakeups (fun alt -> p4_c3_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r19 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:make_word/3

   %% clause 0:  make_word(V0,V1,V2^(h+V1)):-my_compound(V0),!,termtag(V0,V2).
   %% clause 1:  make_word(V0,V1,V0):-var(V0),!.
   %% clause 2:  make_word(V0,V1,tatm^V0):-atomic(V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  make_word(V0,V1,V2^(h+V1)):-my_compound(V0),!,termtag(V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2^(h+V1) *)
  let st, v2 = match pl_deref a2 with
    | `Compound2 ("^", v2, x40) ->
        (let st = match pl_deref x40 with
          | `Compound2 ("+", x41, x43) ->
              (match Jit.match_atomic x41 k42 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x43 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| k44; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "+" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v2; ((pl_callable "+" [| k45; v1 |]) :> plTerm) |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "^" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "^" [| v2; ((pl_callable "+" [| k46; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 1:  make_word(V0,V1,V0):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let kk47 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s10 [| v0 |] ctx alt then kk47 alt else plFail alt))

(* clause 2:  make_word(V0,V1,tatm^V0):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: tatm^V0 *)
  let st = match pl_deref a2 with
    | `Compound2 ("^", x49, x51) ->
        (match Jit.match_atomic x49 k50 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x51 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| k52; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "^" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p7_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "^" [| k53; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v0 v1 (ctx:pl_context) cc alt =
  (let kk48 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s38 [| v0 |] ctx alt then kk48 alt else plFail alt))


(* ==========================================================================
   user:init_var/5

   %% clause 0:  init_var(V0,V1,V2,V3,V4):-((var(V0),\+in(V0,V2)),V3=V6),(!,V6=V5),V5=[move(tvar^(h+V1),V0)|V4].
   %% clause 1:  init_var(V0,V1,V2,V3,V4):-((var(V0),in(V0,V2)),V3=V5),!,V5=V4.
   %% clause 2:  init_var(V0,V1,V2,V3,V4):-(nonvar(V0),V3=V5),!,V5=V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p8_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 a3 a4 ctx cc alt) alt)) alt)

(* clause 0:  init_var(V0,V1,V2,V3,V4):-((var(V0),\+in(V0,V2)),V3=V6),(!,V6=V5),V5=[move(tvar^(h+V1),V0)|V4]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p8_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in 
  (let kk58 = (fun alt ->
      (let alt57 = alt in let alt = plPushAlt (fun alt ->
      plUnify v3 v6 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k54; ((pl_callable "+" [| k55; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v5 (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k54; ((pl_callable "+" [| k55; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) cc alt) alt) alt), cp)))) alt) alt) alt57 in let cut56 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt57; plFail alt57) alt) alt else plFail alt))) in (if s10 [| v0 |] ctx alt then kk58 alt else plFail alt))

(* clause 1:  init_var(V0,V1,V2,V3,V4):-((var(V0),in(V0,V2)),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p8_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p8_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk59 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) alt) alt else plFail alt)) in (if s10 [| v0 |] ctx alt then kk59 alt else plFail alt))

(* clause 2:  init_var(V0,V1,V2,V3,V4):-(nonvar(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p8_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk60 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (if s8 [| v0 |] ctx alt then kk60 alt else plFail alt))


(* ==========================================================================
   user:make_slots/9

   %% clause 0:  make_slots(V0,V1,V2,V3,[],V4,V4,V5,V6):-(V0>V1,V5=V7),!,V7=V6.
   %% clause 1:  make_slots(V0,V1,V2,V3,[V5|V4],V6,V7,V8,V9):-(V0=<V1,V8=V21),(!,V21=V20),(arg(V0,V2,V18),V20=V19),init_var(V18,V3,V6,V19,V17),((incl(V18,V6,V12),make_word(V18,V5,V15)),V17=V16),V16=[move(V15,[h+V3])|V14],((V11isV3+1,V10isV0+1),V14=V13),make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)

(* clause 0:  make_slots(V0,V1,V2,V3,[],V4,V4,V5,V6):-(V0>V1,V5=V7),!,V7=V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: [] *)
  match Jit.match_atomic a4 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V4 *)
  match Jit.unify_sync v4 a6 with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: V6 *)
  let v6 = a8 in
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 Jit.nil (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 v6 (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk177 = (fun alt ->
      plUnify v5 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk177 alt else plFail alt
 | None -> (if s102 [| v0; v1 |] ctx alt then kk177 alt else plFail alt)))

(* clause 1:  make_slots(V0,V1,V2,V3,[V5|V4],V6,V7,V8,V9):-(V0=<V1,V8=V21),(!,V21=V20),(arg(V0,V2,V18),V20=V19),init_var(V18,V3,V6,V19,V17),((incl(V18,V6,V12),make_word(V18,V5,V15)),V17=V16),V16=[move(V15,[h+V3])|V14],((V11isV3+1,V10isV0+1),V14=V13),make_slots(V10,V1,V2,V11,V4,V12,V7,V13,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: [V5|V4] *)
  let st, v5, v4 = match pl_deref a4 with
    | #is_CONS as c ->
        let v5 = head_of_CONS c and v4 = tail_of_CONS c in
        (Ok, v5, v4)
    | `V _ as v ->
        let v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  (* arg 6: V6 *)
  let v6 = a5 in
  (* arg 7: V7 *)
  let v7 = a6 in
  (* arg 8: V8 *)
  let v8 = a7 in
  (* arg 9: V9 *)
  let v9 = a8 in
  p24_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 (Jit.cons v5 v4) (fun alt -> Jit.unify a5 v6 (fun alt -> Jit.unify a6 v7 (fun alt -> Jit.unify a7 v8 (fun alt -> Jit.unify a8 v9 (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 v1 v2 v3 v5 v4 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v13 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v14 = plFreshVar () in let v16 = plFreshVar () in let v15 = plFreshVar () in let v12 = plFreshVar () in let v17 = plFreshVar () in let v19 = plFreshVar () in let v18 = plFreshVar () in let v20 = plFreshVar () in let v21 = plFreshVar () in 
  (let kk185 = (fun alt ->
      plUnify v8 v21 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v21 v20 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v18 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 v16 (fun alt -> flush_wakeups (fun alt ->
      plUnify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k184; v3 |]) :> plTerm) Jit.nil) |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk182 = (fun alt ->
      (let kk179 = (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k178) with Jit.Not_int -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk179 alt) alt
 | None -> !r69 [| v10; ((pl_callable "+" [| v0; k180 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk179 alt) alt))) in (match (try Some (Z.add (Jit.int_of v3) k181) with Jit.Not_int -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk182 alt) alt
 | None -> !r69 [| v11; ((pl_callable "+" [| v3; k183 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk182 alt) alt))) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v21 v20 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v18 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 v16 (fun alt -> flush_wakeups (fun alt ->
      plUnify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k184; v3 |]) :> plTerm) Jit.nil) |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk182 = (fun alt ->
      (let kk179 = (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k178) with Jit.Not_int -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk179 alt) alt
 | None -> !r69 [| v10; ((pl_callable "+" [| v0; k180 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk179 alt) alt))) in (match (try Some (Z.add (Jit.int_of v3) k181) with Jit.Not_int -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk182 alt) alt
 | None -> !r69 [| v11; ((pl_callable "+" [| v3; k183 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk182 alt) alt))) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk185 alt else plFail alt
 | None -> (if s144 [| v0; v1 |] ctx alt then kk185 alt else plFail alt)))


(* ==========================================================================
   user:block/8

   %% clause 0:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(structure(V0),V6=V18),(!,V18=V17),V17=[move(tatm^(V16/V8),[h+V1])|V15],((functor(V0,V16,V8),V9isV1+V8+1,V13isV1+1),V15=V14),make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12),block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7).
   %% clause 1:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(cons(V0),V6=V14),(!,V14=V13),(V8isV1+2,V13=V12),make_slots(1,2,V0,V1,V9,V3,V10,V12,V11),block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7).
   %% clause 2:  block(V0,V1,V1,V2,V2,[],V3,V4):-(atomic(V0),V3=V5),!,V5=V4.
   %% clause 3:  block(V0,V1,V1,V2,V2,[],V3,V4):-(var(V0),V3=V5),!,V5=V4.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(structure(V0),V6=V18),(!,V18=V17),V17=[move(tatm^(V16/V8),[h+V1])|V15],((functor(V0,V16,V8),V9isV1+V8+1,V13isV1+1),V15=V14),make_slots(1,V8,V0,V13,V10,V3,V11,V14,V12),block_args(1,V8,V0,V9,V2,V10,V11,V4,V5,V12,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p23_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v11 = plFreshVar () in let v10 = plFreshVar () in let v14 = plFreshVar () in let v13 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v8 = plFreshVar () in let v16 = plFreshVar () in let v17 = plFreshVar () in let v18 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v18 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v18 v17 (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k162; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k163; v1 |]) :> plTerm) Jit.nil) |]) :> plTerm) v15) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r89 [| v0; v16; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk160 = (fun alt ->
      (let kk157 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k155) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k153) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k156) with Jit.Not_int -> None) with
 | Some z -> plUnify v13 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk157 alt) alt
 | None -> !r69 [| v13; ((pl_callable "+" [| v1; k158 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk157 alt) alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k159) with Jit.Not_int -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk160 alt) alt
 | None -> !r69 [| v9; ((pl_callable "+" [| ((pl_callable "+" [| v1; v8 |]) :> plTerm); k161 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk160 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v18 v17 (fun alt -> flush_wakeups (fun alt ->
      plUnify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k162; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k163; v1 |]) :> plTerm) Jit.nil) |]) :> plTerm) v15) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r89 [| v0; v16; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk160 = (fun alt ->
      (let kk157 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k155) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k153) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k156) with Jit.Not_int -> None) with
 | Some z -> plUnify v13 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk157 alt) alt
 | None -> !r69 [| v13; ((pl_callable "+" [| v1; k158 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk157 alt) alt))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k159) with Jit.Not_int -> None) with
 | Some z -> plUnify v9 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk160 alt) alt
 | None -> !r69 [| v9; ((pl_callable "+" [| ((pl_callable "+" [| v1; v8 |]) :> plTerm); k161 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk160 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 1:  block(V0,V1,V2,V3,V4,V5,V6,V7):-(cons(V0),V6=V14),(!,V14=V13),(V8isV1+2,V13=V12),make_slots(1,2,V0,V1,V9,V3,V10,V12,V11),block_args(1,2,V0,V8,V2,V9,V10,V4,V5,V11,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p23_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v12 = plFreshVar () in let v8 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v14 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (let kk173 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k170) (k171) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k166) (k167) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k172) with Jit.Not_int -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk173 alt) alt
 | None -> !r69 [| v8; ((pl_callable "+" [| v1; k174 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk173 alt) alt))) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (let kk173 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k170) (k171) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k166) (k167) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v1) k172) with Jit.Not_int -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk173 alt) alt
 | None -> !r69 [| v8; ((pl_callable "+" [| v1; k174 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk173 alt) alt))) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 2:  block(V0,V1,V1,V2,V2,[],V3,V4):-(atomic(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 6: [] *)
  match Jit.match_atomic a5 Jit.nil with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V3 *)
  let v3 = a6 in
  (* arg 8: V4 *)
  let v4 = a7 in
  p23_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 Jit.nil (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> flush_wakeups (fun alt -> p23_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk175 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (if s38 [| v0 |] ctx alt then kk175 alt else plFail alt))

(* clause 3:  block(V0,V1,V1,V2,V2,[],V3,V4):-(var(V0),V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V1 *)
  match Jit.unify_sync v1 a2 with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 6: [] *)
  match Jit.match_atomic a5 Jit.nil with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V3 *)
  let v3 = a6 in
  (* arg 8: V4 *)
  let v4 = a7 in
  p23_c3_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 Jit.nil (fun alt -> Jit.unify a6 v3 (fun alt -> Jit.unify a7 v4 (fun alt -> flush_wakeups (fun alt -> p23_c3_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c3_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk176 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (if s10 [| v0 |] ctx alt then kk176 alt else plFail alt))

(* ==========================================================================
   user:block_args/11

   %% clause 0:  block_args(V0,V1,V2,V3,V3,[],V4,V4,[],V5,V6):-(V0>V1,V5=V7),!,V7=V6.
   %% clause 1:  block_args(V0,V1,V2,V3,V4,[V3],V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V15),(!,V15=V14),V14=[label(V8)|V13],(arg(V0,V2,V11),V13=V12),block(V11,V3,V4,V5,V6,V7,V12,V10).
   %% clause 2:  block_args(V0,V1,V2,V3,V4,[V3|V5],V6,V7,V8,V9,V10):-(V0<V1,V9=V20),(!,V20=V19),(arg(V0,V2,V16),V19=V18),block(V16,V3,V12,V6,V13,V17,V18,V15),(V11isV0+1,V15=V14),block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt) alt)) alt)

(* clause 0:  block_args(V0,V1,V2,V3,V3,[],V4,V4,[],V5,V6):-(V0>V1,V5=V7),!,V7=V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 6: [] *)
  match Jit.match_atomic a5 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V4 *)
  match Jit.unify_sync v4 a7 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 9: [] *)
  match Jit.match_atomic a8 Jit.nil with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V5 *)
  let v5 = a9 in
  (* arg 11: V6 *)
  let v6 = a10 in
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 Jit.nil (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v4 (fun alt -> Jit.unify a8 Jit.nil (fun alt -> Jit.unify a9 v5 (fun alt -> Jit.unify a10 v6 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (let kk114 = (fun alt ->
      plUnify v5 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk114 alt else plFail alt
 | None -> (if s102 [| v0; v1 |] ctx alt then kk114 alt else plFail alt)))

(* clause 1:  block_args(V0,V1,V2,V3,V4,[V3],V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V15),(!,V15=V14),V14=[label(V8)|V13],(arg(V0,V2,V11),V13=V12),block(V11,V3,V4,V5,V6,V7,V12,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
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
  (* arg 6: [V3] *)
  let st = match pl_deref a5 with
    | #is_CONS as c ->
        (let h116 = head_of_CONS c and t117 = tail_of_CONS c in
        match Jit.unify_sync v3 h116 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t117 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: [V8|V7] *)
  let st, v8, v7 = match pl_deref a8 with
    | #is_CONS as c ->
        let v8 = head_of_CONS c and v7 = tail_of_CONS c in
        (Ok, v8, v7)
    | `V _ as v ->
        let v8 = plFreshVar () and v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v8 v7); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p16_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v3 Jit.nil) (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 (Jit.cons v8 v7) (fun alt -> Jit.unify a9 v9 (fun alt -> Jit.unify a10 v10 (fun alt -> flush_wakeups (fun alt -> p16_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in 
  plUnify v0 v1 (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v15 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt

(* clause 2:  block_args(V0,V1,V2,V3,V4,[V3|V5],V6,V7,V8,V9,V10):-(V0<V1,V9=V20),(!,V20=V19),(arg(V0,V2,V16),V19=V18),block(V16,V3,V12,V6,V13,V17,V18,V15),(V11isV0+1,V15=V14),block_args(V11,V1,V2,V12,V4,V5,V13,V7,V8,V14,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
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
  (* arg 6: [V3|V5] *)
  let st, v5 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h122 = head_of_CONS c and v5 = tail_of_CONS c in
        match Jit.unify_sync v3 h122 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v5))
    | `V _ as v ->
        let v5 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v3 v5), v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  (* arg 11: V10 *)
  let v10 = a10 in
  p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 (Jit.cons v3 v5) (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> Jit.unify a10 v10 (fun alt -> flush_wakeups (fun alt -> p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 (ctx:pl_context) cc alt =
  let v14 = plFreshVar () in let v11 = plFreshVar () in let v15 = plFreshVar () in let v17 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v18 = plFreshVar () in let v16 = plFreshVar () in let v19 = plFreshVar () in let v20 = plFreshVar () in 
  (let kk121 = (fun alt ->
      plUnify v9 v20 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v16 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v19 v18 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk119 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k118) with Jit.Not_int -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk119 alt) alt
 | None -> !r69 [| v11; ((pl_callable "+" [| v0; k120 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v20 v19 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v16 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v19 v18 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk119 = (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k118) with Jit.Not_int -> None) with
 | Some z -> plUnify v11 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk119 alt) alt
 | None -> !r69 [| v11; ((pl_callable "+" [| v0; k120 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk119 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk121 alt else plFail alt
 | None -> (if s111 [| v0; v1 |] ctx alt then kk121 alt else plFail alt)))


(* ==========================================================================
   user:add/3

   %% clause 0:  add(V0,V1,V2):-V2isV1+V0.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p26_c0 a0 a1 a2 ctx cc alt

(* clause 0:  add(V0,V1,V2):-V2isV1+V0. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p26_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p26_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v0)) with Jit.Not_int -> None) with
 | Some z -> plUnify v2 (plIntTerm_of_z z) cc alt
 | None -> !r69 [| v2; ((pl_callable "+" [| v1; v0 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt)


(* ==========================================================================
   user:size/3

   %% clause 0:  size(V0,V1,V2):-(structure(V0),V1=V9),(!,V9=V7),(functor(V0,V8,V3),V7=V6),add(1,V6,V5),add(V3,V5,V4),size_args(1,V3,V0,V4,V2).
   %% clause 1:  size(V0,V1,V2):-(cons(V0),V1=V5),(!,V5=V4),add(2,V4,V3),size_args(1,2,V0,V3,V2).
   %% clause 2:  size(V0,V1,V2):-(atomic(V0),V1=V3),!,V3=V2.
   %% clause 3:  size(V0,V1,V2):-(var(V0),V1=V3),!,V3=V2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p28_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p28_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)

(* clause 0:  size(V0,V1,V2):-(structure(V0),V1=V9),(!,V9=V7),(functor(V0,V8,V3),V7=V6),add(1,V6,V5),add(V3,V5,V4),size_args(1,V3,V0,V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v3 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r89 [| v0; v8; v3 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k190) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k188) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r89 [| v0; v8; v3 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k190) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k188) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 1:  size(V0,V1,V2):-(cons(V0),V1=V5),(!,V5=V4),add(2,V4,V3),size_args(1,2,V0,V3,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v1 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k196) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k193) (k194) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k196) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k193) (k194) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 2:  size(V0,V1,V2):-(atomic(V0),V1=V3),!,V3=V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk197 = (fun alt ->
      plUnify v1 v3 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v2 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v2 cc alt), cp)))) alt) alt) in (if s38 [| v0 |] ctx alt then kk197 alt else plFail alt))

(* clause 3:  size(V0,V1,V2):-(var(V0),V1=V3),!,V3=V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p28_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p28_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (let kk198 = (fun alt ->
      plUnify v1 v3 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v3 v2 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v3 v2 cc alt), cp)))) alt) alt) in (if s10 [| v0 |] ctx alt then kk198 alt else plFail alt))

(* ==========================================================================
   user:size_args/5

   %% clause 0:  size_args(V0,V1,V2,V3,V4):-(V0>V1,V3=V5),!,V5=V4.
   %% clause 1:  size_args(V0,V1,V2,V3,V4):-(V0=<V1,V3=V11),(!,V11=V10),(arg(V0,V2,V8),V10=V9),size(V8,V9,V7),(V5isV0+1,V7=V6),size_args(V5,V1,V2,V6,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p20 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p20_c0 a0 a1 a2 a3 a4 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 a3 a4 ctx cc alt) alt)

(* clause 0:  size_args(V0,V1,V2,V3,V4):-(V0>V1,V3=V5),!,V5=V4. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p20_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (let kk139 = (fun alt ->
      plUnify v3 v5 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v4 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v4 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk139 alt else plFail alt
 | None -> (if s102 [| v0; v1 |] ctx alt then kk139 alt else plFail alt)))

(* clause 1:  size_args(V0,V1,V2,V3,V4):-(V0=<V1,V3=V11),(!,V11=V10),(arg(V0,V2,V8),V10=V9),size(V8,V9,V7),(V5isV0+1,V7=V6),size_args(V5,V1,V2,V6,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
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
  p20_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> flush_wakeups (fun alt -> p20_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let kk143 = (fun alt ->
      plUnify v3 v11 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk141 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k140) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk141 alt) alt
 | None -> !r69 [| v5; ((pl_callable "+" [| v0; k142 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk141 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v2; v8 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk141 = (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k140) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk141 alt) alt
 | None -> !r69 [| v5; ((pl_callable "+" [| v0; k142 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk141 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk143 alt else plFail alt
 | None -> (if s144 [| v0; v1 |] ctx alt then kk143 alt else plFail alt)))


(* ==========================================================================
   user:unify_block/8

   %% clause 0:  unify_block(last,V0,V1,V2,V2,[V4|V3],V5,V6):-(!,V5=V8),V8=[add(V1,h),jump(V4)|V7],size(V0,0,V1),V7=V6.
   %% clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)
  | `Atom s -> (match s with "last" -> p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | "nonlast" -> p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unify_block(last,V0,V1,V2,V2,[V4|V3],V5,V6):-(!,V5=V8),V8=[add(V1,h),jump(V4)|V7],size(V0,0,V1),V7=V6. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: last *)
  match Jit.match_atomic a0 k64 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V2 *)
  match Jit.unify_sync v2 a4 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 6: [V4|V3] *)
  let st, v4, v3 = match pl_deref a5 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  p9_c0_body v0 v1 v2 v4 v3 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 k65 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 (Jit.cons v4 v3) (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v4 v3 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v4 v3 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "add" [| v1; k63 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k62) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 (Jit.cons ((pl_callable "add" [| v1; k63 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k62) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 v6 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))

(* clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: nonlast *)
  match Jit.match_atomic a0 k73 with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V5|V4] *)
  let st, v5, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        let v5 = head_of_CONS c and v4 = tail_of_CONS c in
        (Ok, v5, v4)
    | `V _ as v ->
        let v5 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 v4); (Ok, v5, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 k74 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v5 v4) (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v6 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "add" [| v1; k72 |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k71) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk68 = (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k67) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk68 alt) alt
 | None -> !r69 [| v8; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk68 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v6 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "add" [| v1; k72 |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k71) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk68 = (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k67) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plUnify v8 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk68 alt) alt
 | None -> !r69 [| v8; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk68 alt) alt))) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))


(* ==========================================================================
   user:unify_writemode/7

   %% clause 0:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(my_compound(V1),V5=V13),(!,V13=V12),V12=[move(V11^h,[V0])|V10],(termtag(V1,V11),V10=V9),unify_block(V3,V1,V7,V2,V8,V4,V9,V6).
   %% clause 1:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(atomic(V1),V5=V8),(!,V8=V7),V7=[move(tatm^V1,[V0])|V6].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p21_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)

(* clause 0:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(my_compound(V1),V5=V13),(!,V13=V12),V12=[move(V11^h,[V0])|V10],(termtag(V1,V11),V10=V9),unify_block(V3,V1,V7,V2,V8,V4,V9,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p21_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p21_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v13 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      plUnify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k145 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      plUnify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k145 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v10) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v9 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 1:  unify_writemode(V0,V1,V2,V3,V4,V5,V6):-(atomic(V1),V5=V8),(!,V8=V7),V7=[move(tatm^V1,[V0])|V6]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p21_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p21_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let kk147 = (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k146; v1 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v6) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k146; v1 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v6) cc alt) alt) alt), cp)))) alt) alt) in (if s38 [| v1 |] ctx alt then kk147 alt else plFail alt))


(* ==========================================================================
   user:init/8

   %% clause 0:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(nonvar(V1),V6=V15),(!,V15=V14),(termtag(V1,V12),V14=V13),V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10],(unify_writemode(V0,V1,V2,V4,V5,V11,[]),V10=V8),unify_readmode(V0,V1,V2,V3,V5,V9,[]),V8=V7.
   %% clause 1:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(var(V1),V6=V9),(!,V9=V8),unify_var(V0,V1,V2,V3,V8,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)

(* clause 0:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(nonvar(V1),V6=V15),(!,V15=V14),(termtag(V1,V12),V14=V13),V13=[deref(V0),switch(V12,V0,[trail(V0)|V11],V9,fail)|V10],(unify_writemode(V0,V1,V2,V4,V5,V11,[]),V10=V8),unify_readmode(V0,V1,V2,V3,V5,V9,[]),V8=V7. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v13 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v15 = plFreshVar () in 
  (let kk7 = (fun alt ->
      plUnify v6 v15 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k6 |]) :> plTerm) v10)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 v7 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v15 v14 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k6 |]) :> plTerm) v10)) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v10 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v8 v7 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (if s8 [| v1 |] ctx alt then kk7 alt else plFail alt))

(* clause 1:  init(V0,V1,V2,V3,V4,V5,V6,V7):-(var(V1),V6=V9),(!,V9=V8),unify_var(V0,V1,V2,V3,V8,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v9 = plFreshVar () in 
  (let kk9 = (fun alt ->
      plUnify v6 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) in (if s10 [| v1 |] ctx alt then kk9 alt else plFail alt))

(* ==========================================================================
   user:unify_readmode/7

   %% clause 0:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(structure(V1),V5=V12),(!,V12=V11),V11=[equal([V0],tatm^(V10/V7),fail)|V9],(functor(V1,V10,V7),V9=V8),unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6).
   %% clause 1:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(cons(V1),V5=V8),(!,V8=V7),unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6).
   %% clause 2:  unify_readmode(V0,V1,V2,V2,V3,V4,V5):-(atomic(V1),V4=V7),(!,V7=V6),V6=[equal(V0,tatm^V1,fail)|V5].
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p12 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p12_c0 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 a3 a4 a5 a6 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 a3 a4 a5 a6 ctx cc alt) alt)) alt)

(* clause 0:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(structure(V1),V5=V12),(!,V12=V11),V11=[equal([V0],tatm^(V10/V7),fail)|V9],(functor(V1,V10,V7),V9=V8),unify_args(1,V7,V1,V2,V3,0,V0,V4,V8,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p12_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v8 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.nil); ((pl_callable "^" [| k90; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k91 |]) :> plTerm) v9) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r89 [| v1; v10; v7 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k87) (v7) (v1) (v2) (v3) (k88) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.nil); ((pl_callable "^" [| k90; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k91 |]) :> plTerm) v9) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r89 [| v1; v10; v7 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v8 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k87) (v7) (v1) (v2) (v3) (k88) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 1:  unify_readmode(V0,V1,V2,V3,V4,V5,V6):-(cons(V1),V5=V8),(!,V8=V7),unify_args(1,2,V1,V2,V3,-1,V0,V4,V7,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  p12_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k95) (k96) (v1) (v2) (v3) (k97) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k95) (k96) (v1) (v2) (v3) (k97) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 2:  unify_readmode(V0,V1,V2,V2,V3,V4,V5):-(atomic(V1),V4=V7),(!,V7=V6),V6=[equal(V0,tatm^V1,fail)|V5]. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V2 *)
  match Jit.unify_sync v2 a3 with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 a3 a4 a5 a6 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> flush_wakeups (fun alt -> p12_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (let kk100 = (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k98; v1 |]) :> plTerm); k99 |]) :> plTerm) v5) cc alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k98; v1 |]) :> plTerm); k99 |]) :> plTerm) v5) cc alt) alt) alt), cp)))) alt) alt) in (if s38 [| v1 |] ctx alt then kk100 alt else plFail alt))

(* ==========================================================================
   user:unify_args/10

   %% clause 0:  unify_args(V0,V1,V2,V3,V3,V4,V5,V6,V7,V8):-(V0>V1,V7=V9),!,V9=V8.
   %% clause 1:  unify_args(V0,V1,V2,V3,V4,V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V12),(!,V12=V11),unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10).
   %% clause 2:  unify_args(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-(V0<V1,V8=V16),(!,V16=V15),unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13),(V10isV0+1,V13=V12),unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p13 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt) alt)) alt)

(* clause 0:  unify_args(V0,V1,V2,V3,V3,V4,V5,V6,V7,V8):-(V0>V1,V7=V9),!,V9=V8. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  (* arg 5: V3 *)
  match Jit.unify_sync v3 a4 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 6: V4 *)
  let v4 = a5 in
  (* arg 7: V5 *)
  let v5 = a6 in
  (* arg 8: V6 *)
  let v6 = a7 in
  (* arg 9: V7 *)
  let v7 = a8 in
  (* arg 10: V8 *)
  let v8 = a9 in
  p13_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 v7 (fun alt -> Jit.unify a9 v8 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in 
  (let kk101 = (fun alt ->
      plUnify v7 v9 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v9 v8 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v9 v8 cc alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk101 alt else plFail alt
 | None -> (if s102 [| v0; v1 |] ctx alt then kk101 alt else plFail alt)))

(* clause 1:  unify_args(V0,V1,V2,V3,V4,V5,V6,[V8|V7],V9,V10):-(V0=V1,V9=V12),(!,V12=V11),unify_arg(V0,V2,V3,V4,V5,V6,last,V7,V11,V10). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: [V8|V7] *)
  let st, v8, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        let v8 = head_of_CONS c and v7 = tail_of_CONS c in
        (Ok, v8, v7)
    | `V _ as v ->
        let v8 = plFreshVar () and v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v8 v7); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | Ok ->
  (* arg 9: V9 *)
  let v9 = a8 in
  (* arg 10: V10 *)
  let v10 = a9 in
  p13_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v10 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v8 v7) (fun alt -> Jit.unify a8 v9 (fun alt -> Jit.unify a9 v10 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 v1 v2 v3 v4 v5 v6 v8 v7 v9 v10 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v12 = plFreshVar () in 
  plUnify v0 v1 (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 v12 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k104) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v12 v11 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k104) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt

(* clause 2:  unify_args(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-(V0<V1,V8=V16),(!,V16=V15),unify_arg(V0,V2,V3,V11,V5,V6,nonlast,V14,V15,V13),(V10isV0+1,V13=V12),unify_args(V10,V1,V2,V11,V4,V5,V6,V7,V12,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p13_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v12 = plFreshVar () in let v10 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v11 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in 
  (let kk110 = (fun alt ->
      plUnify v8 v16 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v16 v15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k109) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk106 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k105) with Jit.Not_int -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk106 alt) alt
 | None -> !r69 [| v10; ((pl_callable "+" [| v0; k107 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk106 alt) alt))) alt) alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v16 v15 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k109) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk106 = (fun alt ->
      plUnify v13 v12 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) in (match (try Some (Z.add (Jit.int_of v0) k105) with Jit.Not_int -> None) with
 | Some z -> plUnify v10 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk106 alt) alt
 | None -> !r69 [| v10; ((pl_callable "+" [| v0; k107 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk106 alt) alt))) alt) alt else plFail alt)) alt) alt), cp)))) alt) alt) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk110 alt else plFail alt
 | None -> (if s111 [| v0; v1 |] ctx alt then kk110 alt else plFail alt)))

(* ==========================================================================
   user:unify_arg/10

   %% clause 0:  unify_arg(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V8=[move([V5+V15],V10)|V14],((V15isV0+V4,incl(V10,V2,V12),arg(V0,V1,V11)),V14=V13),init(V10,V11,V12,V3,V6,V7,V13,V9).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p25 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt

(* clause 0:  unify_arg(V0,V1,V2,V3,V4,V5,V6,V7,V8,V9):-V8=[move([V5+V15],V10)|V14],((V15isV0+V4,incl(V10,V2,V12),arg(V0,V1,V11)),V14=V13),init(V10,V11,V12,V3,V6,V7,V13,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 ctx cc alt | [] ->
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
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: V8 *)
  let v8 = a8 in
  (* arg 10: V9 *)
  let v9 = a9 in
  p25_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v9 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 v8 (fun alt -> Jit.unify a9 v9 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 (ctx:pl_context) cc alt =
  let v13 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v14 = plFreshVar () in let v10 = plFreshVar () in let v15 = plFreshVar () in 
  plUnify v8 (Jit.cons ((pl_callable "move" [| (Jit.cons ((pl_callable "+" [| v5; v15 |]) :> plTerm) Jit.nil); v10 |]) :> plTerm) v14) (fun alt -> flush_wakeups (fun alt ->
      (let kk186 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v10) (v2) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r115 [| v0; v1; v11 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v10) (v11) (v12) (v3) (v6) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> plUnify v15 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk186 alt) alt
 | None -> !r69 [| v15; ((pl_callable "+" [| v0; v4 |]) :> plTerm) |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk186 alt) alt))) alt) alt


(* ==========================================================================
   user:uninit/6

   %% clause 0:  uninit(V0,V1,V2,V3,V4,V5):-(my_compound(V1),V4=V14),(!,V14=V13),V13=[move(V12^h,V0)|V11],(termtag(V1,V12),V11=V10),unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6),incl(V0,V7,V3),V6=V5.
   %% clause 1:  uninit(V0,V1,V2,V3,V4,V5):-(atomic(V1),V4=V8),(!,V8=V7),V7=[move(tatm^V1,V0)|V6],incl(V0,V2,V3),V6=V5.
   %% clause 2:  uninit(V0,V1,V2,V3,V4,V5):-(var(V1),V4=V7),(!,V7=V6),unify_var(V0,V1,V2,V3,V6,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p10_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p10_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)

(* clause 0:  uninit(V0,V1,V2,V3,V4,V5):-(my_compound(V1),V4=V14),(!,V14=V13),V13=[move(V12^h,V0)|V11],(termtag(V1,V12),V11=V10),unify_block(nonlast,V1,V8,V2,V7,V9,V10,V6),incl(V0,V7,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p10_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v9 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v14 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k77 |]) :> plTerm); v0 |]) :> plTerm) v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k76) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v14 v13 (fun alt -> flush_wakeups (fun alt ->
      plUnify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k77 |]) :> plTerm); v0 |]) :> plTerm) v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v11 v10 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k76) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)

(* clause 1:  uninit(V0,V1,V2,V3,V4,V5):-(atomic(V1),V4=V8),(!,V8=V7),V7=[move(tatm^V1,V0)|V6],incl(V0,V2,V3),V6=V5. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p10_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let kk79 = (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k78; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      plUnify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k78; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v6 v5 cc alt) alt) alt else plFail alt)) alt) alt) alt) alt), cp)))) alt) alt) in (if s38 [| v1 |] ctx alt then kk79 alt else plFail alt))

(* clause 2:  uninit(V0,V1,V2,V3,V4,V5):-(var(V1),V4=V7),(!,V7=V6),unify_var(V0,V1,V2,V3,V6,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p10_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p10_c2_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c2_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (let kk80 = (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) in (if s10 [| v1 |] ctx alt then kk80 alt else plFail alt))


(* ==========================================================================
   user:unify/6

   %% clause 0:  unify(V0,V1,V2,V3,V4,V5):-(\+in(V0,V2),V4=V7),(!,V7=V6),uninit(V0,V1,V2,V3,V6,V5).
   %% clause 1:  unify(V0,V1,V2,V3,V4,V5):-(in(V0,V2),V4=V8),(!,V8=V7),init(V0,V1,V2,V3,nonlast,V6,V7,V5).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p22_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)

(* clause 0:  unify(V0,V1,V2,V3,V4,V5):-(\+in(V0,V2),V4=V7),(!,V7=V6),uninit(V0,V1,V2,V3,V6,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p22_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in 
  (let alt149 = alt in let alt = plPushAlt (fun alt ->
      plUnify v4 v7 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v7 v6 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt149 in let cut148 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt149; plFail alt149) alt) alt else plFail alt))

(* clause 1:  unify(V0,V1,V2,V3,V4,V5):-(in(V0,V2),V4=V8),(!,V8=V7),init(V0,V1,V2,V3,nonlast,V6,V7,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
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
  p22_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 v8 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k151) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v8 v7 (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k151) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt), cp)))) alt) alt) alt) alt else plFail alt)


(* ==========================================================================
   user:u/4

   %% clause 0:  u(V0,V1,V2,V3):-unify(V0,V1,V2,V4,V3,[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p14_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  u(V0,V1,V2,V3):-unify(V0,V1,V2,V4,V3,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: V3 *)
  let v3 = a3 in
  p14_c0_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v0) (v1) (v2) (v4) (v3) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-u(V3,[1,V4],[V3],V2),size(V2,0,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-u(V3,[1,V4],[V3],V2),size(V2,0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v3) ((Jit.cons k84 (Jit.cons v4 Jit.nil))) ((Jit.cons v3 Jit.nil)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (k82) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p27 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p27_c0 a0 ctx cc alt

(* clause 0:  data(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p27_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "cad07ea92ea025bdf0de36d529d45728" (fun () ->
  let batch = "cad07ea92ea025bdf0de36d529d45728" in
  Jit.install batch "user" "in_2" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init" 8 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "in" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "incl" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "termtag" 2 (fun args ctx cc alt -> p4 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "incl_3" 5 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "my_compound" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "make_word" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "init_var" 5 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unify_block" 8 (fun args ctx cc alt -> p9 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "uninit" 6 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unify_readmode" 7 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "unify_args" 10 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "u" 4 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "incl_2" 3 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "block_args" 11 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "structure" 1 (fun args ctx cc alt -> p17 args.(0) ctx cc alt);
  Jit.install batch "user" "unify_var" 6 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "cons" 1 (fun args ctx cc alt -> p19 args.(0) ctx cc alt);
  Jit.install batch "user" "size_args" 5 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) args.(3) args.(4) ctx cc alt);
  Jit.install batch "user" "unify_writemode" 7 (fun args ctx cc alt -> p21 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "unify" 6 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "block" 8 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "make_slots" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "unify_arg" 10 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) ctx cc alt);
  Jit.install batch "user" "add" 3 (fun args ctx cc alt -> p26 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p27 args.(0) ctx cc alt);
  Jit.install batch "user" "size" 3 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) ctx cc alt);
  ())
