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
let k7 : plTerm = (`Atom "fail" : plTerm)
let s13 = Jit.find_semidet "user" "nonvar" 1
let s17 = Jit.find_semidet "user" "var" 1
let r18 = Jit.find_ref "user" "compare" 3
(* tstr *)
let k19 : plTerm = (`Atom "tstr" : plTerm)
(* tstr *)
let k20 : plTerm = (`Atom "tstr" : plTerm)
(* tlst *)
let k21 : plTerm = (`Atom "tlst" : plTerm)
(* tlst *)
let k22 : plTerm = (`Atom "tlst" : plTerm)
let r23 = Jit.find_ref "user" "atomic" 1
(* tatm *)
let k24 : plTerm = (`Atom "tatm" : plTerm)
(* tatm *)
let k25 : plTerm = (`Atom "tatm" : plTerm)
let r26 = Jit.find_ref "user" "var" 1
(* tvar *)
let k27 : plTerm = (`Atom "tvar" : plTerm)
(* tvar *)
let k28 : plTerm = (`Atom "tvar" : plTerm)
(* < *)
let k29 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k34 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k35 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k38 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k39 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k41 : plTerm = (`Atom ">" : plTerm)
let s45 = Jit.find_semidet "user" "atomic" 1
(* h *)
let k49 : plTerm = (`Atom "h" : plTerm)
(* h *)
let k51 : plTerm = (`Atom "h" : plTerm)
(* h *)
let k52 : plTerm = (`Atom "h" : plTerm)
(* h *)
let k53 : plTerm = (`Atom "h" : plTerm)
(* tatm *)
let k57 : plTerm = (`Atom "tatm" : plTerm)
(* tatm *)
let k59 : plTerm = (`Atom "tatm" : plTerm)
(* tatm *)
let k60 : plTerm = (`Atom "tatm" : plTerm)
(* tvar *)
let k61 : plTerm = (`Atom "tvar" : plTerm)
(* h *)
let k62 : plTerm = (`Atom "h" : plTerm)
(* 0 *)
let k72 : plTerm = (plIntTerm 0)
(* 0 *)
let k73 : plTerm = (plIntTerm 0)
(* h *)
let k74 : plTerm = (`Atom "h" : plTerm)
(* last *)
let k77 : plTerm = (`Atom "last" : plTerm)
(* last *)
let k78 : plTerm = (`Atom "last" : plTerm)
(* 0 *)
let k79 : plTerm = (plIntTerm 0)
(* 0 *)
let k80 : plTerm = (plIntTerm 0)
let o83 = Jit.op1 "-"
(* 0 *)
let k84 : plTerm = (plIntTerm 0)
(* 0 *)
let k85 : plTerm = (plIntTerm 0)
(* h *)
let k86 : plTerm = (`Atom "h" : plTerm)
(* nonlast *)
let k89 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k90 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k91 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k92 : plTerm = (`Atom "nonlast" : plTerm)
(* h *)
let k94 : plTerm = (`Atom "h" : plTerm)
(* tatm *)
let k98 : plTerm = (`Atom "tatm" : plTerm)
(* 0 *)
let k106 : plTerm = (plIntTerm 0)
(* 0 *)
let k107 : plTerm = (plIntTerm 0)
(* 1 *)
let k108 : plTerm = (plIntTerm 1)
(* 1 *)
let k109 : plTerm = (plIntTerm 1)
(* 1 *)
let k110 : plTerm = (plIntTerm 1)
(* 0 *)
let k111 : plTerm = (plIntTerm 0)
(* 1 *)
let k112 : plTerm = (plIntTerm 1)
(* 0 *)
let k113 : plTerm = (plIntTerm 0)
let s116 = Jit.find_semidet "user" "functor" 3
(* tatm *)
let k117 : plTerm = (`Atom "tatm" : plTerm)
(* fail *)
let k118 : plTerm = (`Atom "fail" : plTerm)
(* 1 *)
let k122 : plTerm = (plIntTerm 1)
(* 2 *)
let k123 : plTerm = (plIntTerm 2)
(* -1 *)
let k124 : plTerm = (plIntTerm (-1))
(* 1 *)
let k125 : plTerm = (plIntTerm 1)
(* 2 *)
let k126 : plTerm = (plIntTerm 2)
(* -1 *)
let k127 : plTerm = (plIntTerm (-1))
(* tatm *)
let k130 : plTerm = (`Atom "tatm" : plTerm)
(* fail *)
let k131 : plTerm = (`Atom "fail" : plTerm)
let k137 : plTerm = (Jit.me_cmp ">")
(* last *)
let k138 : plTerm = (`Atom "last" : plTerm)
(* last *)
let k139 : plTerm = (`Atom "last" : plTerm)
let o145 = Jit.op2 "+"
let k146 : is_number = (Jit.num_const (plIntTerm 1))
let k147 : Z.t = (Z.of_string "1")
(* nonlast *)
let k148 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k149 : plTerm = (`Atom "nonlast" : plTerm)
let k153 : plTerm = (Jit.me_cmp "<")
let k158 : plTerm = (Jit.me_cmp ">")
let s161 = Jit.find_semidet "user" "arg" 3
let k170 : is_number = (Jit.num_const (plIntTerm 1))
let k171 : Z.t = (Z.of_string "1")
let k177 : plTerm = (Jit.me_cmp "<")
(* fail *)
let k182 : plTerm = (`Atom "fail" : plTerm)
(* [h-1] *)
let k195 : plTerm = (Jit.cons_chain [((pl_callable "-" [| (`Atom "h" : plTerm); (plIntTerm 1) |]) :> plTerm)] (`Nil () : plTerm))
(* add(1,h) *)
let k196 : plTerm = ((pl_callable "add" [| (plIntTerm 1); (`Atom "h" : plTerm) |]) :> plTerm)
(* tvar^h *)
let k197 : plTerm = ((pl_callable "^" [| (`Atom "tvar" : plTerm); (`Atom "h" : plTerm) |]) :> plTerm)
(* tvar^h *)
let k198 : plTerm = ((pl_callable "^" [| (`Atom "tvar" : plTerm); (`Atom "h" : plTerm) |]) :> plTerm)
let k209 : plTerm = (Jit.me_cmp ">")
let k212 : is_number = (Jit.num_const (plIntTerm 1))
let k213 : Z.t = (Z.of_string "1")
let k219 : plTerm = (Jit.me_cmp "=<")
(* h *)
let k221 : plTerm = (`Atom "h" : plTerm)
(* tatm *)
let k225 : plTerm = (`Atom "tatm" : plTerm)
(* nonlast *)
let k233 : plTerm = (`Atom "nonlast" : plTerm)
(* nonlast *)
let k234 : plTerm = (`Atom "nonlast" : plTerm)
(* 1 *)
let k237 : plTerm = (plIntTerm 1)
(* 1 *)
let k238 : plTerm = (plIntTerm 1)
(* 1 *)
let k239 : plTerm = (plIntTerm 1)
(* 1 *)
let k240 : plTerm = (plIntTerm 1)
let k243 : is_number = (Jit.num_const (plIntTerm 1))
let k244 : Z.t = (Z.of_string "1")
let k246 : is_number = (Jit.num_const (plIntTerm 1))
let k247 : Z.t = (Z.of_string "1")
(* tatm *)
let k249 : plTerm = (`Atom "tatm" : plTerm)
(* h *)
let k250 : plTerm = (`Atom "h" : plTerm)
(* 1 *)
let k254 : plTerm = (plIntTerm 1)
(* 2 *)
let k255 : plTerm = (plIntTerm 2)
(* 1 *)
let k256 : plTerm = (plIntTerm 1)
(* 2 *)
let k257 : plTerm = (plIntTerm 2)
(* 1 *)
let k258 : plTerm = (plIntTerm 1)
(* 2 *)
let k259 : plTerm = (plIntTerm 2)
(* 1 *)
let k260 : plTerm = (plIntTerm 1)
(* 2 *)
let k261 : plTerm = (plIntTerm 2)
let k264 : is_number = (Jit.num_const (plIntTerm 2))
let k265 : Z.t = (Z.of_string "2")
let k274 : plTerm = (Jit.me_cmp ">")
let k277 : is_number = (Jit.num_const (plIntTerm 1))
let k278 : Z.t = (Z.of_string "1")
let k280 : is_number = (Jit.num_const (plIntTerm 1))
let k281 : Z.t = (Z.of_string "1")
(* h *)
let k282 : plTerm = (`Atom "h" : plTerm)
let k290 : plTerm = (Jit.me_cmp "=<")
(* 1 *)
let k295 : plTerm = (plIntTerm 1)
(* 1 *)
let k296 : plTerm = (plIntTerm 1)
(* 1 *)
let k297 : plTerm = (plIntTerm 1)
(* 1 *)
let k298 : plTerm = (plIntTerm 1)
(* 1 *)
let k303 : plTerm = (plIntTerm 1)
(* 2 *)
let k304 : plTerm = (plIntTerm 2)
(* 1 *)
let k305 : plTerm = (plIntTerm 1)
(* 2 *)
let k306 : plTerm = (plIntTerm 2)
(* 2 *)
let k307 : plTerm = (plIntTerm 2)
(* 2 *)
let k308 : plTerm = (plIntTerm 2)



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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r18 [| v3; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
        (let h154 = head_of_CONS c and t155 = tail_of_CONS c in
        match Jit.unify_sync v0 h154 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t155 Jit.nil with (Fail | Slow) as st -> st | Ok ->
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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r18 [| v4; v2; v1 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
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
  match Jit.match_atomic a0 k29 with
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
        (let h30 = head_of_CONS c and t31 = tail_of_CONS c in
        match Jit.unify_sync v0 h30 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t31 with
          | #is_CONS as c ->
              (let h32 = head_of_CONS c and t33 = tail_of_CONS c in
              match Jit.unify_sync v1 h32 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 t33 with (Fail | Slow) as st -> st | Ok ->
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
  Jit.unify a0 k34 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v0 (Jit.cons v1 v2)) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  incl_3(=,V0,V1,V2,[V1|V2]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k35 with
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
        (let h36 = head_of_CONS c and t37 = tail_of_CONS c in
        match Jit.unify_sync v1 h36 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 t37 with (Fail | Slow) as st -> st | Ok ->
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
  Jit.unify a0 k38 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v2) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  incl_3(>,V0,V1,V2,[V1|V3]):-incl_2(V2,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 a3 a4 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 a3 a4 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k39 with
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
        (let h40 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h40 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  Jit.unify a0 k41 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt) alt) alt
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
  (let kk46 = (fun alt ->
      (let alt43 = alt in let alt = plPushAlt cc alt43 in let cut42 = alt in (let kk44 = (fun _ -> scc_prune alt43; plFail alt43) in (if s45 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk44 alt | _ -> flush_wakeups kk44 alt) else plFail alt)))) in (if s13 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk46 alt | _ -> flush_wakeups kk46 alt) else plFail alt))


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
      (let alt180 = alt in let alt = plPushAlt cc alt180 in let cut179 = alt in (let kk181 = (fun _ -> scc_prune alt180; plFail alt180) in (if pl_unify v0 (Jit.cons v2 v1) ctx alt then (match !pending_wakeups with [] -> kk181 alt | _ -> flush_wakeups kk181 alt) else plFail alt)))) alt) alt else plFail alt)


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
  (let kk206 = (fun alt ->
      (if pl_unify v0 (Jit.cons v2 v1) ctx alt then cc alt else plFail alt)) in (if s13 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk206 alt | _ -> flush_wakeups kk206 alt) else plFail alt))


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
      (let kk184 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk183 = (fun alt ->
      (if pl_unify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k182 |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk183 alt | _ -> flush_wakeups kk183 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk183 = (fun alt ->
      (if pl_unify v5 (Jit.cons ((pl_callable "unify" [| v0; v1; k182 |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk183 alt | _ -> flush_wakeups kk183 alt) else plFail alt))), cp)))) in (if pl_unify v3 v6 ctx alt then (match !pending_wakeups with [] -> kk184 alt | _ -> flush_wakeups kk184 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)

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
      (let alt189 = alt in let alt = plPushAlt (fun alt ->
      (let kk187 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk186 = (fun alt ->
      (let kk185 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk185 alt | _ -> flush_wakeups kk185 alt) else plFail alt))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk186 alt | _ -> flush_wakeups kk186 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk186 = (fun alt ->
      (let kk185 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v0; v1 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk185 alt | _ -> flush_wakeups kk185 alt) else plFail alt))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk186 alt | _ -> flush_wakeups kk186 alt) else plFail alt))), cp)))) in (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk187 alt | _ -> flush_wakeups kk187 alt) else plFail alt))) alt189 in let cut188 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt189; plFail alt189) alt) alt else plFail alt))) alt) alt else plFail alt)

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
  (let alt194 = alt in let alt = plPushAlt (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk192 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk191 = (fun alt ->
      (let kk190 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk190 alt | _ -> flush_wakeups kk190 alt) else plFail alt))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk191 alt | _ -> flush_wakeups kk191 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk191 = (fun alt ->
      (let kk190 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 (Jit.cons ((pl_callable "move" [| v1; v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk190 alt | _ -> flush_wakeups kk190 alt) else plFail alt))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk191 alt | _ -> flush_wakeups kk191 alt) else plFail alt))), cp)))) in (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk192 alt | _ -> flush_wakeups kk192 alt) else plFail alt))) alt) alt else plFail alt)) alt194 in let cut193 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt194; plFail alt194) alt) alt else plFail alt))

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
  (let alt205 = alt in let alt = plPushAlt (fun alt ->
      (let alt203 = alt in let alt = plPushAlt (fun alt ->
      (let kk201 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk200 = (fun alt ->
      (let kk199 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v8 (Jit.cons ((pl_callable "move" [| k198; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k197; v1 |]) :> plTerm) (Jit.cons k196 (Jit.cons ((pl_callable "move" [| v1; k195 |]) :> plTerm) v6)))) ctx alt then (match !pending_wakeups with [] -> kk199 alt | _ -> flush_wakeups kk199 alt) else plFail alt))) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk200 alt | _ -> flush_wakeups kk200 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk200 = (fun alt ->
      (let kk199 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v8 (Jit.cons ((pl_callable "move" [| k198; v0 |]) :> plTerm) (Jit.cons ((pl_callable "move" [| k197; v1 |]) :> plTerm) (Jit.cons k196 (Jit.cons ((pl_callable "move" [| v1; k195 |]) :> plTerm) v6)))) ctx alt then (match !pending_wakeups with [] -> kk199 alt | _ -> flush_wakeups kk199 alt) else plFail alt))) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk200 alt | _ -> flush_wakeups kk200 alt) else plFail alt))), cp)))) in (if pl_unify v4 v9 ctx alt then (match !pending_wakeups with [] -> kk201 alt | _ -> flush_wakeups kk201 alt) else plFail alt))) alt203 in let cut202 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt203; plFail alt203) alt) alt else plFail alt))) alt205 in let cut204 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt205; plFail alt205) alt) alt else plFail alt))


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
  match Jit.match_atomic a1 k19 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 ctx cc alt | Ok ->
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k20 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt) alt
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
  match Jit.match_atomic a1 k21 with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 ctx cc alt | Ok ->
  p4_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k22 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 ctx cc alt) alt) alt) alt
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
  match Jit.match_atomic a1 k24 with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 ctx cc alt | Ok ->
  p4_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k25 (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r23 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  termtag(V0,tvar):-var(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: tvar *)
  match Jit.match_atomic a1 k27 with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 ctx cc alt | Ok ->
  p4_c3_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k28 (fun alt -> flush_wakeups (fun alt -> p4_c3_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r26 [| v0 |] { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
    | `Compound2 ("^", v2, x47) ->
        (let st = match pl_deref x47 with
          | `Compound2 ("+", x48, x50) ->
              (match Jit.match_atomic x48 k49 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x50 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "+" [| k51; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "+" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| v2; ((pl_callable "+" [| k52; v1 |]) :> plTerm) |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "^" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "^" [| v2; ((pl_callable "+" [| k53; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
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
  (let kk54 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s17 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk54 alt | _ -> flush_wakeups kk54 alt) else plFail alt))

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
    | `Compound2 ("^", x56, x58) ->
        (match Jit.match_atomic x56 k57 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x58 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "^" [| k59; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "^" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p7_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p7_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "^" [| k60; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p7_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c2_body v0 v1 (ctx:pl_context) cc alt =
  (let kk55 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s45 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk55 alt | _ -> flush_wakeups kk55 alt) else plFail alt))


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
  (let kk67 = (fun alt ->
      (let alt66 = alt in let alt = plPushAlt (fun alt ->
      (let kk64 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk63 = (fun alt ->
      (if pl_unify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k61; ((pl_callable "+" [| k62; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk63 alt | _ -> flush_wakeups kk63 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk63 = (fun alt ->
      (if pl_unify v5 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k61; ((pl_callable "+" [| k62; v1 |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) v4) ctx alt then cc alt else plFail alt)) in (if pl_unify v6 v5 ctx alt then (match !pending_wakeups with [] -> kk63 alt | _ -> flush_wakeups kk63 alt) else plFail alt))), cp)))) in (if pl_unify v3 v6 ctx alt then (match !pending_wakeups with [] -> kk64 alt | _ -> flush_wakeups kk64 alt) else plFail alt))) alt66 in let cut65 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt66; plFail alt66) alt) alt else plFail alt))) in (if s17 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk67 alt | _ -> flush_wakeups kk67 alt) else plFail alt))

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
  (let kk69 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk68 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk68 alt | _ -> flush_wakeups kk68 alt) else plFail alt))) alt) alt else plFail alt)) in (if s17 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk69 alt | _ -> flush_wakeups kk69 alt) else plFail alt))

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
  (let kk71 = (fun alt ->
      (let kk70 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk70 alt | _ -> flush_wakeups kk70 alt) else plFail alt))) in (if s13 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk71 alt | _ -> flush_wakeups kk71 alt) else plFail alt))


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
  (let kk273 = (fun alt ->
      (let kk272 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v5 v7 ctx alt then (match !pending_wakeups with [] -> kk272 alt | _ -> flush_wakeups kk272 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk273 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k274 v1) in let n1 = (BasicArithmetic.num ~me:k274 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k274 n1 (>) n2 then kk273 alt else plFail alt) in general ()))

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
  (let kk289 = (fun alt ->
      (let kk288 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk287 = (fun alt ->
      (let kk286 = (fun alt ->
      (let kk285 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk284 = (fun alt ->
      (let kk283 = (fun alt ->
      (let kk279 = (fun alt ->
      (let kk276 = (fun alt ->
      (let kk275 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk275 alt | _ -> flush_wakeups kk275 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k278) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v10 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk276 alt | _ -> flush_wakeups kk276 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k277 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v10 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk276 alt | _ -> flush_wakeups kk276 alt) else plFail alt) in general ()))) in (match (try Some (Z.add (Jit.int_of v3) k281) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v11 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk279 alt | _ -> flush_wakeups kk279 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k280 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v11 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk279 alt | _ -> flush_wakeups kk279 alt) else plFail alt) in general ()))) in (if pl_unify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k282; v3 |]) :> plTerm) Jit.nil) |]) :> plTerm) v14) ctx alt then (match !pending_wakeups with [] -> kk283 alt | _ -> flush_wakeups kk283 alt) else plFail alt))) in (if pl_unify v17 v16 ctx alt then (match !pending_wakeups with [] -> kk284 alt | _ -> flush_wakeups kk284 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk285 alt | _ -> flush_wakeups kk285 alt) else plFail alt))) in (if s161 [| v0; v2; v18 |] ctx alt then (match !pending_wakeups with [] -> kk286 alt | _ -> flush_wakeups kk286 alt) else plFail alt))) in (if pl_unify v21 v20 ctx alt then (match !pending_wakeups with [] -> kk287 alt | _ -> flush_wakeups kk287 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk287 = (fun alt ->
      (let kk286 = (fun alt ->
      (let kk285 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v18) (v3) (v6) (v19) (v17) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v18) (v6) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v18) (v5) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk284 = (fun alt ->
      (let kk283 = (fun alt ->
      (let kk279 = (fun alt ->
      (let kk276 = (fun alt ->
      (let kk275 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v10) (v1) (v2) (v11) (v4) (v12) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk275 alt | _ -> flush_wakeups kk275 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k278) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v10 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk276 alt | _ -> flush_wakeups kk276 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k277 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v10 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk276 alt | _ -> flush_wakeups kk276 alt) else plFail alt) in general ()))) in (match (try Some (Z.add (Jit.int_of v3) k281) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v11 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk279 alt | _ -> flush_wakeups kk279 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k280 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v11 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk279 alt | _ -> flush_wakeups kk279 alt) else plFail alt) in general ()))) in (if pl_unify v16 (Jit.cons ((pl_callable "move" [| v15; (Jit.cons ((pl_callable "+" [| k282; v3 |]) :> plTerm) Jit.nil) |]) :> plTerm) v14) ctx alt then (match !pending_wakeups with [] -> kk283 alt | _ -> flush_wakeups kk283 alt) else plFail alt))) in (if pl_unify v17 v16 ctx alt then (match !pending_wakeups with [] -> kk284 alt | _ -> flush_wakeups kk284 alt) else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk285 alt | _ -> flush_wakeups kk285 alt) else plFail alt))) in (if s161 [| v0; v2; v18 |] ctx alt then (match !pending_wakeups with [] -> kk286 alt | _ -> flush_wakeups kk286 alt) else plFail alt))) in (if pl_unify v21 v20 ctx alt then (match !pending_wakeups with [] -> kk287 alt | _ -> flush_wakeups kk287 alt) else plFail alt))), cp)))) in (if pl_unify v8 v21 ctx alt then (match !pending_wakeups with [] -> kk288 alt | _ -> flush_wakeups kk288 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk289 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k290 v1) in let n1 = (BasicArithmetic.num ~me:k290 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k290 n1 (<=) n2 then kk289 alt else plFail alt) in general ()))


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
      (let kk253 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk252 = (fun alt ->
      (let kk251 = (fun alt ->
      (let kk248 = (fun alt ->
      (let kk245 = (fun alt ->
      (let kk242 = (fun alt ->
      (let kk241 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k240) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k238) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk241 alt | _ -> flush_wakeups kk241 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k244) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v13 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk242 alt | _ -> flush_wakeups kk242 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k243 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v13 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk242 alt | _ -> flush_wakeups kk242 alt) else plFail alt) in general ()))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k247) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk245 alt | _ -> flush_wakeups kk245 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v8) in o145 ~me:Jit.me_is n1 n2) in let n2 = k246 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk245 alt | _ -> flush_wakeups kk245 alt) else plFail alt) in general ()))) in (if s116 [| v0; v16; v8 |] ctx alt then (match !pending_wakeups with [] -> kk248 alt | _ -> flush_wakeups kk248 alt) else plFail alt))) in (if pl_unify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k249; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k250; v1 |]) :> plTerm) Jit.nil) |]) :> plTerm) v15) ctx alt then (match !pending_wakeups with [] -> kk251 alt | _ -> flush_wakeups kk251 alt) else plFail alt))) in (if pl_unify v18 v17 ctx alt then (match !pending_wakeups with [] -> kk252 alt | _ -> flush_wakeups kk252 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk252 = (fun alt ->
      (let kk251 = (fun alt ->
      (let kk248 = (fun alt ->
      (let kk245 = (fun alt ->
      (let kk242 = (fun alt ->
      (let kk241 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k240) (v8) (v0) (v13) (v10) (v3) (v11) (v14) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k238) (v8) (v0) (v9) (v2) (v10) (v11) (v4) (v5) (v12) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk241 alt | _ -> flush_wakeups kk241 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k244) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v13 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk242 alt | _ -> flush_wakeups kk242 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k243 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v13 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk242 alt | _ -> flush_wakeups kk242 alt) else plFail alt) in general ()))) in (match (try Some (Z.add (Z.add (Jit.int_of v1) (Jit.int_of v8)) k247) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v9 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk245 alt | _ -> flush_wakeups kk245 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v8) in o145 ~me:Jit.me_is n1 n2) in let n2 = k246 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v9 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk245 alt | _ -> flush_wakeups kk245 alt) else plFail alt) in general ()))) in (if s116 [| v0; v16; v8 |] ctx alt then (match !pending_wakeups with [] -> kk248 alt | _ -> flush_wakeups kk248 alt) else plFail alt))) in (if pl_unify v17 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k249; ((pl_callable "/" [| v16; v8 |]) :> plTerm) |]) :> plTerm); (Jit.cons ((pl_callable "+" [| k250; v1 |]) :> plTerm) Jit.nil) |]) :> plTerm) v15) ctx alt then (match !pending_wakeups with [] -> kk251 alt | _ -> flush_wakeups kk251 alt) else plFail alt))) in (if pl_unify v18 v17 ctx alt then (match !pending_wakeups with [] -> kk252 alt | _ -> flush_wakeups kk252 alt) else plFail alt))), cp)))) in (if pl_unify v6 v18 ctx alt then (match !pending_wakeups with [] -> kk253 alt | _ -> flush_wakeups kk253 alt) else plFail alt))) alt) alt else plFail alt)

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
      (let kk267 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk266 = (fun alt ->
      (let kk263 = (fun alt ->
      (let kk262 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k260) (k261) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k256) (k257) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk262 alt | _ -> flush_wakeups kk262 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k265) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk263 alt | _ -> flush_wakeups kk263 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k264 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk263 alt | _ -> flush_wakeups kk263 alt) else plFail alt) in general ()))) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk266 alt | _ -> flush_wakeups kk266 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk266 = (fun alt ->
      (let kk263 = (fun alt ->
      (let kk262 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (k260) (k261) (v0) (v1) (v9) (v3) (v10) (v12) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (k256) (k257) (v0) (v8) (v2) (v9) (v10) (v4) (v5) (v11) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk262 alt | _ -> flush_wakeups kk262 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v1) k265) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk263 alt | _ -> flush_wakeups kk263 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k264 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk263 alt | _ -> flush_wakeups kk263 alt) else plFail alt) in general ()))) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk266 alt | _ -> flush_wakeups kk266 alt) else plFail alt))), cp)))) in (if pl_unify v6 v14 ctx alt then (match !pending_wakeups with [] -> kk267 alt | _ -> flush_wakeups kk267 alt) else plFail alt))) alt) alt else plFail alt)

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
  (let kk269 = (fun alt ->
      (let kk268 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk268 alt | _ -> flush_wakeups kk268 alt) else plFail alt))) in (if s45 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk269 alt | _ -> flush_wakeups kk269 alt) else plFail alt))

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
  (let kk271 = (fun alt ->
      (let kk270 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk270 alt | _ -> flush_wakeups kk270 alt) else plFail alt))) in (if s17 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk271 alt | _ -> flush_wakeups kk271 alt) else plFail alt))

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
  (let kk157 = (fun alt ->
      (let kk156 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v5 v7 ctx alt then (match !pending_wakeups with [] -> kk156 alt | _ -> flush_wakeups kk156 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk157 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k158 v1) in let n1 = (BasicArithmetic.num ~me:k158 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k158 n1 (>) n2 then kk157 alt else plFail alt) in general ()))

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
        (let h166 = head_of_CONS c and t167 = tail_of_CONS c in
        match Jit.unify_sync v3 h166 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t167 Jit.nil with (Fail | Slow) as st -> st | Ok ->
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
  (let kk165 = (fun alt ->
      (let kk164 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk163 = (fun alt ->
      (let kk162 = (fun alt ->
      (let kk160 = (fun alt ->
      (let kk159 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk159 alt | _ -> flush_wakeups kk159 alt) else plFail alt))) in (if s161 [| v0; v2; v11 |] ctx alt then (match !pending_wakeups with [] -> kk160 alt | _ -> flush_wakeups kk160 alt) else plFail alt))) in (if pl_unify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) ctx alt then (match !pending_wakeups with [] -> kk162 alt | _ -> flush_wakeups kk162 alt) else plFail alt))) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk163 alt | _ -> flush_wakeups kk163 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk163 = (fun alt ->
      (let kk162 = (fun alt ->
      (let kk160 = (fun alt ->
      (let kk159 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v11) (v3) (v4) (v5) (v6) (v7) (v12) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk159 alt | _ -> flush_wakeups kk159 alt) else plFail alt))) in (if s161 [| v0; v2; v11 |] ctx alt then (match !pending_wakeups with [] -> kk160 alt | _ -> flush_wakeups kk160 alt) else plFail alt))) in (if pl_unify v14 (Jit.cons ((pl_callable "label" [| v8 |]) :> plTerm) v13) ctx alt then (match !pending_wakeups with [] -> kk162 alt | _ -> flush_wakeups kk162 alt) else plFail alt))) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk163 alt | _ -> flush_wakeups kk163 alt) else plFail alt))), cp)))) in (if pl_unify v9 v15 ctx alt then (match !pending_wakeups with [] -> kk164 alt | _ -> flush_wakeups kk164 alt) else plFail alt))) in (if pl_unify v0 v1 ctx alt then (match !pending_wakeups with [] -> kk165 alt | _ -> flush_wakeups kk165 alt) else plFail alt))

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
        (let h178 = head_of_CONS c and v5 = tail_of_CONS c in
        match Jit.unify_sync v3 h178 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (let kk176 = (fun alt ->
      (let kk175 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk174 = (fun alt ->
      (let kk173 = (fun alt ->
      (let kk172 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk169 = (fun alt ->
      (let kk168 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk168 alt | _ -> flush_wakeups kk168 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k171) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v11 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k170 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v11 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v19 v18 ctx alt then (match !pending_wakeups with [] -> kk172 alt | _ -> flush_wakeups kk172 alt) else plFail alt))) in (if s161 [| v0; v2; v16 |] ctx alt then (match !pending_wakeups with [] -> kk173 alt | _ -> flush_wakeups kk173 alt) else plFail alt))) in (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk174 alt | _ -> flush_wakeups kk174 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk174 = (fun alt ->
      (let kk173 = (fun alt ->
      (let kk172 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v16) (v3) (v12) (v6) (v13) (v17) (v18) (v15) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk169 = (fun alt ->
      (let kk168 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v11) (v1) (v2) (v12) (v4) (v5) (v13) (v7) (v8) (v14) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk168 alt | _ -> flush_wakeups kk168 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k171) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v11 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k170 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v11 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk169 alt | _ -> flush_wakeups kk169 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v19 v18 ctx alt then (match !pending_wakeups with [] -> kk172 alt | _ -> flush_wakeups kk172 alt) else plFail alt))) in (if s161 [| v0; v2; v16 |] ctx alt then (match !pending_wakeups with [] -> kk173 alt | _ -> flush_wakeups kk173 alt) else plFail alt))) in (if pl_unify v20 v19 ctx alt then (match !pending_wakeups with [] -> kk174 alt | _ -> flush_wakeups kk174 alt) else plFail alt))), cp)))) in (if pl_unify v9 v20 ctx alt then (match !pending_wakeups with [] -> kk175 alt | _ -> flush_wakeups kk175 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk176 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k177 v1) in let n1 = (BasicArithmetic.num ~me:k177 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k177 n1 (<) n2 then kk176 alt else plFail alt) in general ()))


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
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v0) in o145 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())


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
      (let kk302 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk301 = (fun alt ->
      (let kk300 = (fun alt ->
      (let kk299 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k298) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k296) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk299 alt | _ -> flush_wakeups kk299 alt) else plFail alt))) in (if s116 [| v0; v8; v3 |] ctx alt then (match !pending_wakeups with [] -> kk300 alt | _ -> flush_wakeups kk300 alt) else plFail alt))) in (if pl_unify v9 v7 ctx alt then (match !pending_wakeups with [] -> kk301 alt | _ -> flush_wakeups kk301 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk301 = (fun alt ->
      (let kk300 = (fun alt ->
      (let kk299 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k298) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (v3) (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k296) (v3) (v0) (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk299 alt | _ -> flush_wakeups kk299 alt) else plFail alt))) in (if s116 [| v0; v8; v3 |] ctx alt then (match !pending_wakeups with [] -> kk300 alt | _ -> flush_wakeups kk300 alt) else plFail alt))) in (if pl_unify v9 v7 ctx alt then (match !pending_wakeups with [] -> kk301 alt | _ -> flush_wakeups kk301 alt) else plFail alt))), cp)))) in (if pl_unify v1 v9 ctx alt then (match !pending_wakeups with [] -> kk302 alt | _ -> flush_wakeups kk302 alt) else plFail alt))) alt) alt else plFail alt)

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
      (let kk310 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk309 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k308) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k305) (k306) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v5 v4 ctx alt then (match !pending_wakeups with [] -> kk309 alt | _ -> flush_wakeups kk309 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk309 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p26 (k308) (v4) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (k305) (k306) (v0) (v3) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v5 v4 ctx alt then (match !pending_wakeups with [] -> kk309 alt | _ -> flush_wakeups kk309 alt) else plFail alt))), cp)))) in (if pl_unify v1 v5 ctx alt then (match !pending_wakeups with [] -> kk310 alt | _ -> flush_wakeups kk310 alt) else plFail alt))) alt) alt else plFail alt)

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
  (let kk312 = (fun alt ->
      (let kk311 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v1 v3 ctx alt then (match !pending_wakeups with [] -> kk311 alt | _ -> flush_wakeups kk311 alt) else plFail alt))) in (if s45 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk312 alt | _ -> flush_wakeups kk312 alt) else plFail alt))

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
  (let kk314 = (fun alt ->
      (let kk313 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v3 v2 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v1 v3 ctx alt then (match !pending_wakeups with [] -> kk313 alt | _ -> flush_wakeups kk313 alt) else plFail alt))) in (if s17 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk314 alt | _ -> flush_wakeups kk314 alt) else plFail alt))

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
  (let kk208 = (fun alt ->
      (let kk207 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v5 v4 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v3 v5 ctx alt then (match !pending_wakeups with [] -> kk207 alt | _ -> flush_wakeups kk207 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk208 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k209 v1) in let n1 = (BasicArithmetic.num ~me:k209 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k209 n1 (>) n2 then kk208 alt else plFail alt) in general ()))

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
  (let kk218 = (fun alt ->
      (let kk217 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk216 = (fun alt ->
      (let kk215 = (fun alt ->
      (let kk214 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk211 = (fun alt ->
      (let kk210 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k213) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk211 alt | _ -> flush_wakeups kk211 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k212 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk211 alt | _ -> flush_wakeups kk211 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk214 alt | _ -> flush_wakeups kk214 alt) else plFail alt))) in (if s161 [| v0; v2; v8 |] ctx alt then (match !pending_wakeups with [] -> kk215 alt | _ -> flush_wakeups kk215 alt) else plFail alt))) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk216 alt | _ -> flush_wakeups kk216 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk216 = (fun alt ->
      (let kk215 = (fun alt ->
      (let kk214 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v8) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk211 = (fun alt ->
      (let kk210 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v5) (v1) (v2) (v6) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk210 alt | _ -> flush_wakeups kk210 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k213) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v5 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk211 alt | _ -> flush_wakeups kk211 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k212 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v5 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk211 alt | _ -> flush_wakeups kk211 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk214 alt | _ -> flush_wakeups kk214 alt) else plFail alt))) in (if s161 [| v0; v2; v8 |] ctx alt then (match !pending_wakeups with [] -> kk215 alt | _ -> flush_wakeups kk215 alt) else plFail alt))) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk216 alt | _ -> flush_wakeups kk216 alt) else plFail alt))), cp)))) in (if pl_unify v3 v11 ctx alt then (match !pending_wakeups with [] -> kk217 alt | _ -> flush_wakeups kk217 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk218 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k219 v1) in let n1 = (BasicArithmetic.num ~me:k219 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k219 n1 (<=) n2 then kk218 alt else plFail alt) in general ()))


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
  match Jit.match_atomic a0 k77 with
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
  Jit.unify a0 k78 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 (Jit.cons v4 v3) (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 v1 v2 v4 v3 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 v1 v2 v4 v3 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in let v8 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk76 = (fun alt ->
      (let kk75 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k73) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v8 (Jit.cons ((pl_callable "add" [| v1; k74 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) ctx alt then (match !pending_wakeups with [] -> kk75 alt | _ -> flush_wakeups kk75 alt) else plFail alt))) in (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk76 = (fun alt ->
      (let kk75 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k73) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v7 v6 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v8 (Jit.cons ((pl_callable "add" [| v1; k74 |]) :> plTerm) (Jit.cons ((pl_callable "jump" [| v4 |]) :> plTerm) v7)) ctx alt then (match !pending_wakeups with [] -> kk75 alt | _ -> flush_wakeups kk75 alt) else plFail alt))) in (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt))), cp)))

(* clause 1:  unify_block(nonlast,V0,V1,V2,V3,[V5|V4],V6,V7):-(!,V6=V11),V11=[add(V1,h)|V10],((size(V0,0,V1),V8is-V1),V10=V9),block(V0,V8,0,V2,V3,V4,V9,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
  (* arg 1: nonlast *)
  match Jit.match_atomic a0 k89 with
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
  Jit.unify a0 k90 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v5 v4) (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v0 v1 v2 v3 v5 v4 v6 v7 (ctx:pl_context) cc alt =
  let v9 = plFreshVar () in let v8 = plFreshVar () in let v10 = plFreshVar () in let v11 = plFreshVar () in 
  (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk88 = (fun alt ->
      (let kk87 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k85) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk82 = (fun alt ->
      (let kk81 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k80) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk81 alt | _ -> flush_wakeups kk81 alt) else plFail alt))) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk82 alt | _ -> flush_wakeups kk82 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o83 ~me:Jit.me_is n1) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk82 alt | _ -> flush_wakeups kk82 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v11 (Jit.cons ((pl_callable "add" [| v1; k86 |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk87 alt | _ -> flush_wakeups kk87 alt) else plFail alt))) in (if pl_unify v6 v11 ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk88 = (fun alt ->
      (let kk87 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (k85) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk82 = (fun alt ->
      (let kk81 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v8) (k80) (v2) (v3) (v4) (v9) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk81 alt | _ -> flush_wakeups kk81 alt) else plFail alt))) in (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v8 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk82 alt | _ -> flush_wakeups kk82 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in o83 ~me:Jit.me_is n1) in if pl_unify v8 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk82 alt | _ -> flush_wakeups kk82 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v11 (Jit.cons ((pl_callable "add" [| v1; k86 |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk87 alt | _ -> flush_wakeups kk87 alt) else plFail alt))) in (if pl_unify v6 v11 ctx alt then (match !pending_wakeups with [] -> kk88 alt | _ -> flush_wakeups kk88 alt) else plFail alt))), cp)))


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
      (let kk224 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk223 = (fun alt ->
      (let kk222 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk220 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk220 alt | _ -> flush_wakeups kk220 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k221 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk222 alt | _ -> flush_wakeups kk222 alt) else plFail alt))) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk223 alt | _ -> flush_wakeups kk223 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk223 = (fun alt ->
      (let kk222 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v11) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk220 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) (v7) (v2) (v8) (v4) (v9) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v10 v9 ctx alt then (match !pending_wakeups with [] -> kk220 alt | _ -> flush_wakeups kk220 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v12 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v11; k221 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v10) ctx alt then (match !pending_wakeups with [] -> kk222 alt | _ -> flush_wakeups kk222 alt) else plFail alt))) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk223 alt | _ -> flush_wakeups kk223 alt) else plFail alt))), cp)))) in (if pl_unify v5 v13 ctx alt then (match !pending_wakeups with [] -> kk224 alt | _ -> flush_wakeups kk224 alt) else plFail alt))) alt) alt else plFail alt)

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
  (let kk228 = (fun alt ->
      (let kk227 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk226 = (fun alt ->
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k225; v1 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v6) ctx alt then cc alt else plFail alt)) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk226 alt | _ -> flush_wakeups kk226 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk226 = (fun alt ->
      (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k225; v1 |]) :> plTerm); (Jit.cons v0 Jit.nil) |]) :> plTerm) v6) ctx alt then cc alt else plFail alt)) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk226 alt | _ -> flush_wakeups kk226 alt) else plFail alt))), cp)))) in (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk227 alt | _ -> flush_wakeups kk227 alt) else plFail alt))) in (if s45 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk228 alt | _ -> flush_wakeups kk228 alt) else plFail alt))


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
  (let kk12 = (fun alt ->
      (let kk11 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk10 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk9 = (fun alt ->
      (let kk8 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk6 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v8 v7 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v10 v8 ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k7 |]) :> plTerm) v10)) ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt))) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk10 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk9 = (fun alt ->
      (let kk8 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v0) (v1) (v2) (v4) (v5) (v11) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk6 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v1) (v2) (v3) (v5) (v9) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v8 v7 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v10 v8 ctx alt then (match !pending_wakeups with [] -> kk6 alt | _ -> flush_wakeups kk6 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v13 (Jit.cons ((pl_callable "deref" [| v0 |]) :> plTerm) (Jit.cons ((pl_callable "switch" [| v12; v0; (Jit.cons ((pl_callable "trail" [| v0 |]) :> plTerm) v11); v9; k7 |]) :> plTerm) v10)) ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt))) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk9 alt | _ -> flush_wakeups kk9 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v15 v14 ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt))), cp)))) in (if pl_unify v6 v15 ctx alt then (match !pending_wakeups with [] -> kk11 alt | _ -> flush_wakeups kk11 alt) else plFail alt))) in (if s13 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk12 alt | _ -> flush_wakeups kk12 alt) else plFail alt))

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
  (let kk16 = (fun alt ->
      (let kk15 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk14 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk14 alt | _ -> flush_wakeups kk14 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk14 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v8) (v7) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk14 alt | _ -> flush_wakeups kk14 alt) else plFail alt))), cp)))) in (if pl_unify v6 v9 ctx alt then (match !pending_wakeups with [] -> kk15 alt | _ -> flush_wakeups kk15 alt) else plFail alt))) in (if s17 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk16 alt | _ -> flush_wakeups kk16 alt) else plFail alt))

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
      (let kk121 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk120 = (fun alt ->
      (let kk119 = (fun alt ->
      (let kk115 = (fun alt ->
      (let kk114 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k112) (v7) (v1) (v2) (v3) (k113) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk114 alt | _ -> flush_wakeups kk114 alt) else plFail alt))) in (if s116 [| v1; v10; v7 |] ctx alt then (match !pending_wakeups with [] -> kk115 alt | _ -> flush_wakeups kk115 alt) else plFail alt))) in (if pl_unify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.nil); ((pl_callable "^" [| k117; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k118 |]) :> plTerm) v9) ctx alt then (match !pending_wakeups with [] -> kk119 alt | _ -> flush_wakeups kk119 alt) else plFail alt))) in (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk120 alt | _ -> flush_wakeups kk120 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk120 = (fun alt ->
      (let kk119 = (fun alt ->
      (let kk115 = (fun alt ->
      (let kk114 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k112) (v7) (v1) (v2) (v3) (k113) (v0) (v4) (v8) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v9 v8 ctx alt then (match !pending_wakeups with [] -> kk114 alt | _ -> flush_wakeups kk114 alt) else plFail alt))) in (if s116 [| v1; v10; v7 |] ctx alt then (match !pending_wakeups with [] -> kk115 alt | _ -> flush_wakeups kk115 alt) else plFail alt))) in (if pl_unify v11 (Jit.cons ((pl_callable "equal" [| (Jit.cons v0 Jit.nil); ((pl_callable "^" [| k117; ((pl_callable "/" [| v10; v7 |]) :> plTerm) |]) :> plTerm); k118 |]) :> plTerm) v9) ctx alt then (match !pending_wakeups with [] -> kk119 alt | _ -> flush_wakeups kk119 alt) else plFail alt))) in (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk120 alt | _ -> flush_wakeups kk120 alt) else plFail alt))), cp)))) in (if pl_unify v5 v12 ctx alt then (match !pending_wakeups with [] -> kk121 alt | _ -> flush_wakeups kk121 alt) else plFail alt))) alt) alt else plFail alt)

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
      (let kk129 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk128 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k125) (k126) (v1) (v2) (v3) (k127) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk128 alt | _ -> flush_wakeups kk128 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk128 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (k125) (k126) (v1) (v2) (v3) (k127) (v0) (v4) (v7) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk128 alt | _ -> flush_wakeups kk128 alt) else plFail alt))), cp)))) in (if pl_unify v5 v8 ctx alt then (match !pending_wakeups with [] -> kk129 alt | _ -> flush_wakeups kk129 alt) else plFail alt))) alt) alt else plFail alt)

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
  (let kk134 = (fun alt ->
      (let kk133 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk132 = (fun alt ->
      (if pl_unify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k130; v1 |]) :> plTerm); k131 |]) :> plTerm) v5) ctx alt then cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk132 alt | _ -> flush_wakeups kk132 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk132 = (fun alt ->
      (if pl_unify v6 (Jit.cons ((pl_callable "equal" [| v0; ((pl_callable "^" [| k130; v1 |]) :> plTerm); k131 |]) :> plTerm) v5) ctx alt then cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk132 alt | _ -> flush_wakeups kk132 alt) else plFail alt))), cp)))) in (if pl_unify v4 v7 ctx alt then (match !pending_wakeups with [] -> kk133 alt | _ -> flush_wakeups kk133 alt) else plFail alt))) in (if s45 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk134 alt | _ -> flush_wakeups kk134 alt) else plFail alt))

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
  (let kk136 = (fun alt ->
      (let kk135 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if pl_unify v9 v8 ctx alt then cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if pl_unify v9 v8 ctx alt then cc alt else plFail alt)), cp)))) in (if pl_unify v7 v9 ctx alt then (match !pending_wakeups with [] -> kk135 alt | _ -> flush_wakeups kk135 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk136 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k137 v1) in let n1 = (BasicArithmetic.num ~me:k137 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k137 n1 (>) n2 then kk136 alt else plFail alt) in general ()))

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
  (let kk142 = (fun alt ->
      (let kk141 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk140 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k139) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk140 alt | _ -> flush_wakeups kk140 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk140 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v4) (v5) (v6) (k139) (v7) (v11) (v10) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v12 v11 ctx alt then (match !pending_wakeups with [] -> kk140 alt | _ -> flush_wakeups kk140 alt) else plFail alt))), cp)))) in (if pl_unify v9 v12 ctx alt then (match !pending_wakeups with [] -> kk141 alt | _ -> flush_wakeups kk141 alt) else plFail alt))) in (if pl_unify v0 v1 ctx alt then (match !pending_wakeups with [] -> kk142 alt | _ -> flush_wakeups kk142 alt) else plFail alt))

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
  (let kk152 = (fun alt ->
      (let kk151 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk150 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k149) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk144 = (fun alt ->
      (let kk143 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk143 alt | _ -> flush_wakeups kk143 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k147) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v10 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk144 alt | _ -> flush_wakeups kk144 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k146 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v10 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk144 alt | _ -> flush_wakeups kk144 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v16 v15 ctx alt then (match !pending_wakeups with [] -> kk150 alt | _ -> flush_wakeups kk150 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk150 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v0) (v2) (v3) (v11) (v5) (v6) (k149) (v14) (v15) (v13) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk144 = (fun alt ->
      (let kk143 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v10) (v1) (v2) (v11) (v4) (v5) (v6) (v7) (v12) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v13 v12 ctx alt then (match !pending_wakeups with [] -> kk143 alt | _ -> flush_wakeups kk143 alt) else plFail alt))) in (match (try Some (Z.add (Jit.int_of v0) k147) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v10 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk144 alt | _ -> flush_wakeups kk144 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k146 in o145 ~me:Jit.me_is n1 n2) in if pl_unify v10 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk144 alt | _ -> flush_wakeups kk144 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if pl_unify v16 v15 ctx alt then (match !pending_wakeups with [] -> kk150 alt | _ -> flush_wakeups kk150 alt) else plFail alt))), cp)))) in (if pl_unify v8 v16 ctx alt then (match !pending_wakeups with [] -> kk151 alt | _ -> flush_wakeups kk151 alt) else plFail alt))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then kk152 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k153 v1) in let n1 = (BasicArithmetic.num ~me:k153 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k153 n1 (<) n2 then kk152 alt else plFail alt) in general ()))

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
  (let kk294 = (fun alt ->
      (let kk293 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v10) (v2) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk292 = (fun alt ->
      (let kk291 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v10) (v11) (v12) (v3) (v6) (v7) (v13) (v9) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk291 alt | _ -> flush_wakeups kk291 alt) else plFail alt))) in (if s161 [| v0; v1; v11 |] ctx alt then (match !pending_wakeups with [] -> kk292 alt | _ -> flush_wakeups kk292 alt) else plFail alt))) alt) alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) (Jit.int_of v4)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v15 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk293 alt | _ -> flush_wakeups kk293 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v4) in o145 ~me:Jit.me_is n1 n2) in if pl_unify v15 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk293 alt | _ -> flush_wakeups kk293 alt) else plFail alt) in general ()))) in (if pl_unify v8 (Jit.cons ((pl_callable "move" [| (Jit.cons ((pl_callable "+" [| v5; v15 |]) :> plTerm) Jit.nil); v10 |]) :> plTerm) v14) ctx alt then (match !pending_wakeups with [] -> kk294 alt | _ -> flush_wakeups kk294 alt) else plFail alt))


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
      (let kk97 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk96 = (fun alt ->
      (let kk95 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk93 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k92) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk93 alt | _ -> flush_wakeups kk93 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k94 |]) :> plTerm); v0 |]) :> plTerm) v11) ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt))) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk96 alt | _ -> flush_wakeups kk96 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk96 = (fun alt ->
      (let kk95 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v12) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk93 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (k92) (v1) (v8) (v2) (v7) (v9) (v10) (v6) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v7) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v11 v10 ctx alt then (match !pending_wakeups with [] -> kk93 alt | _ -> flush_wakeups kk93 alt) else plFail alt))) alt) alt else plFail alt)) in (if pl_unify v13 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| v12; k94 |]) :> plTerm); v0 |]) :> plTerm) v11) ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt))) in (if pl_unify v14 v13 ctx alt then (match !pending_wakeups with [] -> kk96 alt | _ -> flush_wakeups kk96 alt) else plFail alt))), cp)))) in (if pl_unify v4 v14 ctx alt then (match !pending_wakeups with [] -> kk97 alt | _ -> flush_wakeups kk97 alt) else plFail alt))) alt) alt else plFail alt)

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
  (let kk102 = (fun alt ->
      (let kk101 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk100 = (fun alt ->
      (let kk99 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k98; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk99 alt | _ -> flush_wakeups kk99 alt) else plFail alt))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk100 alt | _ -> flush_wakeups kk100 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk100 = (fun alt ->
      (let kk99 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if pl_unify v6 v5 ctx alt then cc alt else plFail alt)) alt) alt else plFail alt)) in (if pl_unify v7 (Jit.cons ((pl_callable "move" [| ((pl_callable "^" [| k98; v1 |]) :> plTerm); v0 |]) :> plTerm) v6) ctx alt then (match !pending_wakeups with [] -> kk99 alt | _ -> flush_wakeups kk99 alt) else plFail alt))) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk100 alt | _ -> flush_wakeups kk100 alt) else plFail alt))), cp)))) in (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk101 alt | _ -> flush_wakeups kk101 alt) else plFail alt))) in (if s45 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt))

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
  (let kk105 = (fun alt ->
      (let kk104 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk103 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk103 alt | _ -> flush_wakeups kk103 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk103 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk103 alt | _ -> flush_wakeups kk103 alt) else plFail alt))), cp)))) in (if pl_unify v4 v7 ctx alt then (match !pending_wakeups with [] -> kk104 alt | _ -> flush_wakeups kk104 alt) else plFail alt))) in (if s17 [| v1 |] ctx alt then (match !pending_wakeups with [] -> kk105 alt | _ -> flush_wakeups kk105 alt) else plFail alt))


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
  (let alt232 = alt in let alt = plPushAlt (fun alt ->
      (let kk230 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk229 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk229 alt | _ -> flush_wakeups kk229 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk229 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v0) (v1) (v2) (v3) (v6) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v7 v6 ctx alt then (match !pending_wakeups with [] -> kk229 alt | _ -> flush_wakeups kk229 alt) else plFail alt))), cp)))) in (if pl_unify v4 v7 ctx alt then (match !pending_wakeups with [] -> kk230 alt | _ -> flush_wakeups kk230 alt) else plFail alt))) alt232 in let cut231 = alt in (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt232; plFail alt232) alt) alt else plFail alt))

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
      (let kk236 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (let kk235 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k234) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk235 alt | _ -> flush_wakeups kk235 alt) else plFail alt))) alt else raise (CutTo (cp.depth, (fun alt ->
      (let kk235 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v1) (v2) (v3) (k234) (v6) (v7) (v5) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if pl_unify v8 v7 ctx alt then (match !pending_wakeups with [] -> kk235 alt | _ -> flush_wakeups kk235 alt) else plFail alt))), cp)))) in (if pl_unify v4 v8 ctx alt then (match !pending_wakeups with [] -> kk236 alt | _ -> flush_wakeups kk236 alt) else plFail alt))) alt) alt else plFail alt)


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
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v3) ((Jit.cons k109 (Jit.cons v4 Jit.nil))) ((Jit.cons v3 Jit.nil)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (k107) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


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

let () = Jit.register "c018004bc2ebea96d2da8e47116ba2ca" (fun () ->
  let batch = "c018004bc2ebea96d2da8e47116ba2ca" in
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
