[@@@warning "-a"]
open MI_Pl
open Jit.Status
let k1 : plTerm = (Jit.me_cmp "<")
(* 1 *)
let k2 : plTerm = (plIntTerm 1)
(* 1 *)
let k3 : plTerm = (plIntTerm 1)
(* 2 *)
let k4 : plTerm = (plIntTerm 2)
(* 2 *)
let k5 : plTerm = (plIntTerm 2)
let o7 = Jit.op2 ">>"
let k8 : is_number = (Jit.num_const (plIntTerm 1))
let k10 : plTerm = (Jit.me_cmp "=:=")
let k11 : is_number = (Jit.num_const (plIntTerm 0))
let k12 : Z.t = (Z.of_string "0")
let o13 = Jit.op2 "+"
let k14 : is_number = (Jit.num_const (plIntTerm 1))
let k15 : is_number = (Jit.num_const (plIntTerm 1))
let k16 : is_number = (Jit.num_const (plIntTerm 1))
let k17 : Z.t = (Z.of_string "1")
let o19 = Jit.op2 "/\\"
let k20 : is_number = (Jit.num_const (plIntTerm 1))
let o22 = Jit.op2 "-"
let k24 : plTerm = (Jit.me_cmp ">")
let m25 = Jit.module_ "user"
(* 1 *)
let k26 : plTerm = (plIntTerm 1)
(* 2 *)
let k27 : plTerm = (plIntTerm 2)
(* 1 *)
let k28 : plTerm = (plIntTerm 1)
(* 2 *)
let k29 : plTerm = (plIntTerm 2)
let k30 : is_number = (Jit.num_const (plIntTerm 1))
let k31 : Z.t = (Z.of_string "1")
let k33 : is_number = (Jit.num_const (plIntTerm 2))
let k34 : Z.t = (Z.of_string "2")
let k36 : plTerm = (Jit.me_cmp ">=")
(* [i] *)
let k37 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [i,u] *)
let k38 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k39 : plTerm = (plIntTerm 1)
(* [i] *)
let k40 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm)] (`Nil () : plTerm))
(* [i,u] *)
let k41 : plTerm = (Jit.cons_chain [(`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k42 : plTerm = (plIntTerm 1)
let k43 : is_number = (Jit.num_const (plIntTerm 2))
let k44 : Z.t = (Z.of_string "2")
let k46 : is_number = (Jit.num_const (plIntTerm 1))
let k47 : Z.t = (Z.of_string "1")
let k49 : plTerm = (Jit.me_cmp ">=")
(* i *)
let k51 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k54 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k57 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k58 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k59 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k60 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k61 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k62 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k63 : plTerm = (`Atom "i" : plTerm)
(* u *)
let k65 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k67 : plTerm = (`Atom "u" : plTerm)
(* 3 *)
let k68 : plTerm = (plIntTerm 3)
(* i *)
let k69 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k70 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k71 : plTerm = (`Atom "i" : plTerm)
(* u *)
let k72 : plTerm = (`Atom "u" : plTerm)
(* 3 *)
let k73 : plTerm = (plIntTerm 3)
let k74 : is_number = (Jit.num_const (plIntTerm 2))
let k75 : Z.t = (Z.of_string "2")
let k77 : is_number = (Jit.num_const (plIntTerm 2))
let k78 : Z.t = (Z.of_string "2")
let k80 : plTerm = (Jit.me_cmp ">=")
(* u *)
let k82 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k85 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k86 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k87 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k88 : plTerm = (`Atom "u" : plTerm)
(* i *)
let k89 : plTerm = (`Atom "i" : plTerm)
(* 4 *)
let k90 : plTerm = (plIntTerm 4)
(* u *)
let k91 : plTerm = (`Atom "u" : plTerm)
(* u *)
let k92 : plTerm = (`Atom "u" : plTerm)
(* i *)
let k93 : plTerm = (`Atom "i" : plTerm)
(* 4 *)
let k94 : plTerm = (plIntTerm 4)
let k96 : is_number = (Jit.num_const (plIntTerm 1))
let k97 : Z.t = (Z.of_string "1")
(* 1 *)
let k100 : plTerm = (plIntTerm 1)
(* 1 *)
let k101 : plTerm = (plIntTerm 1)
let k103 : is_number = (Jit.num_const (plIntTerm 1))
let k104 : Z.t = (Z.of_string "1")
(* 1 *)
let k105 : plTerm = (plIntTerm 1)
(* i *)
let k106 : plTerm = (`Atom "i" : plTerm)
(* 1 *)
let k107 : plTerm = (plIntTerm 1)
(* i *)
let k108 : plTerm = (`Atom "i" : plTerm)
(* m *)
let k110 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k111 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k113 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k114 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k115 : plTerm = (`Atom "m" : plTerm)
(* m *)
let k116 : plTerm = (`Atom "m" : plTerm)
let k118 : is_number = (Jit.num_const (plIntTerm 1))
let k119 : Z.t = (Z.of_string "1")
let k121 : plTerm = (Jit.me_cmp ">=")
(* [m,i] *)
let k123 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k124 : plTerm = (plIntTerm 1)
(* 0 *)
let k125 : plTerm = (plIntTerm 0)
(* [m,i] *)
let k126 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "i" : plTerm)] (`Nil () : plTerm))
(* 1 *)
let k127 : plTerm = (plIntTerm 1)
(* 0 *)
let k128 : plTerm = (plIntTerm 0)
let k130 : is_number = (Jit.num_const (plIntTerm 1))
let k131 : Z.t = (Z.of_string "1")
let r132 = Jit.find_ref "user" "length" 2
(* [m,u,i,i,u] *)
let k133 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))
(* [m,u,i,i,u] *)
let k134 : plTerm = (Jit.cons_chain [(`Atom "m" : plTerm); (`Atom "u" : plTerm); (`Atom "i" : plTerm); (`Atom "i" : plTerm); (`Atom "u" : plTerm)] (`Nil () : plTerm))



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
  match Jit.match_atomic a2 k2 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k3 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k1 v1) in let n1 = (BasicArithmetic.num ~me:k1 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k1 n1 (<) n2 then cc alt else plFail alt) in general ())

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
  match Jit.match_atomic a2 k4 with
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k5 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 ctx cc alt) alt) alt) alt) alt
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
  (let kk23 = (fun alt ->
      (let kk21 = (fun alt ->
      (let kk18 = (fun alt ->
      (let alt6 = alt in let alt = plPushAlt (fun alt -> (let n = (let n1 = (let n1 = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k16 in o13 ~me:Jit.me_is n1 n2) in let n2 = k15 in o7 ~me:Jit.me_is n1 n2) in let n2 = k14 in o13 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt)) alt6 in (let kk9 = (fun _ -> scc_prune alt6; let alt = alt6 in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k8 in o7 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt)) in (match (try Some (Z.compare (Jit.int_of v4) k12) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then kk9 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = k11 in let n1 = (BasicArithmetic.num ~me:k10 v4) in
  if BasicArithmetic.pl0_TEST_2 ~me:k10 n1 (=) n2 then kk9 alt else plFail alt) in general ())))) in (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k20 in o19 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk18 alt | _ -> flush_wakeups kk18 alt) else plFail alt))) in (match (try Some (Z.sub (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk21 alt | _ -> flush_wakeups kk21 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o22 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk21 alt | _ -> flush_wakeups kk21 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk23 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k24 v1) in let n1 = (BasicArithmetic.num ~me:k24 v0) in
  if BasicArithmetic.pl0_TEST_2 ~me:k24 n1 (>) n2 then kk23 alt else plFail alt) in general ()))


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
  match Jit.match_atomic a5 k26 with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 7: V4 *)
  let v4 = a6 in
  (* arg 8: V5 *)
  let v5 = a7 in
  (* arg 9: 2 *)
  match Jit.match_atomic a8 k27 with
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
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 k28 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 k29 (fun alt -> Jit.unify a9 v0 (fun alt -> Jit.unify a10 Jit.nil (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v1 v2 v3 v4 v5 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v1 v2 v3 v4 v5 (ctx:pl_context) cc alt =
  (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = (BasicArithmetic.num ~me:Jit.me_is v1) in o13 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())

(* clause 1:  rule([i],[i,u],V0,V1,V2,V3,V4,V5,1,V6,V7):-V4>=V2,V3isV4-2,V1isV0+1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [i] *)
  match Jit.match_ground a0 k37 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: [i,u] *)
  match Jit.match_ground a1 k38 with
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
  match Jit.match_atomic a8 k39 with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 k40 (fun alt -> Jit.unify a1 k41 (fun alt -> Jit.unify a2 v0 (fun alt -> Jit.unify a3 v1 (fun alt -> Jit.unify a4 v2 (fun alt -> Jit.unify a5 v3 (fun alt -> Jit.unify a6 v4 (fun alt -> Jit.unify a7 v5 (fun alt -> Jit.unify a8 k42 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk35 = (fun alt ->
      (let kk32 = (fun alt ->
      (match (try Some (Z.add (Jit.int_of v0) k31) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v1 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k30 in o13 ~me:Jit.me_is n1 n2) in if pl_unify v1 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (match (try Some (Z.sub (Jit.int_of v4) k34) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk32 alt | _ -> flush_wakeups kk32 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v4) in let n2 = k33 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk32 alt | _ -> flush_wakeups kk32 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v4) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk35 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k36 v2) in let n1 = (BasicArithmetic.num ~me:k36 v4) in
  if BasicArithmetic.pl0_TEST_2 ~me:k36 n1 (>=) n2 then kk35 alt else plFail alt) in general ()))

(* clause 2:  rule([i,i,i|V0],[u|V0],V1,V2,V3,V4,V5,V6,3,V7,V8):-V5>=V3,V4isV5-1,V2isV1-2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [i,i,i|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h50 = head_of_CONS c and t52 = tail_of_CONS c in
        match Jit.match_atomic h50 k51 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v0 = match pl_deref t52 with
          | #is_CONS as c ->
              (let h53 = head_of_CONS c and t55 = tail_of_CONS c in
              match Jit.match_atomic h53 k54 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              let st, v0 = match pl_deref t55 with
                | #is_CONS as c ->
                    (let h56 = head_of_CONS c and v0 = tail_of_CONS c in
                    match Jit.match_atomic h56 k57 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k58 v0); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k60 (Jit.cons k59 v0)); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k63 (Jit.cons k62 (Jit.cons k61 v0))); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 2: [u|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h64 = head_of_CONS c and t66 = tail_of_CONS c in
        match Jit.match_atomic h64 k65 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 t66 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons k67 v0)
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
  match Jit.match_atomic a8 k68 with
  | Fail -> plFail alt | Slow -> p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V7 *)
  let v7 = a9 in
  (* arg 11: V8 *)
  let v8 = a10 in
  p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k71 (Jit.cons k70 (Jit.cons k69 v0))) (fun alt -> Jit.unify a1 (Jit.cons k72 v0) (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 v6 (fun alt -> Jit.unify a8 k73 (fun alt -> Jit.unify a9 v7 (fun alt -> Jit.unify a10 v8 (fun alt -> flush_wakeups (fun alt -> p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk48 = (fun alt ->
      (let kk45 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k44) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k43 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (match (try Some (Z.sub (Jit.int_of v5) k47) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk45 alt | _ -> flush_wakeups kk45 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = k46 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk45 alt | _ -> flush_wakeups kk45 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk48 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k49 v3) in let n1 = (BasicArithmetic.num ~me:k49 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k49 n1 (>=) n2 then kk48 alt else plFail alt) in general ()))

(* clause 3:  rule([u,u|V0],V0,V1,V2,V3,V4,V5,i,4,V6,V7):-V5>=V3,V4isV5-2,V2isV1-2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | [] ->
  (* arg 1: [u,u|V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let h81 = head_of_CONS c and t83 = tail_of_CONS c in
        match Jit.match_atomic h81 k82 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v0 = match pl_deref t83 with
          | #is_CONS as c ->
              (let h84 = head_of_CONS c and v0 = tail_of_CONS c in
              match Jit.match_atomic h84 k85 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k86 v0); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k88 (Jit.cons k87 v0)); (Ok, v0)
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
  match Jit.match_atomic a7 k89 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 9: 4 *)
  match Jit.match_atomic a8 k90 with
  | Fail -> plFail alt | Slow -> p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 ctx cc alt | Ok ->
  (* arg 10: V6 *)
  let v6 = a9 in
  (* arg 11: V7 *)
  let v7 = a10 in
  p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 (Jit.cons k92 (Jit.cons k91 v0)) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> Jit.unify a6 v5 (fun alt -> Jit.unify a7 k93 (fun alt -> Jit.unify a8 k94 (fun alt -> Jit.unify a9 v6 (fun alt -> Jit.unify a10 v7 (fun alt -> flush_wakeups (fun alt -> p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c3_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk79 = (fun alt ->
      (let kk76 = (fun alt ->
      (match (try Some (Z.sub (Jit.int_of v1) k75) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v2 (plIntTerm_of_z z) ctx alt then cc alt else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v1) in let n2 = k74 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v2 (n :> plTerm) ctx alt then cc alt else plFail alt) in general ())) in (match (try Some (Z.sub (Jit.int_of v5) k78) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v4 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = k77 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v4 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk76 alt | _ -> flush_wakeups kk76 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v5) (Jit.int_of v3)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk79 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k80 v3) in let n1 = (BasicArithmetic.num ~me:k80 v5) in
  if BasicArithmetic.pl0_TEST_2 ~me:k80 n1 (>=) n2 then kk79 alt else plFail alt) in general ()))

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
        (let h98 = head_of_CONS c and v2 = tail_of_CONS c in
        match Jit.unify_sync v1 h98 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
        (let h99 = head_of_CONS c and v11 = tail_of_CONS c in
        match Jit.unify_sync v1 h99 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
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
  (let kk95 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) (v3) (v4) (v5) (v6) (v12) (v1) (v9) (v10) (v11) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v7) k97) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v12 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v7) in let n2 = k96 in o13 ~me:Jit.me_is n1 n2) in if pl_unify v12 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk95 alt | _ -> flush_wakeups kk95 alt) else plFail alt) in general ()))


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
        (let h109 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.match_atomic h109 k110 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k111 v0); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 a4 a5 a6 ctx cc alt | Ok ->
  (* arg 2: [m|V1] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h112 = head_of_CONS c and v1 = tail_of_CONS c in
        match Jit.match_atomic h112 k113 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons k114 v1); (Ok, v1)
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
  Jit.unify a0 (Jit.cons k115 v0) (fun alt -> Jit.unify a1 (Jit.cons k116 v1) (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  let v7 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v1) (v2) (v3) (v4) (v5) (k107) (k108) (v6) (v7) (v7) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
        (let h122 = head_of_CONS c and v5 = tail_of_CONS c in
        let st, v7, v6 = match pl_deref h122 with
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v2) (v3) (v12) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk120 = (fun alt ->
      (let kk117 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v0) (v6) (v2) (v9) (v4) (v10) (v7) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v6) (v1) (v9) (v3) (v10) (v5) (v11) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v8) k119) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v11 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk117 alt | _ -> flush_wakeups kk117 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v8) in let n2 = k118 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v11 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk117 alt | _ -> flush_wakeups kk117 alt) else plFail alt) in general ()))) in (match (try Some (Z.compare (Jit.int_of v8) (Jit.int_of v12)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then kk120 alt else plFail alt
 | None -> let[@inline never] general () = (let n2 = (BasicArithmetic.num ~me:k121 v12) in let n1 = (BasicArithmetic.num ~me:k121 v8) in
  if BasicArithmetic.pl0_TEST_2 ~me:k121 n1 (>=) n2 then kk120 alt else plFail alt) in general ()))) alt) alt else plFail alt)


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
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v0) (v1) (v2) (v3) (k101) (v4) (v5) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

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
  (let kk102 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v0) (v1) (v2) (v3) (v4) (v6) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v5) k104) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v6 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v5) in let n2 = k103 in o13 ~me:Jit.me_is n1 n2) in if pl_unify v6 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk102 alt | _ -> flush_wakeups kk102 alt) else plFail alt) in general ()))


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
  (if not !limits_active || limits_check (ctx.depth + 1) then !r132 [| v0; v3 |] { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk129 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p3 (k126) (v0) (k127) (v1) (v2) (k128) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v3) k131) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v1 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk129 alt | _ -> flush_wakeups kk129 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v3) in let n2 = k130 in o22 ~me:Jit.me_is n1 n2) in if pl_unify v1 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk129 alt | _ -> flush_wakeups kk129 alt) else plFail alt) in general ()))) alt) alt else plFail alt)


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
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v1) { source_module = m25; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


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
  match Jit.match_ground a0 k133 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 ctx cc alt | Ok ->
  p7_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k134 (fun alt -> flush_wakeups (fun alt -> p7_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "9c6932dddb9e7145f1bc827a059612c5" (fun () ->
  let batch = "9c6932dddb9e7145f1bc827a059612c5" in
  Jit.install batch "user" "lower_bound" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p1 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "rule" 11 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) args.(9) args.(10) ctx cc alt);
  Jit.install batch "user" "derive" 6 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "rule" 7 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "derive2" 7 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) ctx cc alt);
  Jit.install batch "user" "theorem" 1 (fun args ctx cc alt -> p6 args.(0) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p7 args.(0) ctx cc alt);
  ())
