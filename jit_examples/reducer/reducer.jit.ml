[@@@warning "-a"]
open MI_Pl
open Jit.Status
let m1 = Jit.module_ "user"
let r2 = Jit.find_ref "user" "is" 2
(* + *)
let k3 : plTerm = (`Atom "+" : plTerm)
(* + *)
let k4 : plTerm = (`Atom "+" : plTerm)
(* - *)
let k5 : plTerm = (`Atom "-" : plTerm)
(* - *)
let k6 : plTerm = (`Atom "-" : plTerm)
(* * *)
let k7 : plTerm = (`Atom "*" : plTerm)
(* * *)
let k8 : plTerm = (`Atom "*" : plTerm)
(* // *)
let k9 : plTerm = (`Atom "//" : plTerm)
(* // *)
let k10 : plTerm = (`Atom "//" : plTerm)
(* mod *)
let k11 : plTerm = (`Atom "mod" : plTerm)
(* mod *)
let k12 : plTerm = (`Atom "mod" : plTerm)
(* < *)
let k13 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k14 : plTerm = (`Atom "<" : plTerm)
(* > *)
let k15 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k16 : plTerm = (`Atom ">" : plTerm)
(* < *)
let k17 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k18 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k19 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k21 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k22 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k23 : plTerm = (`Atom ">" : plTerm)
(* = *)
let k24 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k25 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k26 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k27 : plTerm = (`Atom ">" : plTerm)
let r28 = Jit.find_ref "user" "compare" 3
let s30 = Jit.find_semidet "user" "atomic" 1
(* '.' *)
let k33 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k34 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k35 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k38 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k39 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k40 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k41 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k42 : plTerm = (`Atom "." : plTerm)
(* - *)
let k48 : plTerm = (`Atom "-" : plTerm)
(* - *)
let k49 : plTerm = (`Atom "-" : plTerm)
let s51 = Jit.find_semidet "user" ">" 2
let k52 : Z.t = (Z.of_string "1")
(* 1 *)
let k54 : plTerm = (plIntTerm 1)
let r55 = Jit.find_ref "user" "arg" 3
let s57 = Jit.find_semidet "user" "=<" 2
let s59 = Jit.find_semidet "user" "==" 2
let s61 = Jit.find_semidet "user" "\\==" 2
(* b *)
let k65 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k66 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k67 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k68 : plTerm = (`Atom "b" : plTerm)
(* c *)
let k72 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k73 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k74 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k75 : plTerm = (`Atom "c" : plTerm)
(* s *)
let k78 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k79 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k80 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k81 : plTerm = (`Atom "s" : plTerm)
let s83 = Jit.find_semidet "user" "var" 1
let r84 = Jit.find_ref "user" "atomic" 1
(* '.' *)
let k87 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k88 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k89 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k91 : plTerm = (`Atom "." : plTerm)
(* sp *)
let k96 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k97 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k98 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k99 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k100 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k108 : plTerm = (`Atom "sp" : plTerm)
(* bp *)
let k113 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k114 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k115 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k116 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k117 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k124 : plTerm = (`Atom "bp" : plTerm)
(* cp *)
let k129 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k130 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k131 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k132 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k133 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k140 : plTerm = (`Atom "cp" : plTerm)
(* s *)
let k144 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k145 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k146 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k147 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k153 : plTerm = (`Atom "s" : plTerm)
(* b *)
let k157 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k158 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k159 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k160 : plTerm = (`Atom "b" : plTerm)
(* b *)
let k165 : plTerm = (`Atom "b" : plTerm)
(* c *)
let k169 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k170 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k171 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k172 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k177 : plTerm = (`Atom "c" : plTerm)
(* k *)
let k180 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k181 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k182 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k183 : plTerm = (`Atom "k" : plTerm)
(* i *)
let k185 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k186 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k187 : plTerm = (`Atom "i" : plTerm)
(* true *)
let k188 : plTerm = (`Atom "true" : plTerm)
(* cond *)
let k192 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k193 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k194 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k195 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k196 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k200 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k201 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k202 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k203 : plTerm = (`Atom "cond" : plTerm)
(* cond *)
let k204 : plTerm = (`Atom "cond" : plTerm)
(* apply *)
let k206 : plTerm = (`Atom "apply" : plTerm)
(* apply *)
let k207 : plTerm = (`Atom "apply" : plTerm)
(* apply *)
let k208 : plTerm = (`Atom "apply" : plTerm)
(* '.' *)
let k209 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k210 : plTerm = (`Atom "." : plTerm)
(* hd *)
let k212 : plTerm = (`Atom "hd" : plTerm)
(* hd *)
let k213 : plTerm = (`Atom "hd" : plTerm)
(* hd *)
let k214 : plTerm = (`Atom "hd" : plTerm)
(* '.' *)
let k215 : plTerm = (`Atom "." : plTerm)
(* '.' *)
let k216 : plTerm = (`Atom "." : plTerm)
(* tl *)
let k218 : plTerm = (`Atom "tl" : plTerm)
(* tl *)
let k219 : plTerm = (`Atom "tl" : plTerm)
(* tl *)
let k220 : plTerm = (`Atom "tl" : plTerm)
let s222 = Jit.find_semidet "user" "number" 1
(* [+,-,*,//,mod] *)
let k224 : plTerm = (Jit.cons_chain [(`Atom "+" : plTerm); (`Atom "-" : plTerm); (`Atom "*" : plTerm); (`Atom "//" : plTerm); (`Atom "mod" : plTerm)] (`Nil () : plTerm))
let r225 = Jit.find_ref "user" "member" 2
let s227 = Jit.find_semidet "user" "atom" 1
(* true *)
let k231 : plTerm = (`Atom "true" : plTerm)
(* false *)
let k232 : plTerm = (`Atom "false" : plTerm)
(* [<,>,=<,>=,=\=,=:=] *)
let k235 : plTerm = (Jit.cons_chain [(`Atom "<" : plTerm); (`Atom ">" : plTerm); (`Atom "=<" : plTerm); (`Atom ">=" : plTerm); (`Atom "=\\=" : plTerm); (`Atom "=:=" : plTerm)] (`Nil () : plTerm))
(* true *)
let k240 : plTerm = (`Atom "true" : plTerm)
(* false *)
let k241 : plTerm = (`Atom "false" : plTerm)
(* = *)
let k244 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k245 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k246 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k247 : plTerm = (`Atom "=" : plTerm)
(* [-] *)
let k249 : plTerm = (Jit.cons_chain [(`Atom "-" : plTerm)] (`Nil () : plTerm))
(* [[]] *)
let k258 : plTerm = (Jit.cons_chain [(`Nil () : plTerm)] (`Nil () : plTerm))
(* [[]] *)
let k259 : plTerm = (Jit.cons_chain [(`Nil () : plTerm)] (`Nil () : plTerm))
(* [[]] *)
let k262 : plTerm = (Jit.cons_chain [(`Nil () : plTerm)] (`Nil () : plTerm))
(* [[]] *)
let k263 : plTerm = (Jit.cons_chain [(`Nil () : plTerm)] (`Nil () : plTerm))
(* k *)
let k273 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k274 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k275 : plTerm = (`Atom "k" : plTerm)
(* i *)
let k277 : plTerm = (`Atom "i" : plTerm)
(* i *)
let k278 : plTerm = (`Atom "i" : plTerm)
(* k *)
let k281 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k282 : plTerm = (`Atom "k" : plTerm)
(* k *)
let k283 : plTerm = (`Atom "k" : plTerm)
(* c *)
let k297 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k298 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k299 : plTerm = (`Atom "c" : plTerm)
(* c *)
let k300 : plTerm = (`Atom "c" : plTerm)
(* s *)
let k305 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k306 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k307 : plTerm = (`Atom "s" : plTerm)
(* s *)
let k308 : plTerm = (`Atom "s" : plTerm)
(* cp *)
let k314 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k315 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k316 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k317 : plTerm = (`Atom "cp" : plTerm)
(* cp *)
let k318 : plTerm = (`Atom "cp" : plTerm)
(* sp *)
let k323 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k324 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k325 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k326 : plTerm = (`Atom "sp" : plTerm)
(* sp *)
let k327 : plTerm = (`Atom "sp" : plTerm)
(* bp *)
let k336 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k337 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k338 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k339 : plTerm = (`Atom "bp" : plTerm)
(* bp *)
let k340 : plTerm = (`Atom "bp" : plTerm)
let r341 = Jit.find_ref "user" "<" 2
(* < *)
let k342 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k343 : plTerm = (`Atom "<" : plTerm)
let r344 = Jit.find_ref "user" ">" 2
(* > *)
let k345 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k346 : plTerm = (`Atom ">" : plTerm)
let r347 = Jit.find_ref "user" "=<" 2
(* =< *)
let k348 : plTerm = (`Atom "=<" : plTerm)
(* =< *)
let k349 : plTerm = (`Atom "=<" : plTerm)
let r350 = Jit.find_ref "user" ">=" 2
(* >= *)
let k351 : plTerm = (`Atom ">=" : plTerm)
(* >= *)
let k352 : plTerm = (`Atom ">=" : plTerm)
let r353 = Jit.find_ref "user" "=\\=" 2
(* =\= *)
let k354 : plTerm = (`Atom "=\\=" : plTerm)
(* =\= *)
let k355 : plTerm = (`Atom "=\\=" : plTerm)
let r356 = Jit.find_ref "user" "=:=" 2
(* =:= *)
let k357 : plTerm = (`Atom "=:=" : plTerm)
(* =:= *)
let k358 : plTerm = (`Atom "=:=" : plTerm)
(* < *)
let k359 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k361 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k362 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k364 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k365 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k367 : plTerm = (`Atom ">" : plTerm)
(* = *)
let k369 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k370 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k371 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k372 : plTerm = (`Atom ">" : plTerm)
(* < *)
let k375 : plTerm = (`Atom "<" : plTerm)
(* < *)
let k377 : plTerm = (`Atom "<" : plTerm)
(* = *)
let k378 : plTerm = (`Atom "=" : plTerm)
(* = *)
let k379 : plTerm = (`Atom "=" : plTerm)
(* > *)
let k380 : plTerm = (`Atom ">" : plTerm)
(* > *)
let k381 : plTerm = (`Atom ">" : plTerm)
(* [fac(3),quick([3,1,2])] *)
let k382 : plTerm = (Jit.cons_chain [((pl_callable "fac" [| (plIntTerm 3) |]) :> plTerm); ((pl_callable "quick" [| (Jit.cons_chain [(plIntTerm 3); (plIntTerm 1); (plIntTerm 2)] (`Nil () : plTerm)) |]) :> plTerm)] (`Nil () : plTerm))
(* [fac(3),quick([3,1,2])] *)
let k383 : plTerm = (Jit.cons_chain [((pl_callable "fac" [| (plIntTerm 3) |]) :> plTerm); ((pl_callable "quick" [| (Jit.cons_chain [(plIntTerm 3); (plIntTerm 1); (plIntTerm 2)] (`Nil () : plTerm)) |]) :> plTerm)] (`Nil () : plTerm))
(* fac *)
let k384 : plTerm = (`Atom "fac" : plTerm)
(* 0 *)
let k389 : plTerm = (plIntTerm 0)
(* 0 *)
let k390 : plTerm = (plIntTerm 0)
(* 1 *)
let k392 : plTerm = (plIntTerm 1)
(* 1 *)
let k399 : plTerm = (plIntTerm 1)
(* 1 *)
let k400 : plTerm = (plIntTerm 1)
(* 1 *)
let k401 : plTerm = (plIntTerm 1)
(* 1 *)
let k402 : plTerm = (plIntTerm 1)
(* 0 *)
let k403 : plTerm = (plIntTerm 0)
(* 1 *)
let k404 : plTerm = (plIntTerm 1)
(* 1 *)
let k405 : plTerm = (plIntTerm 1)
(* fac *)
let k406 : plTerm = (`Atom "fac" : plTerm)
(* 0 *)
let k407 : plTerm = (plIntTerm 0)
(* 1 *)
let k408 : plTerm = (plIntTerm 1)
(* 1 *)
let k409 : plTerm = (plIntTerm 1)
(* quick *)
let k410 : plTerm = (`Atom "quick" : plTerm)
(* quick *)
let k428 : plTerm = (`Atom "quick" : plTerm)
(* quick2 *)
let k429 : plTerm = (`Atom "quick2" : plTerm)
(* quick2 *)
let k437 : plTerm = (`Atom "quick2" : plTerm)
(* split *)
let k438 : plTerm = (`Atom "split" : plTerm)
(* split *)
let k468 : plTerm = (`Atom "split" : plTerm)
(* inserthead *)
let k469 : plTerm = (`Atom "inserthead" : plTerm)
(* inserthead *)
let k478 : plTerm = (`Atom "inserthead" : plTerm)
(* inserttail *)
let k479 : plTerm = (`Atom "inserttail" : plTerm)
(* inserttail *)
let k488 : plTerm = (`Atom "inserttail" : plTerm)
(* append *)
let k489 : plTerm = (`Atom "append" : plTerm)
(* append *)
let k503 : plTerm = (`Atom "append" : plTerm)
(* 1 *)
let k505 : plTerm = (plIntTerm 1)
(* 1 *)
let k506 : plTerm = (plIntTerm 1)
let r507 = Jit.find_ref "user" "functor" 3



(* ==========================================================================
   user:currylist/3

   %% clause 0:  currylist([],V0,V0):-!.
   %% clause 1:  currylist([V1|V0],V2,V3):-curry(V1,V4),currylist(V0,V2,[V4|V3]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p0_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p0_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  currylist([],V0,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p0_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p0_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p0_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  currylist([V1|V0],V2,V3):-curry(V1,V4),currylist(V0,V2,[V4|V3]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p0_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p0_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v0) (v2) ((Jit.cons v4 v3)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:curry/2

   %% clause 0:  curry(V0,V0):-(var(V0);atomic(V0)),!.
   %% clause 1:  curry([V2|V1],V0):-currylist(V1,V0,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p19 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc alt) alt)
  | _ -> p19_c0 a0 a1 ctx cc alt

(* clause 0:  curry(V0,V0):-(var(V0);atomic(V0)),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 (ctx:pl_context) cc alt =
  (let kk82 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (if s30 [| v0 |] ctx alt then kk82 alt else plFail alt)) alt in (if s83 [| v0 |] ctx alt then kk82 alt else plFail alt)))

(* clause 1:  curry([V2|V1],V0):-currylist(V1,V0,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v1) (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersectv/3

   %% clause 0:  intersectv([],V0,[]).
   %% clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p3_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p3_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  intersectv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p3_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  intersectv([V1|V0],V2,V3):-intersectv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p3_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:intersectv_2/4

   %% clause 0:  intersectv_2([],V0,V1,[]).
   %% clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p17 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p17_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p17_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  intersectv_2([],V0,V1,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p17_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  intersectv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),intersectv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p17_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v5; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:intersectv_3/6

   %% clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4).
   %% clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4).
   %% clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p6 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p6_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p6_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p6_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p6_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  intersectv_3(<,V0,V1,V2,V3,V4):-intersectv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k17 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p6_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k18 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p6_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  intersectv_3(=,V0,V1,V2,V3,[V0|V4]):-intersectv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k19 with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h20 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h20 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p6_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k21 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  intersectv_3(>,V0,V1,V2,V3,V4):-intersectv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k22 with
  | Fail -> plFail alt | Slow -> p6_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p6_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k23 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p6_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:intersectv_list/3

   %% clause 0:  intersectv_list([],V0,V1):-V0=V1.
   %% clause 1:  intersectv_list([V1|V0],V2,V3):-intersectv(V1,V2,V4),intersectv_list(V0,V4,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p1_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p1_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  intersectv_list([],V0,V1):-V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p1_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p1_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v0 v1 (ctx:pl_context) cc alt =
  plUnify v0 v1 cc alt

(* clause 1:  intersectv_list([V1|V0],V2,V3):-intersectv(V1,V2,V4),intersectv_list(V0,V4,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p1_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v1) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v0) (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:notinv_2/2

   %% clause 0:  notinv_2([],V0).
   %% clause 1:  notinv_2([V2|V1],V0):-compare(V3,V0,V2),notinv_3(V3,V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p29 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p29_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p29_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p29_c0 a0 a1 ctx cc alt
  | #is_CONS -> p29_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  notinv_2([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p29_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  notinv_2([V2|V1],V0):-compare(V3,V0,V2),notinv_3(V3,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p29_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p29_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p29_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p29_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p29_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p29_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p29_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v3; v0; v2 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v3) (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:notinv_3/3

   %% clause 0:  notinv_3(<,V0,V1).
   %% clause 1:  notinv_3(>,V0,V1):-notinv_2(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "<" -> p5_c0 a0 a1 a2 ctx cc alt | ">" -> p5_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  notinv_3(<,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k13 with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p5_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k14 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  notinv_3(>,V0,V1):-notinv_2(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k15 with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k16 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:notinv/2

   %% clause 0:  notinv(V1,V0):-notinv_2(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 ctx cc alt

(* clause 0:  notinv(V1,V0):-notinv_2(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p2_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p2_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p29 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:eval/4

   %% clause 0:  eval(+,V0,V1,V2):-V0isV1+V2.
   %% clause 1:  eval(-,V0,V1,V2):-V0isV1-V2.
   %% clause 2:  eval( *,V0,V1,V2):-V0isV1*V2.
   %% clause 3:  eval(//,V0,V1,V2):-V0isV1//V2.
   %% clause 4:  eval(mod,V0,V1,V2):-V0isV1modV2.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p4_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p4_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "*" -> p4_c2 a0 a1 a2 a3 ctx cc alt | "+" -> p4_c0 a0 a1 a2 a3 ctx cc alt | "-" -> p4_c1 a0 a1 a2 a3 ctx cc alt | "//" -> p4_c3 a0 a1 a2 a3 ctx cc alt | "mod" -> p4_c4 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  eval(+,V0,V1,V2):-V0isV1+V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: + *)
  match Jit.match_atomic a0 k3 with
  | Fail -> plFail alt | Slow -> p4_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k4 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (match (try Some (Z.add (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r2 [| v0; ((pl_callable "+" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 1:  eval(-,V0,V1,V2):-V0isV1-V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: - *)
  match Jit.match_atomic a0 k5 with
  | Fail -> plFail alt | Slow -> p4_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k6 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (match (try Some (Z.sub (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r2 [| v0; ((pl_callable "-" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 2:  eval( *,V0,V1,V2):-V0isV1*V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: * *)
  match Jit.match_atomic a0 k7 with
  | Fail -> plFail alt | Slow -> p4_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c2_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k8 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c2_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c2_body v0 v1 v2 (ctx:pl_context) cc alt =
  (match (try Some (Z.mul (Jit.int_of v1) (Jit.int_of v2)) with Jit.Not_int -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r2 [| v0; ((pl_callable "*" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 3:  eval(//,V0,V1,V2):-V0isV1//V2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: // *)
  match Jit.match_atomic a0 k9 with
  | Fail -> plFail alt | Slow -> p4_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c3_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k10 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c3_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c3_body v0 v1 v2 (ctx:pl_context) cc alt =
  !r2 [| v0; ((pl_callable "//" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt

(* clause 4:  eval(mod,V0,V1,V2):-V0isV1modV2. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: mod *)
  match Jit.match_atomic a0 k11 with
  | Fail -> plFail alt | Slow -> p4_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p4_c4_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k12 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p4_c4_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c4_body v0 v1 v2 (ctx:pl_context) cc alt =
  !r2 [| v0; ((pl_callable "mod" [| v1; v2 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt


(* ==========================================================================
   user:inv_2/3

   %% clause 0:  inv_2(=,V0,V1).
   %% clause 1:  inv_2(>,V0,V1):-inv(V0,V1).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 a2 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p7_c0 a0 a1 a2 ctx cc alt | ">" -> p7_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  inv_2(=,V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k24 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k25 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  inv_2(>,V0,V1):-inv(V0,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k26 with
  | Fail -> plFail alt | Slow -> p7_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p7_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k27 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:inv/2

   %% clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p33 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p33_c0 a0 a1 ctx cc alt

(* clause 0:  inv(V2,[V1|V0]):-compare(V3,V2,V1),inv_2(V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p33_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p33_c0_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p33_c0_slow a0 a1 ctx cc alt | Ok ->
  p33_c0_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p33_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p33_c0_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p33_c0_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v3; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:subsetv/2

   %% clause 0:  subsetv([],V0).
   %% clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p8_c0 a0 a1 ctx cc alt
  | #is_CONS -> p8_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p8_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  subsetv([V3|V2],[V1|V0]):-compare(V4,V3,V1),subsetv_2(V4,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3|V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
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
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 ctx cc alt | Ok ->
  p8_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 v2) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v4; v3; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p31 (v4) (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:subsetv_2/4

   %% clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2).
   %% clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p31 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p31_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p31_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Atom s -> (match s with "=" -> p31_c0 a0 a1 a2 a3 ctx cc alt | ">" -> p31_c1 a0 a1 a2 a3 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  subsetv_2(=,V0,V1,V2):-subsetv(V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k369 with
  | Fail -> plFail alt | Slow -> p31_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k370 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p31_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v1) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  subsetv_2(>,V0,V1,V2):-subsetv([V0|V1],V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p31_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p31_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k371 with
  | Fail -> plFail alt | Slow -> p31_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  p31_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p31_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 k372 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> flush_wakeups (fun alt -> p31_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p31_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 ((Jit.cons v0 v1)) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:concatenate/3

   %% clause 0:  concatenate([],V0,V0).
   %% clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p12_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p12_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  concatenate([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  concatenate([V1|V0],V2,[V1|V3]):-concatenate(V0,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: [V1|V3] *)
  let st, v3 = match pl_deref a2 with
    | #is_CONS as c ->
        (let h43 = head_of_CONS c and v3 = tail_of_CONS c in
        match Jit.unify_sync v1 h43 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v3))
    | `V _ as v ->
        let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v3), v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 (Jit.cons v1 v3) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v0) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:eval1/3

   %% clause 0:  eval1(-,V0,V1):-V0is-V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p14_c0 a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "-" -> p14_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  eval1(-,V0,V1):-V0is-V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: - *)
  match Jit.match_atomic a0 k48 with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p14_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k49 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p14_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.neg (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some z -> plUnify v0 (plIntTerm_of_z z) cc alt
 | None -> !r2 [| v0; ((pl_callable "-" [| v1 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)


(* ==========================================================================
   user:relop/3

   %% clause 0:  relop(<,V0,V1):-V0<V1.
   %% clause 1:  relop(>,V0,V1):-V0>V1.
   %% clause 2:  relop(=<,V0,V1):-V0=<V1.
   %% clause 3:  relop(>=,V0,V1):-V0>=V1.
   %% clause 4:  relop(=\=,V0,V1):-V0=\=V1.
   %% clause 5:  relop(=:=,V0,V1):-V0=:=V1.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p25 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p25_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p25_c5 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "<" -> p25_c0 a0 a1 a2 ctx cc alt | "=:=" -> p25_c5 a0 a1 a2 ctx cc alt | "=<" -> p25_c2 a0 a1 a2 ctx cc alt | "=\\=" -> p25_c4 a0 a1 a2 ctx cc alt | ">" -> p25_c1 a0 a1 a2 ctx cc alt | ">=" -> p25_c3 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  relop(<,V0,V1):-V0<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k342 with
  | Fail -> plFail alt | Slow -> p25_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k343 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c0_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c < 0 then cc alt else plFail alt
 | None -> !r341 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 1:  relop(>,V0,V1):-V0>V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k345 with
  | Fail -> plFail alt | Slow -> p25_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k346 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c1_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then cc alt else plFail alt
 | None -> !r344 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 2:  relop(=<,V0,V1):-V0=<V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: =< *)
  match Jit.match_atomic a0 k348 with
  | Fail -> plFail alt | Slow -> p25_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k349 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c2_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then cc alt else plFail alt
 | None -> !r347 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 3:  relop(>=,V0,V1):-V0>=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: >= *)
  match Jit.match_atomic a0 k351 with
  | Fail -> plFail alt | Slow -> p25_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k352 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c3_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c >= 0 then cc alt else plFail alt
 | None -> !r350 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 4:  relop(=\=,V0,V1):-V0=\=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: =\= *)
  match Jit.match_atomic a0 k354 with
  | Fail -> plFail alt | Slow -> p25_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c4_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k355 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c4_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c4_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <> 0 then cc alt else plFail alt
 | None -> !r353 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)

(* clause 5:  relop(=:=,V0,V1):-V0=:=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p25_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p25_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: =:= *)
  match Jit.match_atomic a0 k357 with
  | Fail -> plFail alt | Slow -> p25_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  p25_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p25_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 k358 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> flush_wakeups (fun alt -> p25_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p25_c5_body v0 v1 (ctx:pl_context) cc alt =
  (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c = 0 then cc alt else plFail alt
 | None -> !r356 [| v0; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt)


(* ==========================================================================
   user:t_def/3

   %% clause 0:  t_def(fac,[V0],cond(V0=0,1,V0*fac(V0-1))).
   %% clause 1:  t_def(quick,[V0],cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0)))))).
   %% clause 2:  t_def(quick2,[V0],append(quick(hd(V0)),quick(tl(V0)))).
   %% clause 3:  t_def(split,[V1,V0],cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0)))))).
   %% clause 4:  t_def(inserthead,[V1,V0],[[V1|hd(V0)]|tl(V0)]).
   %% clause 5:  t_def(inserttail,[V1,V0],[hd(V0),V1|tl(V0)]).
   %% clause 6:  t_def(append,[V1,V0],cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)])).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p37 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p37_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p37_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "append" -> p37_c6 a0 a1 a2 ctx cc alt | "fac" -> p37_c0 a0 a1 a2 ctx cc alt | "inserthead" -> p37_c4 a0 a1 a2 ctx cc alt | "inserttail" -> p37_c5 a0 a1 a2 ctx cc alt | "quick" -> p37_c1 a0 a1 a2 ctx cc alt | "quick2" -> p37_c2 a0 a1 a2 ctx cc alt | "split" -> p37_c3 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  t_def(fac,[V0],cond(V0=0,1,V0*fac(V0-1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: fac *)
  match Jit.match_atomic a0 k384 with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t385 = tail_of_CONS c in
        match Jit.match_atomic t385 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=0,1,V0*fac(V0-1)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x386 = xs.(0) in let x391 = xs.(1) in let x393 = xs.(2) in
        let st = match pl_deref x386 with
          | `Compound2 ("=", x387, x388) ->
              (match Jit.unify_sync v0 x387 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x388 k389 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; k390 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x391 k392 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x393 with
          | `Compound2 ("*", x394, x395) ->
              (match Jit.unify_sync v0 x394 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x395 with
                | `Compound1 ("fac", x396) ->
                    (let st = match pl_deref x396 with
                      | `Pair (x397, x398) ->
                          (match Jit.unify_sync v0 x397 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x398 k399 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "-" [| v0; k400 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "-" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "fac" [| ((pl_callable "-" [| v0; k401 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "fac" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; k402 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "*" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; k403 |]) :> plTerm); k404; ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; k405 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p37_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k406 (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; k407 |]) :> plTerm); k408; ((pl_callable "*" [| v0; ((pl_callable "fac" [| ((pl_callable "-" [| v0; k409 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p37_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  t_def(quick,[V0],cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quick *)
  match Jit.match_atomic a0 k410 with
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t411 = tail_of_CONS c in
        match Jit.match_atomic t411 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=[],[],cond(tl(V0)=[],V0,quick2(split(hd(V0),tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x412 = xs.(0) in let x415 = xs.(1) in let x416 = xs.(2) in
        let st = match pl_deref x412 with
          | `Compound2 ("=", x413, x414) ->
              (match Jit.unify_sync v0 x413 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x414 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x415 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x416 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x417 = xs.(0) in let x421 = xs.(1) in let x422 = xs.(2) in
              let st = match pl_deref x417 with
                | `Compound2 ("=", x418, x420) ->
                    (let st = match pl_deref x418 with
                      | `Compound1 ("tl", x419) ->
                          (match Jit.unify_sync v0 x419 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x420 Jit.nil with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x421 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x422 with
                | `Compound1 ("quick2", x423) ->
                    (let st = match pl_deref x423 with
                      | `Compound2 ("split", x424, x426) ->
                          (let st = match pl_deref x424 with
                            | `Compound1 ("hd", x425) ->
                                (match Jit.unify_sync v0 x425 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "hd" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x426 with
                            | `Compound1 ("tl", x427) ->
                                (match Jit.unify_sync v0 x427 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "quick2" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p37_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k428 (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); Jit.nil; ((pl_callable "cond" [| ((pl_callable "=" [| ((pl_callable "tl" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm); v0; ((pl_callable "quick2" [| ((pl_callable "split" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p37_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  t_def(quick2,[V0],append(quick(hd(V0)),quick(tl(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quick2 *)
  match Jit.match_atomic a0 k429 with
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t430 = tail_of_CONS c in
        match Jit.match_atomic t430 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: append(quick(hd(V0)),quick(tl(V0))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x431, x434) ->
        (let st = match pl_deref x431 with
          | `Compound1 ("quick", x432) ->
              (let st = match pl_deref x432 with
                | `Compound1 ("hd", x433) ->
                    (match Jit.unify_sync v0 x433 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x434 with
          | `Compound1 ("quick", x435) ->
              (let st = match pl_deref x435 with
                | `Compound1 ("tl", x436) ->
                    (match Jit.unify_sync v0 x436 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quick" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p37_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k437 (fun alt -> Jit.unify a1 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "quick" [| ((pl_callable "hd" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "quick" [| ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p37_c2_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c2_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  t_def(split,[V1,V0],cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0)))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: split *)
  match Jit.match_atomic a0 k438 with
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t439 = tail_of_CONS c in
        let st, v0 = match pl_deref t439 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t440 = tail_of_CONS c in
              match Jit.match_atomic t440 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V0=[],[[V1]],cond(hd(V0)=<V1,inserthead(hd(V0),split(V1,tl(V0))),inserttail(hd(V0),split(V1,tl(V0))))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x441 = xs.(0) in let x444 = xs.(1) in let x449 = xs.(2) in
        let st = match pl_deref x441 with
          | `Compound2 ("=", x442, x443) ->
              (match Jit.unify_sync v0 x442 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x443 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x444 with
          | #is_CONS as c ->
              (let h445 = head_of_CONS c and t448 = tail_of_CONS c in
              let st = match pl_deref h445 with
                | #is_CONS as c ->
                    (let h446 = head_of_CONS c and t447 = tail_of_CONS c in
                    match Jit.unify_sync v1 h446 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic t447 Jit.nil with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 Jit.nil)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic t448 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x449 with
          | `CompoundN ("cond", xs) when Array.length xs = 3 ->
              (let x450 = xs.(0) in let x454 = xs.(1) in let x461 = xs.(2) in
              let st = match pl_deref x450 with
                | `Compound2 ("=<", x451, x453) ->
                    (let st = match pl_deref x451 with
                      | `Compound1 ("hd", x452) ->
                          (match Jit.unify_sync v0 x452 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x453 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "=<" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x454 with
                | `Compound2 ("inserthead", x455, x457) ->
                    (let st = match pl_deref x455 with
                      | `Compound1 ("hd", x456) ->
                          (match Jit.unify_sync v0 x456 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x457 with
                      | `Compound2 ("split", x458, x459) ->
                          (match Jit.unify_sync v1 x458 with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x459 with
                            | `Compound1 ("tl", x460) ->
                                (match Jit.unify_sync v0 x460 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserthead" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x461 with
                | `Compound2 ("inserttail", x462, x464) ->
                    (let st = match pl_deref x462 with
                      | `Compound1 ("hd", x463) ->
                          (match Jit.unify_sync v0 x463 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "hd" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x464 with
                      | `Compound2 ("split", x465, x466) ->
                          (match Jit.unify_sync v1 x465 with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x466 with
                            | `Compound1 ("tl", x467) ->
                                (match Jit.unify_sync v0 x467 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "tl" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "split" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "inserttail" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cond" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p37_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k468 (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v0; Jit.nil |]) :> plTerm); (Jit.cons (Jit.cons v1 Jit.nil) Jit.nil); ((pl_callable "cond" [| ((pl_callable "=<" [| ((pl_callable "hd" [| v0 |]) :> plTerm); v1 |]) :> plTerm); ((pl_callable "inserthead" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "inserttail" [| ((pl_callable "hd" [| v0 |]) :> plTerm); ((pl_callable "split" [| v1; ((pl_callable "tl" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p37_c3_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  t_def(inserthead,[V1,V0],[[V1|hd(V0)]|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: inserthead *)
  match Jit.match_atomic a0 k469 with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t470 = tail_of_CONS c in
        let st, v0 = match pl_deref t470 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t471 = tail_of_CONS c in
              match Jit.match_atomic t471 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [[V1|hd(V0)]|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h472 = head_of_CONS c and t476 = tail_of_CONS c in
        let st = match pl_deref h472 with
          | #is_CONS as c ->
              (let h473 = head_of_CONS c and t474 = tail_of_CONS c in
              match Jit.unify_sync v1 h473 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref t474 with
                | `Compound1 ("hd", x475) ->
                    (match Jit.unify_sync v0 x475 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t476 with
          | `Compound1 ("tl", x477) ->
              (match Jit.unify_sync v0 x477 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "tl" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p37_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k478 (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 (Jit.cons (Jit.cons v1 ((pl_callable "hd" [| v0 |]) :> plTerm)) ((pl_callable "tl" [| v0 |]) :> plTerm)) (fun alt -> flush_wakeups (fun alt -> p37_c4_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c4_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  t_def(inserttail,[V1,V0],[hd(V0),V1|tl(V0)]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: inserttail *)
  match Jit.match_atomic a0 k479 with
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t480 = tail_of_CONS c in
        let st, v0 = match pl_deref t480 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t481 = tail_of_CONS c in
              match Jit.match_atomic t481 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: [hd(V0),V1|tl(V0)] *)
  let st = match pl_deref a2 with
    | #is_CONS as c ->
        (let h482 = head_of_CONS c and t484 = tail_of_CONS c in
        let st = match pl_deref h482 with
          | `Compound1 ("hd", x483) ->
              (match Jit.unify_sync v0 x483 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "hd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t484 with
          | #is_CONS as c ->
              (let h485 = head_of_CONS c and t486 = tail_of_CONS c in
              match Jit.unify_sync v1 h485 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref t486 with
                | `Compound1 ("tl", x487) ->
                    (match Jit.unify_sync v0 x487 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "tl" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm)))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p37_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k488 (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 (Jit.cons ((pl_callable "hd" [| v0 |]) :> plTerm) (Jit.cons v1 ((pl_callable "tl" [| v0 |]) :> plTerm))) (fun alt -> flush_wakeups (fun alt -> p37_c5_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c5_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  t_def(append,[V1,V0],cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p37_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p37_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append *)
  match Jit.match_atomic a0 k489 with
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t490 = tail_of_CONS c in
        let st, v0 = match pl_deref t490 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t491 = tail_of_CONS c in
              match Jit.match_atomic t491 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: cond(V1=[],V0,[hd(V1)|append(tl(V1),V0)]) *)
  let st = match pl_deref a2 with
    | `CompoundN ("cond", xs) when Array.length xs = 3 ->
        (let x492 = xs.(0) in let x495 = xs.(1) in let x496 = xs.(2) in
        let st = match pl_deref x492 with
          | `Compound2 ("=", x493, x494) ->
              (match Jit.unify_sync v1 x493 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x494 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "=" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x495 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x496 with
          | #is_CONS as c ->
              (let h497 = head_of_CONS c and t499 = tail_of_CONS c in
              let st = match pl_deref h497 with
                | `Compound1 ("hd", x498) ->
                    (match Jit.unify_sync v1 x498 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "hd" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "hd" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref t499 with
                | `Compound2 ("append", x500, x502) ->
                    (let st = match pl_deref x500 with
                      | `Compound1 ("tl", x501) ->
                          (match Jit.unify_sync v1 x501 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "tl" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "tl" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x502 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "append" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cond" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p37_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p37_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p37_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k503 (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> Jit.unify a2 ((pl_callable "cond" [| ((pl_callable "=" [| v1; Jit.nil |]) :> plTerm); v0; (Jit.cons ((pl_callable "hd" [| v1 |]) :> plTerm) ((pl_callable "append" [| ((pl_callable "tl" [| v1 |]) :> plTerm); v0 |]) :> plTerm)) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p37_c6_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p37_c6_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:unionv/3

   %% clause 0:  unionv([],V0,V0).
   %% clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p32 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p32_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p32_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p32_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p32_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  unionv([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p32_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p32_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p32_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  unionv([V1|V0],V2,V3):-unionv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p32_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p32_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p32_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p32_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p32_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p32_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p32_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:unionv_2/4

   %% clause 0:  unionv_2([],V0,V1,[V0|V1]).
   %% clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p39 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p39_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p39_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p39_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p39_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  unionv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h508 = head_of_CONS c and t509 = tail_of_CONS c in
        match Jit.unify_sync v0 h508 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 t509 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p39_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p39_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups (fun alt -> p39_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  unionv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),unionv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p39_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p39_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p39_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p39_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p39_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p39_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v5; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p27 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:unionv_3/6

   %% clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4).
   %% clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4).
   %% clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p27 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p27_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p27_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p27_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p27_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p27_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  unionv_3(<,V0,V1,V2,V3,[V0|V4]):-unionv_2(V1,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k359 with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h360 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h360 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k361 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p27_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v1) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  unionv_3(=,V0,V1,V2,V3,[V0|V4]):-unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k362 with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h363 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h363 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k364 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p27_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  unionv_3(>,V0,V1,V2,V3,[V2|V4]):-unionv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p27_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k365 with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V2|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h366 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v2 h366 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p27_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p27_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p27_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k367 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v2 v4) (fun alt -> flush_wakeups (fun alt -> p27_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p27_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p39 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_vars/2

   %% clause 0:  t_vars(V0,[[V0]]):-var(V0),!.
   %% clause 1:  t_vars(V0,[[]]):-atomic(V0),!.
   %% clause 2:  t_vars([V0],[[]]):-atomic(V0),!.
   %% clause 3:  t_vars([V6|V5],[V4,[V1|V0],[V3|V2]]):-t_vars(V6,[V1|V0]),t_vars(V5,[V3|V2]),unionv(V1,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | #is_CONS -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 ctx cc alt) alt)) alt)) alt)
  | _ -> p22_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  t_vars(V0,[[V0]]):-var(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [[V0]] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h253 = head_of_CONS c and t256 = tail_of_CONS c in
        let st = match pl_deref h253 with
          | #is_CONS as c ->
              (let h254 = head_of_CONS c and t255 = tail_of_CONS c in
              match Jit.unify_sync v0 h254 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic t255 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v0 Jit.nil)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t256 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 ctx cc alt | Ok ->
  p22_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v0 Jit.nil) Jit.nil) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 (ctx:pl_context) cc alt =
  (let kk252 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s83 [| v0 |] ctx alt then kk252 alt else plFail alt))

(* clause 1:  t_vars(V0,[[]]):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k258 with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 ctx cc alt | Ok ->
  p22_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k259 (fun alt -> flush_wakeups (fun alt -> p22_c1_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v0 (ctx:pl_context) cc alt =
  (let kk257 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s30 [| v0 |] ctx alt then kk257 alt else plFail alt))

(* clause 2:  t_vars([V0],[[]]):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t261 = tail_of_CONS c in
        match Jit.match_atomic t261 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[]] *)
  match Jit.match_ground a1 k262 with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 ctx cc alt | Ok ->
  p22_c2_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 Jit.nil) (fun alt -> Jit.unify a1 k263 (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 (ctx:pl_context) cc alt =
  (let kk260 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s30 [| v0 |] ctx alt then kk260 alt else plFail alt))

(* clause 3:  t_vars([V6|V5],[V4,[V1|V0],[V3|V2]]):-t_vars(V6,[V1|V0]),t_vars(V5,[V3|V2]),unionv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V6|V5] *)
  let st, v6, v5 = match pl_deref a0 with
    | #is_CONS as c ->
        let v6 = head_of_CONS c and v5 = tail_of_CONS c in
        (Ok, v6, v5)
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 v5); (Ok, v6, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V4,[V1|V0],[V3|V2]] *)
  let st, v4, v1, v0, v3, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t264 = tail_of_CONS c in
        let st, v1, v0, v3, v2 = match pl_deref t264 with
          | #is_CONS as c ->
              (let h265 = head_of_CONS c and t266 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref h265 with
                | #is_CONS as c ->
                    let v1 = head_of_CONS c and v0 = tail_of_CONS c in
                    (Ok, v1, v0)
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 v0); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2 = match pl_deref t266 with
                | #is_CONS as c ->
                    (let h267 = head_of_CONS c and t268 = tail_of_CONS c in
                    let st, v3, v2 = match pl_deref h267 with
                      | #is_CONS as c ->
                          let v3 = head_of_CONS c and v2 = tail_of_CONS c in
                          (Ok, v3, v2)
                      | `V _ as v ->
                          let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                      | _ -> (Fail, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    match Jit.match_atomic t268 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v3, v2))
                | `V _ as v ->
                    let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v3 v2) Jit.nil); (Ok, v3, v2)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v1, v0, v3, v2))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil)); (Ok, v1, v0, v3, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v1, v0, v3, v2))
    | `V _ as v ->
        let v4 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))); (Ok, v4, v1, v0, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 ctx cc alt | Ok ->
  p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v6 v5) (fun alt -> Jit.unify a1 (Jit.cons v4 (Jit.cons (Jit.cons v1 v0) (Jit.cons (Jit.cons v3 v2) Jit.nil))) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v6 v5 v4 v1 v0 v3 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c3_body v6 v5 v4 v1 v0 v3 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v6) ((Jit.cons v1 v0)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v5) ((Jit.cons v3 v2)) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p32 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:t_trans/4

   %% clause 0:  t_trans(V0,V1,V2,[V1|k]):-(atomic(V1);var(V1),V1\==V0),!.
   %% clause 1:  t_trans(V0,V1,V2,i):-V0==V1,!.
   %% clause 2:  t_trans(V0,V1,[V3|V2],[V1|k]):-notinv(V0,V3).
   %% clause 3:  t_trans(V0,[V2|V1],[V5,V3,V4],V6):-V3=[V8|V13],V4=[V7|V12],(atom(V1);V12=[V11,[V9|V10]],V9\==[]),t_rule1(V0,V1,V7,V4,V2,V8,V3,V6).
   %% clause 4:  t_trans(V0,[V3,V2|V1],[V6,V4,V5],V7):-V4=[V10|V16],V5=[V15,V9,V14],V14=[V13|V12],V9=[V8|V11],t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p23_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c2 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c3 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p23_c4 a0 a1 a2 a3 ctx cc alt) alt)) alt)) alt)) alt)

(* clause 0:  t_trans(V0,V1,V2,[V1|k]):-(atomic(V1);var(V1),V1\==V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h271 = head_of_CONS c and t272 = tail_of_CONS c in
        match Jit.unify_sync v1 h271 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t272 k273 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 k274)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p23_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v1 k275) (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk269 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (let kk270 = (fun alt ->
      (if s61 [| v1; v0 |] ctx alt then kk269 alt else plFail alt)) in (if s83 [| v1 |] ctx alt then kk270 alt else plFail alt))) alt in (if s30 [| v1 |] ctx alt then kk269 alt else plFail alt)))

(* clause 1:  t_trans(V0,V1,V2,i):-V0==V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: i *)
  match Jit.match_atomic a3 k277 with
  | Fail -> plFail alt | Slow -> p23_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p23_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 k278 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk276 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s59 [| v0; v1 |] ctx alt then kk276 alt else plFail alt))

(* clause 2:  t_trans(V0,V1,[V3|V2],[V1|k]):-notinv(V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c2 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c2_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: [V3|V2] *)
  let st, v3, v2 = match pl_deref a2 with
    | #is_CONS as c ->
        let v3 = head_of_CONS c and v2 = tail_of_CONS c in
        (Ok, v3, v2)
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 v2); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: [V1|k] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h279 = head_of_CONS c and t280 = tail_of_CONS c in
        match Jit.unify_sync v1 h279 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic t280 k281 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v1 k282)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p23_c2_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p23_c2_body v0 v1 v3 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c2_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 (Jit.cons v3 v2) (fun alt -> Jit.unify a3 (Jit.cons v1 k283) (fun alt -> flush_wakeups (fun alt -> p23_c2_body v0 v1 v3 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c2_body v0 v1 v3 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 3:  t_trans(V0,[V2|V1],[V5,V3,V4],V6):-V3=[V8|V13],V4=[V7|V12],(atom(V1);V12=[V11,[V9|V10]],V9\==[]),t_rule1(V0,V1,V7,V4,V2,V8,V3,V6). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c3 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c3_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V2|V1] *)
  let st, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: [V5,V3,V4] *)
  let st, v5, v3, v4 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v5 = head_of_CONS c and t285 = tail_of_CONS c in
        let st, v3, v4 = match pl_deref t285 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t286 = tail_of_CONS c in
              let st, v4 = match pl_deref t286 with
                | #is_CONS as c ->
                    (let v4 = head_of_CONS c and t287 = tail_of_CONS c in
                    match Jit.match_atomic t287 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v4))
                | `V _ as v ->
                    let v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 Jit.nil); (Ok, v4)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v3, v4))
          | `V _ as v ->
              let v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v4 Jit.nil)); (Ok, v3, v4)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v5, v3, v4))
    | `V _ as v ->
        let v5 = plFreshVar () and v3 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))); (Ok, v5, v3, v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c3_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V6 *)
  let v6 = a3 in
  p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c3_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v5 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v2 v1) (fun alt -> Jit.unify a2 (Jit.cons v5 (Jit.cons v3 (Jit.cons v4 Jit.nil))) (fun alt -> Jit.unify a3 v6 (fun alt -> flush_wakeups (fun alt -> p23_c3_body v0 v2 v1 v5 v3 v4 v6 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c3_body v0 v2 v1 v5 v3 v4 v6 (ctx:pl_context) cc alt =
  let v10 = plFreshVar () in let v9 = plFreshVar () in let v11 = plFreshVar () in let v12 = plFreshVar () in let v7 = plFreshVar () in let v13 = plFreshVar () in let v8 = plFreshVar () in 
  plUnify v3 (Jit.cons v8 v13) (fun alt -> flush_wakeups (fun alt ->
      plUnify v4 (Jit.cons v7 v12) (fun alt -> flush_wakeups (fun alt ->
      (let kk284 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v0) (v1) (v7) (v4) (v2) (v8) (v3) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (let alt = plPushAlt (fun alt -> plUnify v12 (Jit.cons v11 (Jit.cons (Jit.cons v9 v10) Jit.nil)) (fun alt -> flush_wakeups (fun alt ->
      (if s61 [| v9; Jit.nil |] ctx alt then kk284 alt else plFail alt)) alt) alt) alt in (if s227 [| v1 |] ctx alt then kk284 alt else plFail alt)))) alt) alt) alt) alt

(* clause 4:  t_trans(V0,[V3,V2|V1],[V6,V4,V5],V7):-V4=[V10|V16],V5=[V15,V9,V14],V14=[V13|V12],V9=[V8|V11],t_rule2(V0,V1,V2,V8,V9,V3,V10,V4,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c4 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c4_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t288 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t288 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: [V6,V4,V5] *)
  let st, v6, v4, v5 = match pl_deref a2 with
    | #is_CONS as c ->
        (let v6 = head_of_CONS c and t289 = tail_of_CONS c in
        let st, v4, v5 = match pl_deref t289 with
          | #is_CONS as c ->
              (let v4 = head_of_CONS c and t290 = tail_of_CONS c in
              let st, v5 = match pl_deref t290 with
                | #is_CONS as c ->
                    (let v5 = head_of_CONS c and t291 = tail_of_CONS c in
                    match Jit.match_atomic t291 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v5))
                | `V _ as v ->
                    let v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v5 Jit.nil); (Ok, v5)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v4, v5))
          | `V _ as v ->
              let v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v5 Jit.nil)); (Ok, v4, v5)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v4, v5))
    | `V _ as v ->
        let v6 = plFreshVar () and v4 = plFreshVar () and v5 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))); (Ok, v6, v4, v5)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p23_c4_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 4: V7 *)
  let v7 = a3 in
  p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c4_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v6 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a2 (Jit.cons v6 (Jit.cons v4 (Jit.cons v5 Jit.nil))) (fun alt -> Jit.unify a3 v7 (fun alt -> flush_wakeups (fun alt -> p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c4_body v0 v3 v2 v1 v6 v4 v5 v7 (ctx:pl_context) cc alt =
  let v11 = plFreshVar () in let v8 = plFreshVar () in let v12 = plFreshVar () in let v13 = plFreshVar () in let v14 = plFreshVar () in let v9 = plFreshVar () in let v15 = plFreshVar () in let v16 = plFreshVar () in let v10 = plFreshVar () in 
  plUnify v4 (Jit.cons v10 v16) (fun alt -> flush_wakeups (fun alt ->
      plUnify v5 (Jit.cons v15 (Jit.cons v9 (Jit.cons v14 Jit.nil))) (fun alt -> flush_wakeups (fun alt ->
      plUnify v14 (Jit.cons v13 v12) (fun alt -> flush_wakeups (fun alt ->
      plUnify v9 (Jit.cons v8 v11) (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v0) (v1) (v2) (v8) (v9) (v3) (v10) (v4) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt) alt) alt) alt) alt) alt) alt

(* ==========================================================================
   user:t_rule1/8

   %% clause 0:  t_rule1(V0,V1,V2,V3,V4,V5,V6,V1):-notinv(V0,V2),V0==V4,!.
   %% clause 1:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V7,V1|b]):-notinv(V0,V2),inv(V0,V5),V0\==V4,!,t_trans(V0,V4,V6,V7).
   %% clause 2:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V4,V7|c]):-notinv(V0,V5),!,t_trans(V0,V1,V3,V7).
   %% clause 3:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V8,V7|s]):-t_trans(V0,V1,V3,V7),t_trans(V0,V4,V6,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p16 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt) alt)) alt)) alt)

(* clause 0:  t_rule1(V0,V1,V2,V3,V4,V5,V6,V1):-notinv(V0,V2),V0==V4,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 8: V1 *)
  match Jit.unify_sync v1 a7 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v1 (fun alt -> flush_wakeups (fun alt -> p16_c0_body v0 v1 v2 v3 v4 v5 v6 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v0 v1 v2 v3 v4 v5 v6 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk58 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s59 [| v0; v4 |] ctx alt then kk58 alt else plFail alt))) alt) alt else plFail alt)

(* clause 1:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V7,V1|b]):-notinv(V0,V2),inv(V0,V5),V0\==V4,!,t_trans(V0,V4,V6,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 8: [V7,V1|b] *)
  let st, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        (let v7 = head_of_CONS c and t62 = tail_of_CONS c in
        let st = match pl_deref t62 with
          | #is_CONS as c ->
              (let h63 = head_of_CONS c and t64 = tail_of_CONS c in
              match Jit.unify_sync v1 h63 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic t64 k65 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 k66)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v7))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v7 (Jit.cons v1 k67)), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v7 (Jit.cons v1 k68)) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk60 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s61 [| v0; v4 |] ctx alt then kk60 alt else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 2:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V4,V7|c]):-notinv(V0,V5),!,t_trans(V0,V1,V3,V7). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 8: [V4,V7|c] *)
  let st, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        (let h69 = head_of_CONS c and t70 = tail_of_CONS c in
        match Jit.unify_sync v4 h69 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v7 = match pl_deref t70 with
          | #is_CONS as c ->
              (let v7 = head_of_CONS c and t71 = tail_of_CONS c in
              match Jit.match_atomic t71 k72 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v7))
          | `V _ as v ->
              let v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 k73); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v7))
    | `V _ as v ->
        let v7 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v4 (Jit.cons v7 k74)), v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v4 (Jit.cons v7 k75)) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 3:  t_rule1(V0,V1,V2,V3,V4,V5,V6,[V8,V7|s]):-t_trans(V0,V1,V3,V7),t_trans(V0,V4,V6,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | [] ->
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
  (* arg 8: [V8,V7|s] *)
  let st, v8, v7 = match pl_deref a7 with
    | #is_CONS as c ->
        (let v8 = head_of_CONS c and t76 = tail_of_CONS c in
        let st, v7 = match pl_deref t76 with
          | #is_CONS as c ->
              (let v7 = head_of_CONS c and t77 = tail_of_CONS c in
              match Jit.match_atomic t77 k78 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v7))
          | `V _ as v ->
              let v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v7 k79); (Ok, v7)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v8, v7))
    | `V _ as v ->
        let v8 = plFreshVar () and v7 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v8 (Jit.cons v7 k80)); (Ok, v8, v7)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 ctx cc alt | Ok ->
  p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v8 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 (Jit.cons v8 (Jit.cons v7 k81)) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 v2 v3 v4 v5 v6 v8 v7 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) (v3) (v7) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v4) (v6) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:t_rule2/9

   %% clause 0:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V1|c]):-V0==V2,notinv(V0,V6),!.
   %% clause 1:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V1|s]):-V0==V2,!,t_trans(V0,V5,V7,V8).
   %% clause 2:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V8,V1|cp]):-inv(V0,V3),notinv(V0,V6),!,t_trans(V0,V2,V4,V8).
   %% clause 3:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V9,V8,V1|sp]):-inv(V0,V3),!,t_trans(V0,V2,V4,V8),t_trans(V0,V5,V7,V9).
   %% clause 4:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V2|V1]):-V0==V5,!.
   %% clause 5:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V2,V1|bp]):-t_trans(V0,V5,V7,V8).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p24 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc (plPushAlt (fun alt -> p24_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt) alt)) alt)) alt)) alt)) alt)

(* clause 0:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V1|c]):-V0==V2,notinv(V0,V6),!. *)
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
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: [V5,V1|c] *)
  let st = match pl_deref a8 with
    | #is_CONS as c ->
        (let h293 = head_of_CONS c and t294 = tail_of_CONS c in
        match Jit.unify_sync v5 h293 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t294 with
          | #is_CONS as c ->
              (let h295 = head_of_CONS c and t296 = tail_of_CONS c in
              match Jit.unify_sync v1 h295 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic t296 k297 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 k298)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v5 (Jit.cons v1 k299))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v5 (Jit.cons v1 k300)) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk292 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) in (if s59 [| v0; v2 |] ctx alt then kk292 alt else plFail alt))

(* clause 1:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V1|s]):-V0==V2,!,t_trans(V0,V5,V7,V8). *)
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
  (* arg 5: V4 *)
  let v4 = a4 in
  (* arg 6: V5 *)
  let v5 = a5 in
  (* arg 7: V6 *)
  let v6 = a6 in
  (* arg 8: V7 *)
  let v7 = a7 in
  (* arg 9: [V8,V1|s] *)
  let st, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let v8 = head_of_CONS c and t302 = tail_of_CONS c in
        let st = match pl_deref t302 with
          | #is_CONS as c ->
              (let h303 = head_of_CONS c and t304 = tail_of_CONS c in
              match Jit.unify_sync v1 h303 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic t304 k305 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 k306)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 k307)), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v8 (Jit.cons v1 k308)) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (let kk301 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) in (if s59 [| v0; v2 |] ctx alt then kk301 alt else plFail alt))

(* clause 2:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V5,V8,V1|cp]):-inv(V0,V3),notinv(V0,V6),!,t_trans(V0,V2,V4,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c2 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 9: [V5,V8,V1|cp] *)
  let st, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let h309 = head_of_CONS c and t310 = tail_of_CONS c in
        match Jit.unify_sync v5 h309 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st, v8 = match pl_deref t310 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t311 = tail_of_CONS c in
              let st = match pl_deref t311 with
                | #is_CONS as c ->
                    (let h312 = head_of_CONS c and t313 = tail_of_CONS c in
                    match Jit.unify_sync v1 h312 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic t313 k314 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 k315)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v8))
          | `V _ as v ->
              let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 k316)), v8)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 k317))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c2_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v5 (Jit.cons v8 (Jit.cons v1 k318))) (fun alt -> flush_wakeups (fun alt -> p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c2_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v0) (v6) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 3:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V9,V8,V1|sp]):-inv(V0,V3),!,t_trans(V0,V2,V4,V8),t_trans(V0,V5,V7,V9). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c3 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 9: [V9,V8,V1|sp] *)
  let st, v9, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let v9 = head_of_CONS c and t319 = tail_of_CONS c in
        let st, v8 = match pl_deref t319 with
          | #is_CONS as c ->
              (let v8 = head_of_CONS c and t320 = tail_of_CONS c in
              let st = match pl_deref t320 with
                | #is_CONS as c ->
                    (let h321 = head_of_CONS c and t322 = tail_of_CONS c in
                    match Jit.unify_sync v1 h321 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic t322 k323 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 k324)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v8))
          | `V _ as v ->
              let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v1 k325)), v8)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v9, v8))
    | `V _ as v ->
        let v9 = plFreshVar () and v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 k326))), v9, v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c3_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v9 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v9 (Jit.cons v8 (Jit.cons v1 k327))) (fun alt -> flush_wakeups (fun alt -> p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c3_body v0 v1 v2 v3 v4 v5 v6 v7 v9 v8 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v2) (v4) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v9) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 4:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V2|V1]):-V0==V5,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c4 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 9: [V2|V1] *)
  let st = match pl_deref a8 with
    | #is_CONS as c ->
        (let h329 = head_of_CONS c and t330 = tail_of_CONS c in
        match Jit.unify_sync v2 h329 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 t330 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c4_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v2 v1) (fun alt -> flush_wakeups (fun alt -> p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c4_body v0 v1 v2 v3 v4 v5 v6 v7 (ctx:pl_context) cc alt =
  (let kk328 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s59 [| v0; v5 |] ctx alt then kk328 alt else plFail alt))

(* clause 5:  t_rule2(V0,V1,V2,V3,V4,V5,V6,V7,[V8,V2,V1|bp]):-t_trans(V0,V5,V7,V8). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c5 a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | [] ->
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
  (* arg 9: [V8,V2,V1|bp] *)
  let st, v8 = match pl_deref a8 with
    | #is_CONS as c ->
        (let v8 = head_of_CONS c and t331 = tail_of_CONS c in
        let st = match pl_deref t331 with
          | #is_CONS as c ->
              (let h332 = head_of_CONS c and t333 = tail_of_CONS c in
              match Jit.unify_sync v2 h332 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref t333 with
                | #is_CONS as c ->
                    (let h334 = head_of_CONS c and t335 = tail_of_CONS c in
                    match Jit.unify_sync v1 h334 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic t335 k336 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v1 k337)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 k338))
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v8))
    | `V _ as v ->
        let v8 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 k339))), v8)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 ctx cc alt | Ok ->
  p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c5_slow a0 a1 a2 a3 a4 a5 a6 a7 a8 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in let v6 = plFreshVar () in let v7 = plFreshVar () in let v8 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 v3 (fun alt -> Jit.unify a4 v4 (fun alt -> Jit.unify a5 v5 (fun alt -> Jit.unify a6 v6 (fun alt -> Jit.unify a7 v7 (fun alt -> Jit.unify a8 (Jit.cons v8 (Jit.cons v2 (Jit.cons v1 k340))) (fun alt -> flush_wakeups (fun alt -> p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 ctx cc alt) alt) alt) alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c5_body v0 v1 v2 v3 v4 v5 v6 v7 v8 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v5) (v7) (v8) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_argvars/3

   %% clause 0:  t_argvars([],V0,V0).
   %% clause 1:  t_argvars([V1|V0],V2,V3):-t_argvars(V0,V2,V4),t_vars(V4,V5),t_trans(V1,V4,V5,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p18_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p18_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  t_argvars([],V0,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V0 *)
  match Jit.unify_sync v0 a2 with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v0 (fun alt -> flush_wakeups (fun alt -> p18_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  t_argvars([V1|V0],V2,V3):-t_argvars(V0,V2,V4),t_vars(V4,V5),t_trans(V1,V4,V5,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p18_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p18_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v1) (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:listify/2

   %% clause 0:  listify(V0,V0):-(var(V0);atomic(V0)),!.
   %% clause 1:  listify(V2,[V1|V0]):-functor(V2,V1,V3),listify_list(1,V3,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p38 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p38_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p38_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  listify(V0,V0):-(var(V0);atomic(V0)),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p38_c0_slow a0 a1 ctx cc alt | Ok ->
  p38_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p38_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c0_body v0 (ctx:pl_context) cc alt =
  (let kk504 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (if s30 [| v0 |] ctx alt then kk504 alt else plFail alt)) alt in (if s83 [| v0 |] ctx alt then kk504 alt else plFail alt)))

(* clause 1:  listify(V2,[V1|V0]):-functor(V2,V1,V3),listify_list(1,V3,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p38_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p38_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p38_c1_slow a0 a1 ctx cc alt | Ok ->
  p38_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p38_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p38_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p38_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r507 [| v2; v1; v3 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (k506) (v3) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:listify_list/4

   %% clause 0:  listify_list(V0,V1,V2,[]):-V0>V1,!.
   %% clause 1:  listify_list(V0,V1,V2,[V4|V3]):-V0=<V1,!,arg(V0,V2,V6),listify(V6,V4),V5isV0+1,listify_list(V5,V1,V2,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p15 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p15_c1 a0 a1 a2 a3 ctx cc alt) alt)

(* clause 0:  listify_list(V0,V1,V2,[]):-V0>V1,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [] *)
  match Jit.match_atomic a3 Jit.nil with
  | Fail -> plFail alt | Slow -> p15_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p15_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 Jit.nil (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let kk50 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c > 0 then kk50 alt else plFail alt
 | None -> (if s51 [| v0; v1 |] ctx alt then kk50 alt else plFail alt)))

(* clause 1:  listify_list(V0,V1,V2,[V4|V3]):-V0=<V1,!,arg(V0,V2,V6),listify(V6,V4),V5isV0+1,listify_list(V5,V1,V2,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  (* arg 4: [V4|V3] *)
  let st, v4, v3 = match pl_deref a3 with
    | #is_CONS as c ->
        let v4 = head_of_CONS c and v3 = tail_of_CONS c in
        (Ok, v4, v3)
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 v3); (Ok, v4, v3)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p15_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p15_c1_body v0 v1 v2 v4 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> Jit.unify a3 (Jit.cons v4 v3) (fun alt -> flush_wakeups (fun alt -> p15_c1_body v0 v1 v2 v4 v3 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c1_body v0 v1 v2 v4 v3 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v6 = plFreshVar () in 
  (let kk56 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r55 [| v0; v2; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk53 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k52) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk53 alt) alt
 | None -> !r2 [| v5; ((pl_callable "+" [| v0; k54 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk53 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r55 [| v0; v2; v6 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v6) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk53 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.add (Jit.int_of v0) k52) with Jit.Not_int -> None) with
 | Some z -> plUnify v5 (plIntTerm_of_z z) (fun alt -> flush_wakeups kk53 alt) alt
 | None -> !r2 [| v5; ((pl_callable "+" [| v0; k54 |]) :> plTerm) |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk53 alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)), cp)))) in (match (try Some (Z.compare (Jit.int_of v0) (Jit.int_of v1)) with Jit.Not_int -> None) with
 | Some c -> if c <= 0 then kk56 alt else plFail alt
 | None -> (if s57 [| v0; v1 |] ctx alt then kk56 alt else plFail alt)))


(* ==========================================================================
   user:t/3

   %% clause 0:  t(V0,V1,V2):-listify(V1,V4),curry(V4,V3),t_argvars(V0,V3,V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p40 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p40_c0 a0 a1 a2 ctx cc alt

(* clause 0:  t(V0,V1,V2):-listify(V1,V4),curry(V4,V3),t_argvars(V0,V3,V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p40_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p40_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p40_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p40_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p40_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p40_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v0) (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:t_append/4

   %% clause 0:  t_append(V0,V0,V1,V1).
   %% clause 1:  t_append([V1|V0],V2,V3,[V1|V4]):-t_append(V0,V2,V3,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p28 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | #is_CONS -> p28_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p28_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | _ -> p28_c0 a0 a1 a2 a3 ctx cc alt

(* clause 0:  t_append(V0,V0,V1,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V1 *)
  match Jit.unify_sync v1 a3 with
  | Fail -> plFail alt | Slow -> p28_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p28_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v1 (fun alt -> flush_wakeups (fun alt -> p28_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  t_append([V1|V0],V2,V3,[V1|V4]):-t_append(V0,V2,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p28_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: [V1|V4] *)
  let st, v4 = match pl_deref a3 with
    | #is_CONS as c ->
        (let h368 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v1 h368 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p28_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p28_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p28_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 (Jit.cons v1 v4) (fun alt -> flush_wakeups (fun alt -> p28_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p28_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v0) (v2) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:t_reduce/2

   %% clause 0:  t_reduce(V1,V0):-atomic(V1),!,V0=V1.
   %% clause 1:  t_reduce([V3,V2|'.'],[V1,V0|'.']):-t_reduce(V2,V0),!,t_reduce(V3,V1),!.
   %% clause 2:  t_reduce(V1,V0):-t_append(V2,V3,V4,V1),t_redex(V4,V3),!,t_reduce(V2,V0),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p9 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt)
  | #is_CONS -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)) alt)
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c2 a0 a1 ctx cc alt) alt)

(* clause 0:  t_reduce(V1,V0):-atomic(V1),!,V0=V1. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let kk29 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      plUnify v0 v1 cc alt) alt else raise (CutTo (cp.depth, (fun alt ->
      plUnify v0 v1 cc alt), cp)))) in (if s30 [| v1 |] ctx alt then kk29 alt else plFail alt))

(* clause 1:  t_reduce([V3,V2|'.'],[V1,V0|'.']):-t_reduce(V2,V0),!,t_reduce(V3,V1),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2|'.'] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t31 = tail_of_CONS c in
        let st, v2 = match pl_deref t31 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t32 = tail_of_CONS c in
              match Jit.match_atomic t32 k33 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 k34); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 k35)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1,V0|'.'] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t36 = tail_of_CONS c in
        let st, v0 = match pl_deref t36 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t37 = tail_of_CONS c in
              match Jit.match_atomic t37 k38 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k39); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 k40)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p9_c1_slow a0 a1 ctx cc alt | Ok ->
  p9_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 k41)) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 k42)) (fun alt -> flush_wakeups (fun alt -> p9_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)

(* clause 2:  t_reduce(V1,V0):-t_append(V2,V3,V4,V1),t_redex(V4,V3),!,t_reduce(V2,V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c2_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c2_body v1 v0 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p28 (v2) (v3) (v4) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p21 (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)) alt else raise (CutTo (cp.depth, (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt else plFail alt)), cp)))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:t_redex/2

   %% clause 0:  t_redex([V4,V3,V1,V0|sp],[[V2|V3],[V2|V1]|V0]):-t_reduce(V4,V2).
   %% clause 1:  t_redex([V3,V2,V1,V0|bp],[[V3|V2],V1|V0]).
   %% clause 2:  t_redex([V2,V3,V1,V0|cp],[V3,[V2|V1]|V0]).
   %% clause 3:  t_redex([V3,V2,V0|s],[[V1|V2],V1|V0]):-t_reduce(V3,V1).
   %% clause 4:  t_redex([V2,V1,V0|b],[[V2|V1]|V0]).
   %% clause 5:  t_redex([V1,V2,V0|c],[V2,V1|V0]).
   %% clause 6:  t_redex([V1,V0|k],V0).
   %% clause 7:  t_redex([V0|i],V0).
   %% clause 8:  t_redex([V2,V0,V1|cond],V0):-t_reduce(V1,V3),V3=true,!.
   %% clause 9:  t_redex([V0,V2,V1|cond],V0).
   %% clause 10:  t_redex([V1|apply],V0):-t_reduce(V1,V0).
   %% clause 11:  t_redex([V1|hd],V0):-t_reduce(V1,[V2,V0|'.']).
   %% clause 12:  t_redex([V1|tl],V0):-t_reduce(V1,[V0,V2|'.']).
   %% clause 13:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[+,-,*,//,mod]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),eval(V1,V0,V4,V5).
   %% clause 14:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[<,>,=<,>=,=\=,=:=]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),(relop(V1,V4,V5)->V0=true;V0=false),!.
   %% clause 15:  t_redex([V2,V1|=],V0):-t_reduce(V1,V4),t_reduce(V2,V3),(V4=V3->V0=true;V0=false),!.
   %% clause 16:  t_redex([V2|V1],V0):-atom(V1),member(V1,[-]),t_reduce(V2,V4),number(V4),eval1(V1,V3,V4).
   %% clause 17:  t_redex(V1,V0):-concatenate(V2,V6,V1),atom(V6),t_def(V6,V4,V5),t(V4,V5,V3),concatenate(V2,V3,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p21 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_CONS -> p21_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p21_c17 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | _ -> p21_c17 a0 a1 ctx cc alt

(* clause 0:  t_redex([V4,V3,V1,V0|sp],[[V2|V3],[V2|V1]|V0]):-t_reduce(V4,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V4,V3,V1,V0|sp] *)
  let st, v4, v3, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v4 = head_of_CONS c and t92 = tail_of_CONS c in
        let st, v3, v1, v0 = match pl_deref t92 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t93 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t93 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t94 = tail_of_CONS c in
                    let st, v0 = match pl_deref t94 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t95 = tail_of_CONS c in
                          match Jit.match_atomic t95 k96 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k97); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v1, v0))
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 k98)); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v3, v1, v0))
          | `V _ as v ->
              let v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 k99))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v4, v3, v1, v0))
    | `V _ as v ->
        let v4 = plFreshVar () and v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 k100)))); (Ok, v4, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V2|V3],[V2|V1]|V0] *)
  let st, v2 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h101 = head_of_CONS c and t103 = tail_of_CONS c in
        let st, v2 = match pl_deref h101 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t102 = tail_of_CONS c in
              match Jit.unify_sync v3 t102 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v2 v3), v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st = match pl_deref t103 with
          | #is_CONS as c ->
              (let h104 = head_of_CONS c and t107 = tail_of_CONS c in
              let st = match pl_deref h104 with
                | #is_CONS as c ->
                    (let h105 = head_of_CONS c and t106 = tail_of_CONS c in
                    match Jit.unify_sync v2 h105 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 t106 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 t107 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)), v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 a1 ctx cc alt | Ok ->
  p21_c0_body v4 v3 v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v4 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v4 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 k108)))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v2 v3) (Jit.cons (Jit.cons v2 v1) v0)) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v4 v3 v1 v0 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v4 v3 v1 v0 v2 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v4) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  t_redex([V3,V2,V1,V0|bp],[[V3|V2],V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2,V1,V0|bp] *)
  let st, v3, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t109 = tail_of_CONS c in
        let st, v2, v1, v0 = match pl_deref t109 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t110 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t110 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t111 = tail_of_CONS c in
                    let st, v0 = match pl_deref t111 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t112 = tail_of_CONS c in
                          match Jit.match_atomic t112 k113 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k114); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v1, v0))
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 k115)); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v1, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 k116))); (Ok, v2, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1, v0))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 k117)))); (Ok, v3, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V3|V2],V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h118 = head_of_CONS c and t121 = tail_of_CONS c in
        let st = match pl_deref h118 with
          | #is_CONS as c ->
              (let h119 = head_of_CONS c and t120 = tail_of_CONS c in
              match Jit.unify_sync v3 h119 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 t120 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v3 v2)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t121 with
          | #is_CONS as c ->
              (let h122 = head_of_CONS c and t123 = tail_of_CONS c in
              match Jit.unify_sync v1 h122 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 t123 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c1_slow a0 a1 ctx cc alt | Ok ->
  p21_c1_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 k124)))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v3 v2) (Jit.cons v1 v0)) (fun alt -> flush_wakeups (fun alt -> p21_c1_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c1_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  t_redex([V2,V3,V1,V0|cp],[V3,[V2|V1]|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V3,V1,V0|cp] *)
  let st, v2, v3, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t125 = tail_of_CONS c in
        let st, v3, v1, v0 = match pl_deref t125 with
          | #is_CONS as c ->
              (let v3 = head_of_CONS c and t126 = tail_of_CONS c in
              let st, v1, v0 = match pl_deref t126 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t127 = tail_of_CONS c in
                    let st, v0 = match pl_deref t127 with
                      | #is_CONS as c ->
                          (let v0 = head_of_CONS c and t128 = tail_of_CONS c in
                          match Jit.match_atomic t128 k129 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v0))
                      | `V _ as v ->
                          let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k130); (Ok, v0)
                      | `AV _ | `Mut _ -> (Slow, Jit.nil)
                      | _ -> (Fail, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v1, v0))
                | `V _ as v ->
                    let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 k131)); (Ok, v1, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
                | _ -> (Fail, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v3, v1, v0))
          | `V _ as v ->
              let v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 k132))); (Ok, v3, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v3, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v3 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 k133)))); (Ok, v2, v3, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V3,[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h134 = head_of_CONS c and t135 = tail_of_CONS c in
        match Jit.unify_sync v3 h134 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t135 with
          | #is_CONS as c ->
              (let h136 = head_of_CONS c and t139 = tail_of_CONS c in
              let st = match pl_deref h136 with
                | #is_CONS as c ->
                    (let h137 = head_of_CONS c and t138 = tail_of_CONS c in
                    match Jit.unify_sync v2 h137 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 t138 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
                | `AV _ | `Mut _ -> Slow
                | _ -> Fail in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 t139 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c2_slow a0 a1 ctx cc alt | Ok ->
  p21_c2_body v2 v3 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v3 (Jit.cons v1 (Jit.cons v0 k140)))) (fun alt -> Jit.unify a1 (Jit.cons v3 (Jit.cons (Jit.cons v2 v1) v0)) (fun alt -> flush_wakeups (fun alt -> p21_c2_body v2 v3 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c2_body v2 v3 v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  t_redex([V3,V2,V0|s],[[V1|V2],V1|V0]):-t_reduce(V3,V1). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2,V0|s] *)
  let st, v3, v2, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t141 = tail_of_CONS c in
        let st, v2, v0 = match pl_deref t141 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t142 = tail_of_CONS c in
              let st, v0 = match pl_deref t142 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t143 = tail_of_CONS c in
                    match Jit.match_atomic t143 k144 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k145); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 k146)); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v0))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 k147))); (Ok, v3, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V1|V2],V1|V0] *)
  let st, v1 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h148 = head_of_CONS c and t150 = tail_of_CONS c in
        let st, v1 = match pl_deref h148 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t149 = tail_of_CONS c in
              match Jit.unify_sync v2 t149 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v2), v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        let st = match pl_deref t150 with
          | #is_CONS as c ->
              (let h151 = head_of_CONS c and t152 = tail_of_CONS c in
              match Jit.unify_sync v1 h151 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 t152 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)), v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c3_slow a0 a1 ctx cc alt | Ok ->
  p21_c3_body v3 v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 (Jit.cons v0 k153))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v1 v2) (Jit.cons v1 v0)) (fun alt -> flush_wakeups (fun alt -> p21_c3_body v3 v2 v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c3_body v3 v2 v0 v1 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 4:  t_redex([V2,V1,V0|b],[[V2|V1]|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V1,V0|b] *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t154 = tail_of_CONS c in
        let st, v1, v0 = match pl_deref t154 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t155 = tail_of_CONS c in
              let st, v0 = match pl_deref t155 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t156 = tail_of_CONS c in
                    match Jit.match_atomic t156 k157 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k158); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v1, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 k159)); (Ok, v1, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 k160))); (Ok, v2, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [[V2|V1]|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h161 = head_of_CONS c and t164 = tail_of_CONS c in
        let st = match pl_deref h161 with
          | #is_CONS as c ->
              (let h162 = head_of_CONS c and t163 = tail_of_CONS c in
              match Jit.unify_sync v2 h162 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 t163 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v2 v1)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 t164 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons (Jit.cons v2 v1) v0)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c4_slow a0 a1 ctx cc alt | Ok ->
  p21_c4_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 (Jit.cons v0 k165))) (fun alt -> Jit.unify a1 (Jit.cons (Jit.cons v2 v1) v0) (fun alt -> flush_wakeups (fun alt -> p21_c4_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  t_redex([V1,V2,V0|c],[V2,V1|V0]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1,V2,V0|c] *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t166 = tail_of_CONS c in
        let st, v2, v0 = match pl_deref t166 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t167 = tail_of_CONS c in
              let st, v0 = match pl_deref t167 with
                | #is_CONS as c ->
                    (let v0 = head_of_CONS c and t168 = tail_of_CONS c in
                    match Jit.match_atomic t168 k169 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v0))
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k170); (Ok, v0)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v0))
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 k171)); (Ok, v2, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 k172))); (Ok, v1, v2, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V2,V1|V0] *)
  let st = match pl_deref a1 with
    | #is_CONS as c ->
        (let h173 = head_of_CONS c and t174 = tail_of_CONS c in
        match Jit.unify_sync v2 h173 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref t174 with
          | #is_CONS as c ->
              (let h175 = head_of_CONS c and t176 = tail_of_CONS c in
              match Jit.unify_sync v1 h175 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 t176 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0)
          | `AV _ | `Mut _ -> Slow
          | _ -> Fail in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v2 (Jit.cons v1 v0))
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p21_c5_slow a0 a1 ctx cc alt | Ok ->
  p21_c5_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (Jit.cons v2 (Jit.cons v0 k177))) (fun alt -> Jit.unify a1 (Jit.cons v2 (Jit.cons v1 v0)) (fun alt -> flush_wakeups (fun alt -> p21_c5_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c5_body v1 v2 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  t_redex([V1,V0|k],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1,V0|k] *)
  let st, v1, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t178 = tail_of_CONS c in
        let st, v0 = match pl_deref t178 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t179 = tail_of_CONS c in
              match Jit.match_atomic t179 k180 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k181); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 k182)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c6_slow a0 a1 ctx cc alt | Ok ->
  p21_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 (Jit.cons v0 k183)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c6_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c6_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  t_redex([V0|i],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0|i] *)
  let st, v0 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t184 = tail_of_CONS c in
        match Jit.match_atomic t184 k185 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 k186); (Ok, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c7_slow a0 a1 ctx cc alt | Ok ->
  p21_c7_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 k187) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c7_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c7_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  t_redex([V2,V0,V1|cond],V0):-t_reduce(V1,V3),V3=true,!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V0,V1|cond] *)
  let st, v2, v0, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t189 = tail_of_CONS c in
        let st, v0, v1 = match pl_deref t189 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t190 = tail_of_CONS c in
              let st, v1 = match pl_deref t190 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t191 = tail_of_CONS c in
                    match Jit.match_atomic t191 k192 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v1))
                | `V _ as v ->
                    let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k193); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v0, v1))
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v1 k194)); (Ok, v0, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v0, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 k195))); (Ok, v2, v0, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c8_slow a0 a1 ctx cc alt | Ok ->
  p21_c8_body v2 v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v0 (Jit.cons v1 k196))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c8_body v2 v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c8_body v2 v0 v1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      plUnify v3 k188 (fun alt -> flush_wakeups (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) alt) alt) alt) alt else plFail alt)

(* clause 9:  t_redex([V0,V2,V1|cond],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V0,V2,V1|cond] *)
  let st, v0, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v0 = head_of_CONS c and t197 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t197 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t198 = tail_of_CONS c in
              let st, v1 = match pl_deref t198 with
                | #is_CONS as c ->
                    (let v1 = head_of_CONS c and t199 = tail_of_CONS c in
                    match Jit.match_atomic t199 k200 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                    (Ok, v1))
                | `V _ as v ->
                    let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k201); (Ok, v1)
                | `AV _ | `Mut _ -> (Slow, Jit.nil)
                | _ -> (Fail, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
              (Ok, v2, v1))
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 k202)); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v2, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 k203))); (Ok, v0, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p21_c9_slow a0 a1 ctx cc alt | Ok ->
  p21_c9_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v0 (Jit.cons v2 (Jit.cons v1 k204))) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c9_body v0 v2 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c9_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  t_redex([V1|apply],V0):-t_reduce(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|apply] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t205 = tail_of_CONS c in
        match Jit.match_atomic t205 k206 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k207); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c10_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 k208) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c10_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c10_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  t_redex([V1|hd],V0):-t_reduce(V1,[V2,V0|'.']). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|hd] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t211 = tail_of_CONS c in
        match Jit.match_atomic t211 k212 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k213); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c11_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 k214) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c11_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c11_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) ((Jit.cons v2 (Jit.cons v0 k210))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 12:  t_redex([V1|tl],V0):-t_reduce(V1,[V0,V2|'.']). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V1|tl] *)
  let st, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t217 = tail_of_CONS c in
        match Jit.match_atomic t217 k218 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k219); (Ok, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c12_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 k220) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c12_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c12_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) ((Jit.cons v0 (Jit.cons v2 k216))) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 13:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[+,-,*,//,mod]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),eval(V1,V0,V4,V5). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t228 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t228 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c13_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c13_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c13_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk226 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r225 [| v1; k224 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk223 = (fun alt ->
      (let kk221 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p4 (v1) (v0) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if s222 [| v5 |] ctx alt then kk221 alt else plFail alt))) in (if s222 [| v4 |] ctx alt then kk223 alt else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s227 [| v1 |] ctx alt then kk226 alt else plFail alt))

(* clause 14:  t_redex([V3,V2|V1],V0):-atom(V1),member(V1,[<,>,=<,>=,=\=,=:=]),t_reduce(V2,V4),t_reduce(V3,V5),number(V4),number(V5),(relop(V1,V4,V5)->V0=true;V0=false),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2|V1] *)
  let st, v3, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t237 = tail_of_CONS c in
        let st, v2, v1 = match pl_deref t237 with
          | #is_CONS as c ->
              let v2 = head_of_CONS c and v1 = tail_of_CONS c in
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
          | _ -> (Fail, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2, v1))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 v1)); (Ok, v3, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c14_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 v1)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c14_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c14_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk236 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r225 [| v1; k235 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk234 = (fun alt ->
      (let kk233 = (fun alt ->
      (let kk230 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt229 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k232 (fun alt -> flush_wakeups kk230 alt) alt) alt229 in (if not !limits_active || limits_check (ctx.depth + 1) then p25 (v1) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt229; let alt = alt229 in plUnify v0 k231 (fun alt -> flush_wakeups kk230 alt) alt) alt) alt else plFail alt)))) in (if s222 [| v5 |] ctx alt then kk233 alt else plFail alt))) in (if s222 [| v4 |] ctx alt then kk234 alt else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s227 [| v1 |] ctx alt then kk236 alt else plFail alt))

(* clause 15:  t_redex([V2,V1|=],V0):-t_reduce(V1,V4),t_reduce(V2,V3),(V4=V3->V0=true;V0=false),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V1|=] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t242 = tail_of_CONS c in
        let st, v1 = match pl_deref t242 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t243 = tail_of_CONS c in
              match Jit.match_atomic t243 k244 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k245); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 k246)); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c15_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 k247)) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c15_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c15_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk239 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt238 = alt in let alt = plPushAlt (fun alt -> plUnify v0 k241 (fun alt -> flush_wakeups kk239 alt) alt) alt238 in plUnify v4 v3 (fun alt -> flush_wakeups (fun _ -> scc_prune alt238; let alt = alt238 in plUnify v0 k240 (fun alt -> flush_wakeups kk239 alt) alt) alt) alt))) alt) alt else plFail alt)) alt) alt else plFail alt)

(* clause 16:  t_redex([V2|V1],V0):-atom(V1),member(V1,[-]),t_reduce(V2,V4),number(V4),eval1(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c16_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c16_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c16_body v2 v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk250 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then !r225 [| v1; k249 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v2) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk248 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (if s222 [| v4 |] ctx alt then kk248 alt else plFail alt))) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s227 [| v1 |] ctx alt then kk250 alt else plFail alt))

(* clause 17:  t_redex(V1,V0):-concatenate(V2,V6,V1),atom(V6),t_def(V6,V4,V5),t(V4,V5,V3),concatenate(V2,V3,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p21_c17_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p21_c17_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c17_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v6 = plFreshVar () in let v2 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v6) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk251 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p37 (v6) (v4) (v5) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p40 (v4) (v5) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v3) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) in (if s227 [| v6 |] ctx alt then kk251 alt else plFail alt))) alt) alt else plFail alt)


(* ==========================================================================
   user:diffv/3

   %% clause 0:  diffv([],V0,[]).
   %% clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 a2 ctx cc alt) alt)
  | `Nil _ -> p10_c0 a0 a1 a2 ctx cc alt
  | #is_CONS -> p10_c1 a0 a1 a2 ctx cc alt
  | _ -> plFail alt

(* clause 0:  diffv([],V0,[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: [] *)
  match Jit.match_atomic a2 Jit.nil with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 Jit.nil (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  diffv([V1|V0],V2,V3):-diffv_2(V2,V1,V0,V3). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 a2 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  p10_c1_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> flush_wakeups (fun alt -> p10_c1_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v2) (v1) (v0) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* ==========================================================================
   user:diffv_2/4

   %% clause 0:  diffv_2([],V0,V1,[V0|V1]).
   %% clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p34 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p34_c0 a0 a1 a2 a3 ctx cc (plPushAlt (fun alt -> p34_c1 a0 a1 a2 a3 ctx cc alt) alt)
  | `Nil _ -> p34_c0 a0 a1 a2 a3 ctx cc alt
  | #is_CONS -> p34_c1 a0 a1 a2 a3 ctx cc alt
  | _ -> plFail alt

(* clause 0:  diffv_2([],V0,V1,[V0|V1]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c0 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: [V0|V1] *)
  let st = match pl_deref a3 with
    | #is_CONS as c ->
        (let h373 = head_of_CONS c and t374 = tail_of_CONS c in
        match Jit.unify_sync v0 h373 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 t374 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) (Jit.cons v0 v1)
    | `AV _ | `Mut _ -> Slow
    | _ -> Fail in
  match st with
  | Fail -> plFail alt | Slow -> p34_c0_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  p34_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c0_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 (Jit.cons v0 v1) (fun alt -> flush_wakeups (fun alt -> p34_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p34_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  diffv_2([V1|V0],V2,V3,V4):-compare(V5,V2,V1),diffv_3(V5,V2,V3,V1,V0,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p34_c1 a0 a1 a2 a3 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p34_c1_slow a0 a1 a2 a3 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p34_c1_slow a0 a1 a2 a3 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: V3 *)
  let v3 = a2 in
  (* arg 4: V4 *)
  let v4 = a3 in
  p34_c1_body v1 v0 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p34_c1_slow a0 a1 a2 a3 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v1 v0) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 v3 (fun alt -> Jit.unify a3 v4 (fun alt -> flush_wakeups (fun alt -> p34_c1_body v1 v0 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p34_c1_body v1 v0 v2 v3 v4 (ctx:pl_context) cc alt =
  let v5 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then !r28 [| v5; v2; v1 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p35 (v5) (v2) (v3) (v1) (v0) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)

(* ==========================================================================
   user:diffv_3/6

   %% clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4).
   %% clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4).
   %% clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p35 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p35_c0 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c1 a0 a1 a2 a3 a4 a5 ctx cc (plPushAlt (fun alt -> p35_c2 a0 a1 a2 a3 a4 a5 ctx cc alt) alt)) alt)
  | `Atom s -> (match s with "<" -> p35_c0 a0 a1 a2 a3 a4 a5 ctx cc alt | "=" -> p35_c1 a0 a1 a2 a3 a4 a5 ctx cc alt | ">" -> p35_c2 a0 a1 a2 a3 a4 a5 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  diffv_3(<,V0,V1,V2,V3,[V0|V4]):-diffv(V1,[V2|V3],V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c0 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: < *)
  match Jit.match_atomic a0 k375 with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: [V0|V4] *)
  let st, v4 = match pl_deref a5 with
    | #is_CONS as c ->
        (let h376 = head_of_CONS c and v4 = tail_of_CONS c in
        match Jit.unify_sync v0 h376 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v4))
    | `V _ as v ->
        let v4 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v0 v4), v4)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p35_c0_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  p35_c0_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c0_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k377 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 (Jit.cons v0 v4) (fun alt -> flush_wakeups (fun alt -> p35_c0_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c0_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) ((Jit.cons v2 v3)) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  diffv_3(=,V0,V1,V2,V3,V4):-diffv(V1,V3,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c1 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: = *)
  match Jit.match_atomic a0 k378 with
  | Fail -> plFail alt | Slow -> p35_c1_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p35_c1_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c1_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k379 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p35_c1_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c1_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v3) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 2:  diffv_3(>,V0,V1,V2,V3,V4):-diffv_2(V3,V0,V1,V4). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p35_c2 a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | [] ->
  (* arg 1: > *)
  match Jit.match_atomic a0 k380 with
  | Fail -> plFail alt | Slow -> p35_c2_slow a0 a1 a2 a3 a4 a5 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: V1 *)
  let v1 = a2 in
  (* arg 4: V2 *)
  let v2 = a3 in
  (* arg 5: V3 *)
  let v3 = a4 in
  (* arg 6: V4 *)
  let v4 = a5 in
  p35_c2_body v0 v1 v2 v3 v4 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p35_c2_slow a0 a1 a2 a3 a4 a5 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  Jit.unify a0 k381 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 v1 (fun alt -> Jit.unify a3 v2 (fun alt -> Jit.unify a4 v3 (fun alt -> Jit.unify a5 v4 (fun alt -> flush_wakeups (fun alt -> p35_c2_body v0 v1 v2 v3 v4 ctx cc alt) alt) alt) alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p35_c2_body v0 v1 v2 v3 v4 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p34 (v3) (v0) (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:small_subsetv/2

   %% clause 0:  small_subsetv([],V0).
   %% clause 1:  small_subsetv([V2|V1],V0):-inv(V2,V0),small_subsetv(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p11_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p11_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p11_c0 a0 a1 ctx cc alt
  | #is_CONS -> p11_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  small_subsetv([],V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p11_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  small_subsetv([V2|V1],V0):-inv(V2,V0),small_subsetv(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p11_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p11_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p11_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p11_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p11_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p11_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p11_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p33 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p11 (v1) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:make_list/2

   %% clause 0:  make_list(V0,V0):-atomic(V0).
   %% clause 1:  make_list([V2,V1|'.'],[V1|V0]):-make_list(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 ctx cc alt) alt)
  | #is_CONS -> p20_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 ctx cc alt) alt)
  | _ -> p20_c0 a0 a1 ctx cc alt

(* clause 0:  make_list(V0,V0):-atomic(V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 ctx cc alt | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then !r84 [| v0 |] { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 1:  make_list([V2,V1|'.'],[V1|V0]):-make_list(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2,V1|'.'] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v2 = head_of_CONS c and t85 = tail_of_CONS c in
        let st, v1 = match pl_deref t85 with
          | #is_CONS as c ->
              (let v1 = head_of_CONS c and t86 = tail_of_CONS c in
              match Jit.match_atomic t86 k87 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v1))
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 k88); (Ok, v1)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 (Jit.cons v1 k89)); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h90 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h90 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 ctx cc alt | Ok ->
  p20_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 (Jit.cons v1 k91)) (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:try/2

   %% clause 0:  try(V1,V0):-listify(V1,V4),curry(V4,V3),t_reduce(V3,V2),make_list(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p30 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p30_c0 a0 a1 ctx cc alt

(* clause 0:  try(V1,V0):-listify(V1,V4),curry(V4,V3),t_reduce(V3,V2),make_list(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p30_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p30_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p30_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p30_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p30_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p30_c0_body v1 v0 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v3 = plFreshVar () in let v4 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p38 (v1) (v4) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v4) (v3) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v2) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark([V3,V2],[V1,V0]):-try(V3,V1),try(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 ctx cc alt
  | #is_CONS -> p13_c0 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  benchmark([V3,V2],[V1,V0]):-try(V3,V1),try(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V3,V2] *)
  let st, v3, v2 = match pl_deref a0 with
    | #is_CONS as c ->
        (let v3 = head_of_CONS c and t44 = tail_of_CONS c in
        let st, v2 = match pl_deref t44 with
          | #is_CONS as c ->
              (let v2 = head_of_CONS c and t45 = tail_of_CONS c in
              match Jit.match_atomic t45 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 Jit.nil); (Ok, v2)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v3, v2))
    | `V _ as v ->
        let v3 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v3 (Jit.cons v2 Jit.nil)); (Ok, v3, v2)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [V1,V0] *)
  let st, v1, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let v1 = head_of_CONS c and t46 = tail_of_CONS c in
        let st, v0 = match pl_deref t46 with
          | #is_CONS as c ->
              (let v0 = head_of_CONS c and t47 = tail_of_CONS c in
              match Jit.match_atomic t47 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v0 Jit.nil); (Ok, v0)
          | `AV _ | `Mut _ -> (Slow, Jit.nil)
          | _ -> (Fail, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v1 (Jit.cons v0 Jit.nil)); (Ok, v1, v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 ctx cc alt | Ok ->
  p13_c0_body v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v3 (Jit.cons v2 Jit.nil)) (fun alt -> Jit.unify a1 (Jit.cons v1 (Jit.cons v0 Jit.nil)) (fun alt -> flush_wakeups (fun alt -> p13_c0_body v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v3 v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v3) (v1) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p30 (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:intersectv_list/2

   %% clause 0:  intersectv_list([],[]).
   %% clause 1:  intersectv_list([V2|V1],V0):-intersectv_list(V1,V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p26 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p26_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p26_c1 a0 a1 ctx cc alt) alt)
  | `Nil _ -> p26_c0 a0 a1 ctx cc alt
  | #is_CONS -> p26_c1 a0 a1 ctx cc alt
  | _ -> plFail alt

(* clause 0:  intersectv_list([],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p26_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p26_c0_slow a0 a1 ctx cc alt | Ok ->
  p26_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c0_slow a0 a1 (ctx:pl_context) cc alt =
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 Jit.nil (fun alt -> flush_wakeups (fun alt -> p26_c0_body ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c0_body (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  intersectv_list([V2|V1],V0):-intersectv_list(V1,V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p26_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p26_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: [V2|V1] *)
  let st, v2, v1 = match pl_deref a0 with
    | #is_CONS as c ->
        let v2 = head_of_CONS c and v1 = tail_of_CONS c in
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) (Jit.cons v2 v1); (Ok, v2, v1)
    | `AV _ | `Mut _ -> (Slow, Jit.nil, Jit.nil)
    | _ -> (Fail, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p26_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p26_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p26_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 (Jit.cons v2 v1) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p26_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p26_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v1) (v2) (v0) { source_module = m1; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data([fac(3),quick([3,1,2])]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p36 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p36_c0 a0 ctx cc alt
  | #is_CONS -> p36_c0 a0 ctx cc alt
  | _ -> plFail alt

(* clause 0:  data([fac(3),quick([3,1,2])]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p36_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p36_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: [fac(3),quick([3,1,2])] *)
  match Jit.match_ground a0 k382 with
  | Fail -> plFail alt | Slow -> p36_c0_slow a0 ctx cc alt | Ok ->
  p36_c0_body ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p36_c0_slow a0 (ctx:pl_context) cc alt =
  Jit.unify a0 k383 (fun alt -> flush_wakeups (fun alt -> p36_c0_body ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p36_c0_body (ctx:pl_context) cc alt =
  cc alt

let () = Jit.register "84168dc0e73c185cd617d778822dc471" (fun () ->
  let batch = "84168dc0e73c185cd617d778822dc471" in
  Jit.install batch "user" "currylist" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_list" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "notinv" 2 (fun args ctx cc alt -> p2 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "intersectv" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eval" 4 (fun args ctx cc alt -> p4 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "notinv_3" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_3" 6 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "inv_2" 3 (fun args ctx cc alt -> p7 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "subsetv" 2 (fun args ctx cc alt -> p8 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_reduce" 2 (fun args ctx cc alt -> p9 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "diffv" 3 (fun args ctx cc alt -> p10 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "small_subsetv" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "concatenate" 3 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p13 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "eval1" 3 (fun args ctx cc alt -> p14 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "listify_list" 4 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t_rule1" 8 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) ctx cc alt);
  Jit.install batch "user" "intersectv_2" 4 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t_argvars" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "curry" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "make_list" 2 (fun args ctx cc alt -> p20 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_redex" 2 (fun args ctx cc alt -> p21 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_vars" 2 (fun args ctx cc alt -> p22 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "t_trans" 4 (fun args ctx cc alt -> p23 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t_rule2" 9 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) args.(6) args.(7) args.(8) ctx cc alt);
  Jit.install batch "user" "relop" 3 (fun args ctx cc alt -> p25 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "intersectv_list" 2 (fun args ctx cc alt -> p26 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unionv_3" 6 (fun args ctx cc alt -> p27 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "t_append" 4 (fun args ctx cc alt -> p28 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "notinv_2" 2 (fun args ctx cc alt -> p29 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "try" 2 (fun args ctx cc alt -> p30 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "subsetv_2" 4 (fun args ctx cc alt -> p31 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "unionv" 3 (fun args ctx cc alt -> p32 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "inv" 2 (fun args ctx cc alt -> p33 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "diffv_2" 4 (fun args ctx cc alt -> p34 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "diffv_3" 6 (fun args ctx cc alt -> p35 args.(0) args.(1) args.(2) args.(3) args.(4) args.(5) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p36 args.(0) ctx cc alt);
  Jit.install batch "user" "t_def" 3 (fun args ctx cc alt -> p37 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "listify" 2 (fun args ctx cc alt -> p38 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "unionv_2" 4 (fun args ctx cc alt -> p39 args.(0) args.(1) args.(2) args.(3) ctx cc alt);
  Jit.install batch "user" "t" 3 (fun args ctx cc alt -> p40 args.(0) args.(1) args.(2) ctx cc alt);
  ())
