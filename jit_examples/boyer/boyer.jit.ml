[@@@warning "-a"]
open MI_Pl
open Jit.Status
(* 0 *)
let k1 : plTerm = (plIntTerm 0)
(* 0 *)
let k2 : plTerm = (plIntTerm 0)
let m3 = Jit.module_ "user"
let o5 = Jit.op2 "-"
let k6 : is_number = (Jit.num_const (plIntTerm 1))
let k7 : Z.t = (Z.of_string "1")
let s9 = Jit.find_semidet "user" "arg" 3
let k11 : Z.t = (Z.of_string "0")
(* 1 *)
let k24 : plTerm = (plIntTerm 1)
(* 1 *)
let k25 : plTerm = (plIntTerm 1)
(* 1 *)
let k26 : plTerm = (plIntTerm 1)
(* 1 *)
let k27 : plTerm = (plIntTerm 1)
(* 1 *)
let k28 : plTerm = (plIntTerm 1)
(* 1 *)
let k29 : plTerm = (plIntTerm 1)
(* 2 *)
let k101 : plTerm = (plIntTerm 2)
(* 2 *)
let k106 : plTerm = (plIntTerm 2)
(* 2 *)
let k107 : plTerm = (plIntTerm 2)
(* 2 *)
let k108 : plTerm = (plIntTerm 2)
(* 2 *)
let k109 : plTerm = (plIntTerm 2)
(* 2 *)
let k110 : plTerm = (plIntTerm 2)
(* zero *)
let k114 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k117 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k118 : plTerm = (`Atom "zero" : plTerm)
(* f *)
let k119 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k120 : plTerm = (`Atom "f" : plTerm)
(* zero *)
let k138 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k140 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k143 : plTerm = (`Atom "zero" : plTerm)
let s145 = Jit.find_semidet "user" "atomic" 1
let s148 = Jit.find_semidet "user" "functor" 3
(* 6 *)
let k157 : plTerm = (plIntTerm 6)
(* 6 *)
let k160 : plTerm = (plIntTerm 6)
(* 6 *)
let k161 : plTerm = (plIntTerm 6)
(* zero *)
let k162 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k163 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k164 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k165 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k170 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k171 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k172 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k182 : plTerm = (plIntTerm 1)
(* zero *)
let k183 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k184 : plTerm = (plIntTerm 1)
(* zero *)
let k185 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k186 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k187 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k188 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k189 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k190 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k191 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k200 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k205 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k211 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k215 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k224 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k225 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k228 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k229 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k230 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k231 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k232 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k237 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k247 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k254 : plTerm = (plIntTerm 1)
(* 1 *)
let k255 : plTerm = (plIntTerm 1)
(* 1 *)
let k256 : plTerm = (plIntTerm 1)
(* zero *)
let k260 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k261 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k262 : plTerm = (plIntTerm 1)
(* zero *)
let k263 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k264 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k265 : plTerm = (plIntTerm 1)
(* zero *)
let k266 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k267 : plTerm = (plIntTerm 1)
(* 1 *)
let k270 : plTerm = (plIntTerm 1)
(* 1 *)
let k271 : plTerm = (plIntTerm 1)
(* 1 *)
let k272 : plTerm = (plIntTerm 1)
(* 1 *)
let k273 : plTerm = (plIntTerm 1)
(* zero *)
let k281 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k282 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k286 : plTerm = (plIntTerm 1)
(* 1 *)
let k287 : plTerm = (plIntTerm 1)
(* zero *)
let k288 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k289 : plTerm = (plIntTerm 1)
(* zero *)
let k290 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k291 : plTerm = (plIntTerm 1)
(* zero *)
let k292 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k293 : plTerm = (plIntTerm 1)
(* zero *)
let k298 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k299 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k306 : plTerm = (plIntTerm 1)
(* 1 *)
let k307 : plTerm = (plIntTerm 1)
(* 1 *)
let k308 : plTerm = (plIntTerm 1)
(* zero *)
let k309 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k310 : plTerm = (plIntTerm 1)
(* zero *)
let k311 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k312 : plTerm = (plIntTerm 1)
(* 1 *)
let k313 : plTerm = (plIntTerm 1)
(* zero *)
let k318 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k319 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k320 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k326 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k327 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k328 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k340 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k341 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k346 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k347 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k348 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k349 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k350 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k351 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k352 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k353 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k354 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k355 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k356 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k357 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k358 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k359 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k360 : plTerm = (`Atom "zero" : plTerm)
(* 1 *)
let k361 : plTerm = (plIntTerm 1)
(* zero *)
let k362 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k363 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k364 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k365 : plTerm = (`Atom "zero" : plTerm)
(* t *)
let k392 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k394 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k397 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k399 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k400 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k401 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k402 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k403 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k444 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k446 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k447 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k448 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k450 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k451 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k452 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k453 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k454 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k455 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k456 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k475 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k476 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k478 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k479 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k483 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k484 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k486 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k487 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k491 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k492 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k496 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k497 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k498 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k499 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k500 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k501 : plTerm = (`Atom "f" : plTerm)
(* zero *)
let k509 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k510 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k511 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k526 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k527 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k528 : plTerm = (`Atom "zero" : plTerm)
(* t *)
let k540 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k544 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k545 : plTerm = (`Atom "t" : plTerm)
(* 1 *)
let k555 : plTerm = (plIntTerm 1)
(* 1 *)
let k556 : plTerm = (plIntTerm 1)
(* 1 *)
let k557 : plTerm = (plIntTerm 1)
(* zero *)
let k565 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k566 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k567 : plTerm = (`Atom "zero" : plTerm)
(* cons(zero,[]) *)
let k576 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* cons(zero,[]) *)
let k577 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* cons(zero,[]) *)
let k578 : plTerm = ((pl_callable "cons" [| (`Atom "zero" : plTerm); (`Nil () : plTerm) |]) :> plTerm)
(* t *)
let k615 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k617 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k618 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k619 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k621 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k622 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k623 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k624 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k625 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k626 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k627 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k651 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k653 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k654 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k655 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k656 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k657 : plTerm = (`Atom "t" : plTerm)
(* 1 *)
let k666 : plTerm = (plIntTerm 1)
(* 1 *)
let k667 : plTerm = (plIntTerm 1)
(* 1 *)
let k668 : plTerm = (plIntTerm 1)
(* 1 *)
let k672 : plTerm = (plIntTerm 1)
(* 1 *)
let k673 : plTerm = (plIntTerm 1)
(* 1 *)
let k674 : plTerm = (plIntTerm 1)
(* t *)
let k677 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k681 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k683 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k684 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k685 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k687 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k688 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k689 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k690 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k691 : plTerm = (`Atom "f" : plTerm)
(* t *)
let k692 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k693 : plTerm = (`Atom "t" : plTerm)
(* f *)
let k694 : plTerm = (`Atom "f" : plTerm)
(* f *)
let k695 : plTerm = (`Atom "f" : plTerm)
(* add1(zero) *)
let k704 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k705 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k706 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k711 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k712 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* add1(zero) *)
let k713 : plTerm = ((pl_callable "add1" [| (`Atom "zero" : plTerm) |]) :> plTerm)
(* zero *)
let k731 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k732 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k738 : plTerm = (plIntTerm 2)
(* 2 *)
let k739 : plTerm = (plIntTerm 2)
(* zero *)
let k740 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k741 : plTerm = (plIntTerm 2)
(* zero *)
let k760 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k761 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k765 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k766 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k767 : plTerm = (`Atom "zero" : plTerm)
(* zero *)
let k768 : plTerm = (`Atom "zero" : plTerm)
(* 2 *)
let k780 : plTerm = (plIntTerm 2)
(* 2 *)
let k782 : plTerm = (plIntTerm 2)
(* lessp(remainder(a,b),boyer_member(a,length(b))) *)
let k783 : plTerm = ((pl_callable "lessp" [| ((pl_callable "remainder" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_member" [| (`Atom "a" : plTerm); ((pl_callable "length" [| (`Atom "b" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* equal(plus(a,b),boyer_difference(x,y)) *)
let k784 : plTerm = ((pl_callable "equal" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "boyer_difference" [| (`Atom "x" : plTerm); (`Atom "y" : plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(reverse(append(append(a,b),[]))) *)
let k786 : plTerm = ((pl_callable "f" [| ((pl_callable "reverse" [| ((pl_callable "append" [| ((pl_callable "append" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); (`Nil () : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(times(times(a,b),plus(c,d))) *)
let k788 : plTerm = ((pl_callable "f" [| ((pl_callable "times" [| ((pl_callable "times" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "d" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* f(plus(plus(a,b),plus(c,zero))) *)
let k790 : plTerm = ((pl_callable "f" [| ((pl_callable "plus" [| ((pl_callable "plus" [| (`Atom "a" : plTerm); (`Atom "b" : plTerm) |]) :> plTerm); ((pl_callable "plus" [| (`Atom "c" : plTerm); (`Atom "zero" : plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
(* t *)
let k830 : plTerm = (`Atom "t" : plTerm)
(* t *)
let k831 : plTerm = (`Atom "t" : plTerm)



(* ==========================================================================
   user:lessp/3

   %% clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!.
   %% clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!.
   %% clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!.
   %% clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!.
   %% clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!.
   %% clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!.
   %% clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p1 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("length", 1) -> p1_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c6 a0 a1 a2 ctx cc alt) alt) | ("plus", 2) -> p1_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("quotient", 2) -> p1_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p1_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt)) alt) | ("times", 2) -> p1_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p1_c5 a0 a1 a2 ctx cc alt) alt) | _ -> p1_c5 a0 a1 a2 ctx cc alt)
  | _ -> p1_c5 a0 a1 a2 ctx cc alt

(* clause 0:  lessp(remainder(V1,V0),V0,not(zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x12) ->
        (let st = match pl_deref x12 with
          | `Compound1 ("zerop", x13) ->
              (match Jit.unify_sync v0 x13 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  lessp(quotient(V1,V0),V1,and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: quotient(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("quotient", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V1)),or(zerop(V0),not(equal(V0,1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x14, x17) ->
        (let st = match pl_deref x14 with
          | `Compound1 ("not", x15) ->
              (let st = match pl_deref x15 with
                | `Compound1 ("zerop", x16) ->
                    (match Jit.unify_sync v1 x16 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x17 with
          | `Compound2 ("or", x18, x20) ->
              (let st = match pl_deref x18 with
                | `Compound1 ("zerop", x19) ->
                    (match Jit.unify_sync v0 x19 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x20 with
                | `Compound1 ("not", x21) ->
                    (let st = match pl_deref x21 with
                      | `Compound2 ("equal", x22, x23) ->
                          (match Jit.unify_sync v0 x22 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x23 k24 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k25 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k26 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k27 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k28 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "equal" [| v0; k29 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  lessp(remainder(V1,V0),V1,and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V0)),and(not(zerop(V1)),not(lessp(V1,V0)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x30, x33) ->
        (let st = match pl_deref x30 with
          | `Compound1 ("not", x31) ->
              (let st = match pl_deref x31 with
                | `Compound1 ("zerop", x32) ->
                    (match Jit.unify_sync v0 x32 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x33 with
          | `Compound2 ("and", x34, x37) ->
              (let st = match pl_deref x34 with
                | `Compound1 ("not", x35) ->
                    (let st = match pl_deref x35 with
                      | `Compound1 ("zerop", x36) ->
                          (match Jit.unify_sync v1 x36 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x37 with
                | `Compound1 ("not", x38) ->
                    (let st = match pl_deref x38 with
                      | `Compound2 ("lessp", x39, x40) ->
                          (match Jit.unify_sync v1 x39 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v0 x40 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  lessp(plus(V1,V0),plus(V1,V2),lessp(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x41, v2) ->
        (match Jit.unify_sync v1 x41 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: lessp(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("lessp", x42, x43) ->
        (match Jit.unify_sync v0 x42 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x43 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  lessp(times(V1,V0),times(V2,V0),and(not(zerop(V0)),lessp(V1,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x44) ->
        (match Jit.unify_sync v0 x44 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(zerop(V0)),lessp(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x45, x48) ->
        (let st = match pl_deref x45 with
          | `Compound1 ("not", x46) ->
              (let st = match pl_deref x46 with
                | `Compound1 ("zerop", x47) ->
                    (match Jit.unify_sync v0 x47 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x48 with
          | `Compound2 ("lessp", x49, x50) ->
              (match Jit.unify_sync v1 x49 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x50 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c4_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "lessp" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c4_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c4_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  lessp(V0,plus(V1,V0),not(zerop(V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v1, x51) ->
        (match Jit.unify_sync v0 x51 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(zerop(V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x52) ->
        (let st = match pl_deref x52 with
          | `Compound1 ("zerop", x53) ->
              (match Jit.unify_sync v1 x53 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c5_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c5_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c5_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  lessp(length(delete(V1,V0)),length(V0),boyer_member(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p1_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p1_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: length(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("length", x54) ->
        (let st, v1, v0 = match pl_deref x54 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x55) ->
        (match Jit.unify_sync v0 x55 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_member(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x56, x57) ->
        (match Jit.unify_sync v1 x56 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x57 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p1_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p1_c6_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p1_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p1_c6_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p1_c6_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:mylength/2

   %% clause 0:  mylength(reverse(V0),length(V0)).
   %% clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p10 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p10_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p10_c1 a0 a1 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("cons", 2) -> p10_c1 a0 a1 ctx cc alt | ("reverse", 1) -> p10_c0 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  mylength(reverse(V0),length(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: length(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("length", x150) ->
        (match Jit.unify_sync v0 x150 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "length" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p10_c0_slow a0 a1 ctx cc alt | Ok ->
  p10_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "length" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  mylength(cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))),plus(6,length(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p10_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p10_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: cons(V6,cons(V5,cons(V4,cons(V3,cons(V2,cons(V1,V0)))))) *)
  let st, v6, v5, v4, v3, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("cons", v6, x151) ->
        (let st, v5, v4, v3, v2, v1, v0 = match pl_deref x151 with
          | `Compound2 ("cons", v5, x152) ->
              (let st, v4, v3, v2, v1, v0 = match pl_deref x152 with
                | `Compound2 ("cons", v4, x153) ->
                    (let st, v3, v2, v1, v0 = match pl_deref x153 with
                      | `Compound2 ("cons", v3, x154) ->
                          (let st, v2, v1, v0 = match pl_deref x154 with
                            | `Compound2 ("cons", v2, x155) ->
                                (let st, v1, v0 = match pl_deref x155 with
                                  | `Compound2 ("cons", v1, v0) ->
                                      (Ok, v1, v0)
                                  | `V _ as v ->
                                      let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
                                  | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil) in
                                match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                                (Ok, v2, v1, v0))
                            | `V _ as v ->
                                let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
                            | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v3, v2, v1, v0))
                      | `V _ as v ->
                          let v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v3, v2, v1, v0)
                      | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v4, v3, v2, v1, v0))
                | `V _ as v ->
                    let v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v4, v3, v2, v1, v0)
                | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v5, v4, v3, v2, v1, v0))
          | `V _ as v ->
              let v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v5, v4, v3, v2, v1, v0)
          | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v6, v5, v4, v3, v2, v1, v0))
    | `V _ as v ->
        let v6 = plFreshVar () and v5 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v6, v5, v4, v3, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: plus(6,length(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x156, x158) ->
        (match Jit.match_atomic x156 k157 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x158 with
          | `Compound1 ("length", x159) ->
              (match Jit.unify_sync v0 x159 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "length" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| k160; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p10_c1_slow a0 a1 ctx cc alt | Ok ->
  p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p10_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v6 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "cons" [| v6; ((pl_callable "cons" [| v5; ((pl_callable "cons" [| v4; ((pl_callable "cons" [| v3; ((pl_callable "cons" [| v2; ((pl_callable "cons" [| v1; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| k161; ((pl_callable "length" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p10_c1_body v6 v5 v4 v3 v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p10_c1_body v6 v5 v4 v3 v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:nth/3

   %% clause 0:  nth(zero,V0,zero).
   %% clause 1:  nth([],V0,if(zerop(V0),[],zero)).
   %% clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p12 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p12_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p12_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | `Nil _ -> p12_c1 a0 a1 a2 ctx cc alt
  | `Atom s -> (match s with "zero" -> p12_c0 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p12_c2 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  nth(zero,V0,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: zero *)
  match Jit.match_atomic a0 k162 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: zero *)
  match Jit.match_atomic a2 k163 with
  | Fail -> plFail alt | Slow -> p12_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k164 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k165 (fun alt -> flush_wakeups (fun alt -> p12_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c0_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  nth([],V0,if(zerop(V0),[],zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: [] *)
  match Jit.match_atomic a0 Jit.nil with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  (* arg 3: if(zerop(V0),[],zero) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x166 = xs.(0) in let x168 = xs.(1) in let x169 = xs.(2) in
        let st = match pl_deref x166 with
          | `Compound1 ("zerop", x167) ->
              (match Jit.unify_sync v0 x167 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x168 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x169 k170 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; k171 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p12_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 Jit.nil (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); Jit.nil; k172 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c1_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  nth(append(V1,V0),V2,append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p12_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p12_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: append(nth(V1,V2),nth(V0,boyer_difference(V2,length(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x173, x176) ->
        (let st = match pl_deref x173 with
          | `Compound2 ("nth", x174, x175) ->
              (match Jit.unify_sync v1 x174 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x175 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x176 with
          | `Compound2 ("nth", x177, x178) ->
              (match Jit.unify_sync v0 x177 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x178 with
                | `Compound2 ("boyer_difference", x179, x180) ->
                    (match Jit.unify_sync v2 x179 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x180 with
                      | `Compound1 ("length", x181) ->
                          (match Jit.unify_sync v1 x181 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "length" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "boyer_difference" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nth" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p12_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p12_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p12_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "nth" [| v1; v2 |]) :> plTerm); ((pl_callable "nth" [| v0; ((pl_callable "boyer_difference" [| v2; ((pl_callable "length" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p12_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p12_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:remainder/3

   %% clause 0:  remainder(V0,1,zero):-!.
   %% clause 1:  remainder(V0,V0,zero):-!.
   %% clause 2:  remainder(times(V1,V0),V0,zero):-!.
   %% clause 3:  remainder(times(V1,V0),V1,zero).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p13 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt))
  | _ -> p13_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p13_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  remainder(V0,1,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k182 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k183 with
  | Fail -> plFail alt | Slow -> p13_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 k184 (fun alt -> Jit.unify a2 k185 (fun alt -> flush_wakeups (fun alt -> p13_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  remainder(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k186 with
  | Fail -> plFail alt | Slow -> p13_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k187 (fun alt -> flush_wakeups (fun alt -> p13_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c1_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  remainder(times(V1,V0),V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k188 with
  | Fail -> plFail alt | Slow -> p13_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k189 (fun alt -> flush_wakeups (fun alt -> p13_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  remainder(times(V1,V0),V1,zero). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p13_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p13_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k190 with
  | Fail -> plFail alt | Slow -> p13_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p13_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p13_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 k191 (fun alt -> flush_wakeups (fun alt -> p13_c3_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p13_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:eq/3

   %% clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!.
   %% clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!.
   %% clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!.
   %% clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!.
   %% clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!.
   %% clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!.
   %% clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!.
   %% clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!.
   %% clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!.
   %% clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!.
   %% clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!.
   %% clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!.
   %% clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!.
   %% clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p16 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | `Atom s -> (match s with "zero" -> p16_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("append", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("boyer_difference", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c12 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("flatten", 1) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c6 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("greatest_factor", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c7 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c8 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("lessp", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c13 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | ("plus", 2) -> p16_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | ("times", 2) -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c11 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p16_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c9 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p16_c10 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  eq(plus(V1,V0),zero,and(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k200 with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x201, x203) ->
        (let st = match pl_deref x201 with
          | `Compound1 ("zerop", x202) ->
              (match Jit.unify_sync v1 x202 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x203 with
          | `Compound1 ("zerop", x204) ->
              (match Jit.unify_sync v0 x204 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k205 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  eq(plus(V1,V0),plus(V1,V2),equal(fix(V0),fix(V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x206, v2) ->
        (match Jit.unify_sync v1 x206 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(fix(V0),fix(V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x207, x209) ->
        (let st = match pl_deref x207 with
          | `Compound1 ("fix", x208) ->
              (match Jit.unify_sync v0 x208 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x209 with
          | `Compound1 ("fix", x210) ->
              (match Jit.unify_sync v2 x210 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| ((pl_callable "fix" [| v0 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  eq(zero,boyer_difference(V1,V0),not(lessp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: zero *)
  match Jit.match_atomic a0 k211 with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: not(lessp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("not", x212) ->
        (let st = match pl_deref x212 with
          | `Compound2 ("lessp", x213, x214) ->
              (match Jit.unify_sync v0 x213 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x214 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 k215 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  eq(V0,boyer_difference(V0,V1),and(numberp(V0),and(or(equal(V0,zero),zerop(V1))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", x216, v1) ->
        (match Jit.unify_sync v0 x216 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(numberp(V0),and(or(equal(V0,zero),zerop(V1)))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x217, x219) ->
        (let st = match pl_deref x217 with
          | `Compound1 ("numberp", x218) ->
              (match Jit.unify_sync v0 x218 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x219 with
          | `Compound1 ("and", x220) ->
              (let st = match pl_deref x220 with
                | `Compound2 ("or", x221, x226) ->
                    (let st = match pl_deref x221 with
                      | `Compound2 ("equal", x222, x223) ->
                          (match Jit.unify_sync v0 x222 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x223 k224 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k225 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x226 with
                      | `Compound1 ("zerop", x227) ->
                          (match Jit.unify_sync v1 x227 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k228 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k229 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k230 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "equal" [| v0; k231 |]) :> plTerm); ((pl_callable "zerop" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c3_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  eq(times(V1,V0),zero,or(zerop(V1),zerop(V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k232 with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(zerop(V1),zerop(V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x233, x235) ->
        (let st = match pl_deref x233 with
          | `Compound1 ("zerop", x234) ->
              (match Jit.unify_sync v1 x234 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x235 with
          | `Compound1 ("zerop", x236) ->
              (match Jit.unify_sync v0 x236 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k237 (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c4_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c4_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  eq(append(V1,V0),append(V1,V2),equal(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: append(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: append(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("append", x238, v2) ->
        (match Jit.unify_sync v1 x238 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x239, x240) ->
        (match Jit.unify_sync v0 x239 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x240 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c5_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c5_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c5_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  eq(flatten(V0),cons(V1,[]),and(nlistp(V0),equal(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: flatten(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: cons(V1,[]) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("cons", v1, x241) ->
        (match Jit.match_atomic x241 Jit.nil with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "cons" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(nlistp(V0),equal(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x242, x244) ->
        (let st = match pl_deref x242 with
          | `Compound1 ("nlistp", x243) ->
              (match Jit.unify_sync v0 x243 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "nlistp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "nlistp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x244 with
          | `Compound2 ("equal", x245, x246) ->
              (match Jit.unify_sync v0 x245 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x246 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c6_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| v1; Jit.nil |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "nlistp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c6_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c6_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 7:  eq(greatest_factor(V1,V0),zero,and(or(zerop(V0),equal(V0,1)),equal(V1,zero))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c7 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c7_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: zero *)
  match Jit.match_atomic a1 k247 with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(or(zerop(V0),equal(V0,1)),equal(V1,zero)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x248, x257) ->
        (let st = match pl_deref x248 with
          | `Compound2 ("or", x249, x251) ->
              (let st = match pl_deref x249 with
                | `Compound1 ("zerop", x250) ->
                    (match Jit.unify_sync v0 x250 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x251 with
                | `Compound2 ("equal", x252, x253) ->
                    (match Jit.unify_sync v0 x252 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x253 k254 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k255 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k256 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x257 with
          | `Compound2 ("equal", x258, x259) ->
              (match Jit.unify_sync v1 x258 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x259 k260 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k261 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k262 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k263 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c7_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c7_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c7_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k264 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v0; k265 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| v1; k266 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c7_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c7_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 8:  eq(greatest_factor(V1,V0),1,equal(V1,1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c8 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c8_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: greatest_factor(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatest_factor", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k267 with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: equal(V1,1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("equal", x268, x269) ->
        (match Jit.unify_sync v1 x268 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x269 k270 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k271 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c8_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c8_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c8_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatest_factor" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k272 (fun alt -> Jit.unify a2 ((pl_callable "equal" [| v1; k273 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c8_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c8_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 9:  eq(V0,times(V1,V0),and(numberp(V0),or(equal(V0,zero),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c9 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c9_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V1,V0) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", v1, x274) ->
        (match Jit.unify_sync v0 x274 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(numberp(V0),or(equal(V0,zero),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x275, x277) ->
        (let st = match pl_deref x275 with
          | `Compound1 ("numberp", x276) ->
              (match Jit.unify_sync v0 x276 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x277 with
          | `Compound2 ("or", x278, x283) ->
              (let st = match pl_deref x278 with
                | `Compound2 ("equal", x279, x280) ->
                    (match Jit.unify_sync v0 x279 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x280 k281 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k282 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x283 with
                | `Compound2 ("equal", x284, x285) ->
                    (match Jit.unify_sync v1 x284 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x285 k286 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k287 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k288 |]) :> plTerm); ((pl_callable "equal" [| v1; k289 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "or" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k290 |]) :> plTerm); ((pl_callable "equal" [| v1; k291 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c9_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c9_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "or" [| ((pl_callable "equal" [| v0; k292 |]) :> plTerm); ((pl_callable "equal" [| v1; k293 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c9_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c9_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 10:  eq(V0,times(V0,V1),or(equal(V0,zero),and(numberp(V0),equal(V1,1)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c10 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c10_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V0,V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound2 ("times", x294, v1) ->
        (match Jit.unify_sync v0 x294 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v1))
    | `V _ as v ->
        let v1 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm), v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(equal(V0,zero),and(numberp(V0),equal(V1,1))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x295, x300) ->
        (let st = match pl_deref x295 with
          | `Compound2 ("equal", x296, x297) ->
              (match Jit.unify_sync v0 x296 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x297 k298 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k299 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x300 with
          | `Compound2 ("and", x301, x303) ->
              (let st = match pl_deref x301 with
                | `Compound1 ("numberp", x302) ->
                    (match Jit.unify_sync v0 x302 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x303 with
                | `Compound2 ("equal", x304, x305) ->
                    (match Jit.unify_sync v1 x304 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x305 k306 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k307 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k308 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k309 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k310 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c10_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c10_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c10_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k311 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "equal" [| v1; k312 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c10_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c10_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 11:  eq(times(V1,V0),1,and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero))))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c11 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c11_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 1 *)
  match Jit.match_atomic a1 k313 with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(not(equal(V1,zero)),and(not(equal(V0,zero)),and(numberp(V1),and(numberp(V0),and(equal(decr(V1),zero),equal(decr(V0),zero)))))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x314, x321) ->
        (let st = match pl_deref x314 with
          | `Compound1 ("not", x315) ->
              (let st = match pl_deref x315 with
                | `Compound2 ("equal", x316, x317) ->
                    (match Jit.unify_sync v1 x316 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.match_atomic x317 k318 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k319 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v1; k320 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x321 with
          | `Compound2 ("and", x322, x329) ->
              (let st = match pl_deref x322 with
                | `Compound1 ("not", x323) ->
                    (let st = match pl_deref x323 with
                      | `Compound2 ("equal", x324, x325) ->
                          (match Jit.unify_sync v0 x324 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x325 k326 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k327 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k328 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x329 with
                | `Compound2 ("and", x330, x332) ->
                    (let st = match pl_deref x330 with
                      | `Compound1 ("numberp", x331) ->
                          (match Jit.unify_sync v1 x331 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x332 with
                      | `Compound2 ("and", x333, x335) ->
                          (let st = match pl_deref x333 with
                            | `Compound1 ("numberp", x334) ->
                                (match Jit.unify_sync v0 x334 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "numberp" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          let st = match pl_deref x335 with
                            | `Compound2 ("and", x336, x342) ->
                                (let st = match pl_deref x336 with
                                  | `Compound2 ("equal", x337, x339) ->
                                      (let st = match pl_deref x337 with
                                        | `Compound1 ("decr", x338) ->
                                            (match Jit.unify_sync v1 x338 with (Fail | Slow) as st -> st | Ok ->
                                            Ok)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v1 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      match Jit.match_atomic x339 k340 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k341 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                let st = match pl_deref x342 with
                                  | `Compound2 ("equal", x343, x345) ->
                                      (let st = match pl_deref x343 with
                                        | `Compound1 ("decr", x344) ->
                                            (match Jit.unify_sync v0 x344 with (Fail | Slow) as st -> st | Ok ->
                                            Ok)
                                        | `V _ as v ->
                                            Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                                        | t -> Jit.compound_mismatch t "decr" 1 in
                                      match st with (Fail | Slow) as st -> st | Ok ->
                                      match Jit.match_atomic x345 k346 with (Fail | Slow) as st -> st | Ok ->
                                      Ok)
                                  | `V _ as v ->
                                      Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k347 |]) :> plTerm)
                                  | t -> Jit.compound_mismatch t "equal" 2 in
                                match st with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k348 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k349 |]) :> plTerm) |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "and" 2 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k350 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k351 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "and" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k352 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k353 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "and" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k354 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k355 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k356 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k357 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k358 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k359 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k360 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c11_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c11_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c11_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 k361 (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v1; k362 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k363 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "equal" [| ((pl_callable "decr" [| v1 |]) :> plTerm); k364 |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "decr" [| v0 |]) :> plTerm); k365 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c11_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c11_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 12:  eq(boyer_difference(V1,V0),boyer_difference(V2,V0),if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2))))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c12 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c12_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: boyer_difference(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: boyer_difference(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, x366) ->
        (match Jit.unify_sync v0 x366 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(lessp(V1,V0),not(lessp(V0,V2)),if(lessp(V2,V0),not(lessp(V0,V1)),equal(fix(V1),fix(V2)))) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x367 = xs.(0) in let x370 = xs.(1) in let x374 = xs.(2) in
        let st = match pl_deref x367 with
          | `Compound2 ("lessp", x368, x369) ->
              (match Jit.unify_sync v1 x368 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x369 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x370 with
          | `Compound1 ("not", x371) ->
              (let st = match pl_deref x371 with
                | `Compound2 ("lessp", x372, x373) ->
                    (match Jit.unify_sync v0 x372 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x373 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x374 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x375 = xs.(0) in let x378 = xs.(1) in let x382 = xs.(2) in
              let st = match pl_deref x375 with
                | `Compound2 ("lessp", x376, x377) ->
                    (match Jit.unify_sync v2 x376 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v0 x377 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v2; v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "lessp" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x378 with
                | `Compound1 ("not", x379) ->
                    (let st = match pl_deref x379 with
                      | `Compound2 ("lessp", x380, x381) ->
                          (match Jit.unify_sync v0 x380 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.unify_sync v1 x381 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v0; v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "lessp" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x382 with
                | `Compound2 ("equal", x383, x385) ->
                    (let st = match pl_deref x383 with
                      | `Compound1 ("fix", x384) ->
                          (match Jit.unify_sync v1 x384 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x385 with
                      | `Compound1 ("fix", x386) ->
                          (match Jit.unify_sync v2 x386 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v2 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "fix" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "equal" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c12_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c12_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c12_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "lessp" [| v2; v0 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "lessp" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v2 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c12_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c12_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 13:  eq(lessp(V1,V0),V2,if(lessp(V1,V0),equal(t,V2),equal(f,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p16_c13 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p16_c13_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: lessp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("lessp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p16_c13_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(lessp(V1,V0),equal(t,V2),equal(f,V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x387 = xs.(0) in let x390 = xs.(1) in let x395 = xs.(2) in
        let st = match pl_deref x387 with
          | `Compound2 ("lessp", x388, x389) ->
              (match Jit.unify_sync v1 x388 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x389 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x390 with
          | `Compound2 ("equal", x391, x393) ->
              (match Jit.match_atomic x391 k392 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x393 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k394; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x395 with
          | `Compound2 ("equal", x396, x398) ->
              (match Jit.match_atomic x396 k397 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x398 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| k399; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k400; v2 |]) :> plTerm); ((pl_callable "equal" [| k401; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p16_c13_slow a0 a1 a2 ctx cc alt | Ok ->
  p16_c13_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p16_c13_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm); ((pl_callable "equal" [| k402; v2 |]) :> plTerm); ((pl_callable "equal" [| k403; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p16_c13_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p16_c13_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:gcd/3

   %% clause 0:  gcd(V0,V1,gcd(V1,V0)):-!.
   %% clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p17 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p17_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p17_c1 a0 a1 a2 ctx cc alt) alt) | _ -> p17_c0 a0 a1 a2 ctx cc alt)
  | _ -> p17_c0 a0 a1 a2 ctx cc alt

(* clause 0:  gcd(V0,V1,gcd(V1,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: gcd(V1,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("gcd", x404, x405) ->
        (match Jit.unify_sync v1 x404 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x405 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "gcd" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p17_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "gcd" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  gcd(times(V1,V0),times(V2,V0),times(V0,gcd(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p17_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p17_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V2,V0) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("times", v2, x406) ->
        (match Jit.unify_sync v0 x406 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: times(V0,gcd(V1,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x407, x408) ->
        (match Jit.unify_sync v0 x407 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x408 with
          | `Compound2 ("gcd", x409, x410) ->
              (match Jit.unify_sync v1 x409 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x410 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "gcd" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "gcd" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p17_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p17_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p17_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v0 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| v0; ((pl_callable "gcd" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p17_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p17_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:meaning/3

   %% clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!.
   %% clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!.
   %% clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p18 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus_tree", 1) -> p18_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p18_c2 a0 a1 a2 ctx cc alt) alt)) alt) | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  meaning(plus_tree(append(V1,V0)),V2,plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x411) ->
        (let st, v1, v0 = match pl_deref x411 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(meaning(plus_tree(V1),V2),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x412, x416) ->
        (let st = match pl_deref x412 with
          | `Compound2 ("meaning", x413, x415) ->
              (let st = match pl_deref x413 with
                | `Compound1 ("plus_tree", x414) ->
                    (match Jit.unify_sync v1 x414 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x415 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x416 with
          | `Compound2 ("meaning", x417, x419) ->
              (let st = match pl_deref x417 with
                | `Compound1 ("plus_tree", x418) ->
                    (match Jit.unify_sync v0 x418 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x419 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v1 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  meaning(plus_tree(plus_fringe(V0)),V1,fix(meaning(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(plus_fringe(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x420) ->
        (let st, v0 = match pl_deref x420 with
          | `Compound1 ("plus_fringe", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_fringe" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "plus_fringe" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: fix(meaning(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x421) ->
        (let st = match pl_deref x421 with
          | `Compound2 ("meaning", x422, x423) ->
              (match Jit.unify_sync v0 x422 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x423 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "plus_fringe" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| ((pl_callable "meaning" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  meaning(plus_tree(delete(V1,V0)),V2,if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p18_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p18_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus_tree(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("plus_tree", x424) ->
        (let st, v1, v0 = match pl_deref x424 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus_tree" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p18_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: if(boyer_member(V1,V0),boyer_difference(meaning(plus_tree(V0),V2),meaning(V1,V2)),meaning(plus_tree(V0),V2)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x425 = xs.(0) in let x428 = xs.(1) in let x436 = xs.(2) in
        let st = match pl_deref x425 with
          | `Compound2 ("boyer_member", x426, x427) ->
              (match Jit.unify_sync v1 x426 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x427 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x428 with
          | `Compound2 ("boyer_difference", x429, x433) ->
              (let st = match pl_deref x429 with
                | `Compound2 ("meaning", x430, x432) ->
                    (let st = match pl_deref x430 with
                      | `Compound1 ("plus_tree", x431) ->
                          (match Jit.unify_sync v0 x431 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "plus_tree" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x432 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x433 with
                | `Compound2 ("meaning", x434, x435) ->
                    (match Jit.unify_sync v1 x434 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v2 x435 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| v1; v2 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "meaning" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_difference" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x436 with
          | `Compound2 ("meaning", x437, x439) ->
              (let st = match pl_deref x437 with
                | `Compound1 ("plus_tree", x438) ->
                    (match Jit.unify_sync v0 x438 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus_tree" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus_tree" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x439 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "meaning" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p18_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p18_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p18_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus_tree" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "boyer_member" [| v1; v0 |]) :> plTerm); ((pl_callable "boyer_difference" [| ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm); ((pl_callable "meaning" [| v1; v2 |]) :> plTerm) |]) :> plTerm); ((pl_callable "meaning" [| ((pl_callable "plus_tree" [| v0 |]) :> plTerm); v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p18_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p18_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:exp/3

   %% clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!.
   %% clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p2 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p2_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p2_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  exp(V0,plus(V2,V1),times(exp(V0,V2),exp(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: times(exp(V0,V2),exp(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x58, x61) ->
        (let st = match pl_deref x58 with
          | `Compound2 ("exp", x59, x60) ->
              (match Jit.unify_sync v0 x59 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x60 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x61 with
          | `Compound2 ("exp", x62, x63) ->
              (match Jit.unify_sync v0 x62 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x63 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "times" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); ((pl_callable "exp" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  exp(V0,times(V2,V1),exp(exp(V0,V2),V1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p2_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p2_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: exp(exp(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("exp", x64, x67) ->
        (let st = match pl_deref x64 with
          | `Compound2 ("exp", x65, x66) ->
              (match Jit.unify_sync v0 x65 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x66 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x67 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p2_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p2_c1_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p2_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "exp" [| ((pl_callable "exp" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p2_c1_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p2_c1_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:boyer_difference/3

   %% clause 0:  boyer_difference(V0,V0,zero):-!.
   %% clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!.
   %% clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!.
   %% clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!.
   %% clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!.
   %% clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!.
   %% clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p20 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("add1", 1) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c5 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c6 a0 a1 a2 ctx cc alt) alt)) alt) | ("plus", 2) -> p20_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c3 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p20_c4 a0 a1 a2 ctx cc alt) alt)) alt)) alt)) alt) | _ -> p20_c0 a0 a1 a2 ctx cc alt)
  | _ -> p20_c0 a0 a1 a2 ctx cc alt

(* clause 0:  boyer_difference(V0,V0,zero):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: zero *)
  match Jit.match_atomic a2 k767 with
  | Fail -> plFail alt | Slow -> p20_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 k768 (fun alt -> flush_wakeups (fun alt -> p20_c0_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_difference(plus(V1,V0),V1,fix(V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x769) ->
        (match Jit.unify_sync v0 x769 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  boyer_difference(plus(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x770) ->
        (match Jit.unify_sync v1 x770 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c2_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c2_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c2_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  boyer_difference(plus(V1,V0),plus(V1,V2),boyer_difference(V0,V2)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: plus(V1,V2) *)
  let st, v2 = match pl_deref a1 with
    | `Compound2 ("plus", x771, v2) ->
        (match Jit.unify_sync v1 x771 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v2))
    | `V _ as v ->
        let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm), v2)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_difference(V0,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x772, x773) ->
        (match Jit.unify_sync v0 x772 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x773 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| v0; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 4:  boyer_difference(plus(V2,plus(V1,V0)),V1,plus(V2,V0)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c4 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c4_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V2,plus(V1,V0)) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v2, x774) ->
        (let st, v1, v0 = match pl_deref x774 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V2,V0) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x775, x776) ->
        (match Jit.unify_sync v2 x775 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x776 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c4_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c4_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c4_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c4_body v2 v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c4_body v2 v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 5:  boyer_difference(add1(plus(V1,V0)),V0,add1(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c5 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c5_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add1(plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x777) ->
        (let st, v1, v0 = match pl_deref x777 with
          | `Compound2 ("plus", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: add1(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("add1", x778) ->
        (match Jit.unify_sync v1 x778 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "add1" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c5_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c5_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c5_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c5_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c5_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 6:  boyer_difference(add1(add1(V0)),2,fix(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p20_c6 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p20_c6_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: add1(add1(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("add1", x779) ->
        (let st, v0 = match pl_deref x779 with
          | `Compound1 ("add1", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 k780 with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x781) ->
        (match Jit.unify_sync v0 x781 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p20_c6_slow a0 a1 a2 ctx cc alt | Ok ->
  p20_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p20_c6_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "add1" [| ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k782 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p20_c6_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p20_c6_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:times/3

   %% clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!.
   %% clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!.
   %% clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!.
   %% clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p22 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("times", 2) -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt) | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt))
  | _ -> p22_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p22_c3 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  times(V0,plus(V2,V1),plus(times(V0,V2),times(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(times(V0,V2),times(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x805, x808) ->
        (let st = match pl_deref x805 with
          | `Compound2 ("times", x806, x807) ->
              (match Jit.unify_sync v0 x806 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x807 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x808 with
          | `Compound2 ("times", x809, x810) ->
              (match Jit.unify_sync v0 x809 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x810 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "times" [| v0; v2 |]) :> plTerm); ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  times(times(V1,V0),V2,times(V1,times(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: times(V1,times(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("times", x811, x812) ->
        (match Jit.unify_sync v1 x811 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x812 with
          | `Compound2 ("times", x813, x814) ->
              (match Jit.unify_sync v0 x813 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x814 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c1_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "times" [| v1; ((pl_callable "times" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c1_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c1_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  times(V0,boyer_difference(V2,V1),boyer_difference(times(V2,V0),times(V1,V0))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_difference(times(V2,V0),times(V1,V0)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_difference", x815, x818) ->
        (let st = match pl_deref x815 with
          | `Compound2 ("times", x816, x817) ->
              (match Jit.unify_sync v2 x816 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x817 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v2; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x818 with
          | `Compound2 ("times", x819, x820) ->
              (match Jit.unify_sync v1 x819 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x820 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_difference" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_difference" [| ((pl_callable "times" [| v2; v0 |]) :> plTerm); ((pl_callable "times" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  times(V0,add1(V1),if(numberp(V1),plus(V0,times(V0,V1)),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p22_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p22_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: add1(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("add1", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(numberp(V1),plus(V0,times(V0,V1)),fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x821 = xs.(0) in let x823 = xs.(1) in let x828 = xs.(2) in
        let st = match pl_deref x821 with
          | `Compound1 ("numberp", x822) ->
              (match Jit.unify_sync v1 x822 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x823 with
          | `Compound2 ("plus", x824, x825) ->
              (match Jit.unify_sync v0 x824 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x825 with
                | `Compound2 ("times", x826, x827) ->
                    (match Jit.unify_sync v0 x826 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x827 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "times" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x828 with
          | `Compound1 ("fix", x829) ->
              (match Jit.unify_sync v0 x829 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p22_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p22_c3_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p22_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "plus" [| v0; ((pl_callable "times" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p22_c3_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p22_c3_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:reverse_loop/3

   %% clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!.
   %% clause 1:  reverse_loop(V0,[],reverse(V0)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p24 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p24_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p24_c1 a0 a1 a2 ctx cc alt) alt)

(* clause 0:  reverse_loop(V0,V1,append(reverse(V0),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: append(reverse(V0),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("append", x832, x834) ->
        (let st = match pl_deref x832 with
          | `Compound1 ("reverse", x833) ->
              (match Jit.unify_sync v0 x833 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x834 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p24_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p24_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "append" [| ((pl_callable "reverse" [| v0 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c0_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c0_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  reverse_loop(V0,[],reverse(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p24_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p24_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: [] *)
  match Jit.match_atomic a1 Jit.nil with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: reverse(V0) *)
  let st = match pl_deref a2 with
    | `Compound1 ("reverse", x835) ->
        (match Jit.unify_sync v0 x835 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p24_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p24_c1_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p24_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 Jit.nil (fun alt -> Jit.unify a2 ((pl_callable "reverse" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p24_c1_body v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p24_c1_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:plus/3

   %% clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!.
   %% clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!.
   %% clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p3 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p3_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | ("remainder", 2) -> p3_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p3_c2 a0 a1 a2 ctx cc alt) alt) | _ -> p3_c2 a0 a1 a2 ctx cc alt)
  | _ -> p3_c2 a0 a1 a2 ctx cc alt

(* clause 0:  plus(plus(V1,V0),V2,plus(V1,plus(V0,V2))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  let v2 = a1 in
  (* arg 3: plus(V1,plus(V0,V2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x68, x69) ->
        (match Jit.unify_sync v1 x68 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x69 with
          | `Compound2 ("plus", x70, x71) ->
              (match Jit.unify_sync v0 x70 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x71 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c0_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c0_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c0_body v1 v0 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  plus(remainder(V1,V0),times(V0,quotient(V1,V0)),fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: remainder(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("remainder", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: times(V0,quotient(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x72, x73) ->
        (match Jit.unify_sync v0 x72 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x73 with
          | `Compound2 ("quotient", x74, x75) ->
              (match Jit.unify_sync v1 x74 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x75 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x76) ->
        (match Jit.unify_sync v1 x76 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| v0; ((pl_callable "quotient" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  plus(V0,add1(V1),if(numberp(V1),add1(plus(V0,V1)),add1(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p3_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p3_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: add1(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("add1", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "add1" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "add1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(numberp(V1),add1(plus(V0,V1)),add1(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x77 = xs.(0) in let x79 = xs.(1) in let x83 = xs.(2) in
        let st = match pl_deref x77 with
          | `Compound1 ("numberp", x78) ->
              (match Jit.unify_sync v1 x78 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x79 with
          | `Compound1 ("add1", x80) ->
              (let st = match pl_deref x80 with
                | `Compound2 ("plus", x81, x82) ->
                    (match Jit.unify_sync v0 x81 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v1 x82 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v0; v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "plus" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x83 with
          | `Compound1 ("add1", x84) ->
              (match Jit.unify_sync v0 x84 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "add1" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p3_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p3_c2_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p3_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "add1" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "numberp" [| v1 |]) :> plTerm); ((pl_callable "add1" [| ((pl_callable "plus" [| v0; v1 |]) :> plTerm) |]) :> plTerm); ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p3_c2_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p3_c2_body v0 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:myboyer_member/3

   %% clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!.
   %% clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!.
   %% clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p5 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p5_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p5_c2 a0 a1 a2 ctx cc alt) alt)) alt)

(* clause 0:  myboyer_member(V0,append(V2,V1),or(boyer_member(V0,V2),boyer_member(V0,V1))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: append(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("append", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: or(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("or", x85, x88) ->
        (let st = match pl_deref x85 with
          | `Compound2 ("boyer_member", x86, x87) ->
              (match Jit.unify_sync v0 x86 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x87 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x88 with
          | `Compound2 ("boyer_member", x89, x90) ->
              (match Jit.unify_sync v0 x89 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x90 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c0_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "or" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c0_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c0_body v0 v2 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  myboyer_member(V0,reverse(V1),boyer_member(V0,V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: reverse(V1) *)
  let st, v1 = match pl_deref a1 with
    | `Compound1 ("reverse", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: boyer_member(V0,V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("boyer_member", x91, x92) ->
        (match Jit.unify_sync v0 x91 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x92 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "boyer_member" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c1_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c1_body v0 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c1_body v0 v1 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  myboyer_member(V0,intersect(V2,V1),and(boyer_member(V0,V2),boyer_member(V0,V1))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p5_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p5_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: intersect(V2,V1) *)
  let st, v2, v1 = match pl_deref a1 with
    | `Compound2 ("intersect", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "intersect" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "intersect" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: and(boyer_member(V0,V2),boyer_member(V0,V1)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("and", x93, x96) ->
        (let st = match pl_deref x93 with
          | `Compound2 ("boyer_member", x94, x95) ->
              (match Jit.unify_sync v0 x94 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x95 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x96 with
          | `Compound2 ("boyer_member", x97, x98) ->
              (match Jit.unify_sync v0 x97 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x98 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "boyer_member" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p5_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p5_c2_body v0 v2 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p5_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v2 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 ((pl_callable "intersect" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a2 ((pl_callable "and" [| ((pl_callable "boyer_member" [| v0; v2 |]) :> plTerm); ((pl_callable "boyer_member" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p5_c2_body v0 v2 v1 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p5_c2_body v0 v2 v1 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:quotient/3

   %% clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))).
   %% clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p6 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p6_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p6_c1 a0 a1 a2 ctx cc alt) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("plus", 2) -> p6_c0 a0 a1 a2 ctx cc alt | ("times", 2) -> p6_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  quotient(plus(V1,plus(V1,V0)),2,plus(V1,quotient(V0,2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: plus(V1,plus(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("plus", v1, x99) ->
        (let st, v0 = match pl_deref x99 with
          | `Compound2 ("plus", x100, v0) ->
              (match Jit.unify_sync v1 x100 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v0 |]) :> plTerm), v0)
          | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: 2 *)
  match Jit.match_atomic a1 k101 with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V1,quotient(V0,2)) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x102, x103) ->
        (match Jit.unify_sync v1 x102 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x103 with
          | `Compound2 ("quotient", x104, x105) ->
              (match Jit.unify_sync v0 x104 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x105 k106 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| v0; k107 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "quotient" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k108 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v1; ((pl_callable "plus" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 k109 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; ((pl_callable "quotient" [| v0; k110 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c0_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c0_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  quotient(times(V1,V0),V1,if(zerop(V1),zero,fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p6_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p6_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: times(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("times", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V1 *)
  match Jit.unify_sync v1 a1 with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: if(zerop(V1),zero,fix(V0)) *)
  let st = match pl_deref a2 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x111 = xs.(0) in let x113 = xs.(1) in let x115 = xs.(2) in
        let st = match pl_deref x111 with
          | `Compound1 ("zerop", x112) ->
              (match Jit.unify_sync v1 x112 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x113 k114 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x115 with
          | `Compound1 ("fix", x116) ->
              (match Jit.unify_sync v0 x116 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k117; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p6_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p6_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p6_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 ((pl_callable "if" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); k118; ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p6_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p6_c1_body v1 v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:power_eval/3

   %% clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!.
   %% clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!.
   %% clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!.
   %% clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p8 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p8_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c1 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("big_plus", 4) -> p8_c2 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p8_c3 a0 a1 a2 ctx cc alt) alt) | ("big_plus1", 3) -> p8_c0 a0 a1 a2 ctx cc alt | ("power_rep", 2) -> p8_c1 a0 a1 a2 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  power_eval(big_plus1(V0,V1,V2),V2,plus(power_eval(V0,V2),V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus1(V0,V1,V2) *)
  let st, v0, v1, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus1", xs) when Array.length xs = 3 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in
        (Ok, v0, v1, v2)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm); (Ok, v0, v1, v2)
    | t -> (Jit.compound_mismatch t "big_plus1" 3, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V2 *)
  match Jit.unify_sync v2 a1 with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(power_eval(V0,V2),V1) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x121, x124) ->
        (let st = match pl_deref x121 with
          | `Compound2 ("power_eval", x122, x123) ->
              (match Jit.unify_sync v0 x122 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x123 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "power_eval" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x124 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c0_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus1" [| v0; v1; v2 |]) :> plTerm) (fun alt -> Jit.unify a1 v2 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v2 |]) :> plTerm); v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  power_eval(power_rep(V1,V0),V0,fix(V1)):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: power_rep(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("power_rep", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: fix(V1) *)
  let st = match pl_deref a2 with
    | `Compound1 ("fix", x125) ->
        (match Jit.unify_sync v1 x125 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fix" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c1_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "fix" [| v1 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c1_body v1 v0 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c1_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 2:  power_eval(big_plus(V0,V1,V2,V3),V3,plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3)))):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c2 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c2_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus(V0,V1,V2,V3) *)
  let st, v0, v1, v2, v3 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        let v0 = xs.(0) in let v1 = xs.(1) in let v2 = xs.(2) in let v3 = xs.(3) in
        (Ok, v0, v1, v2, v3)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm); (Ok, v0, v1, v2, v3)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V3 *)
  match Jit.unify_sync v3 a1 with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V2,plus(power_eval(V0,V3),power_eval(V1,V3))) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x126, x127) ->
        (match Jit.unify_sync v2 x126 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x127 with
          | `Compound2 ("plus", x128, x131) ->
              (let st = match pl_deref x128 with
                | `Compound2 ("power_eval", x129, x130) ->
                    (match Jit.unify_sync v0 x129 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x130 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x131 with
                | `Compound2 ("power_eval", x132, x133) ->
                    (match Jit.unify_sync v1 x132 with (Fail | Slow) as st -> st | Ok ->
                    match Jit.unify_sync v3 x133 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "power_eval" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "plus" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c2_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c2_body v0 v1 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c2_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| v0; v1; v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 v3 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v2; ((pl_callable "plus" [| ((pl_callable "power_eval" [| v0; v3 |]) :> plTerm); ((pl_callable "power_eval" [| v1; v3 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c2_body v0 v1 v2 v3 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c2_body v0 v1 v2 v3 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 3:  power_eval(big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0),V0,plus(V1,V2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p8_c3 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p8_c3_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: big_plus(power_rep(V1,V0),power_rep(V2,V0),zero,V0) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `CompoundN ("big_plus", xs) when Array.length xs = 4 ->
        (let x134 = xs.(0) in let x135 = xs.(1) in let x137 = xs.(2) in let x139 = xs.(3) in
        let st, v1, v0 = match pl_deref x134 with
          | `Compound2 ("power_rep", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st, v2 = match pl_deref x135 with
          | `Compound2 ("power_rep", v2, x136) ->
              (match Jit.unify_sync v0 x136 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v2))
          | `V _ as v ->
              let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm), v2)
          | t -> (Jit.compound_mismatch t "power_rep" 2, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.match_atomic x137 k138 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        match Jit.unify_sync v0 x139 with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k140; v0 |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "big_plus" 4, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  (* arg 3: plus(V1,V2) *)
  let st = match pl_deref a2 with
    | `Compound2 ("plus", x141, x142) ->
        (match Jit.unify_sync v1 x141 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x142 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| v1; v2 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p8_c3_slow a0 a1 a2 ctx cc alt | Ok ->
  p8_c3_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p8_c3_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "big_plus" [| ((pl_callable "power_rep" [| v1; v0 |]) :> plTerm); ((pl_callable "power_rep" [| v2; v0 |]) :> plTerm); k143; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> Jit.unify a2 ((pl_callable "plus" [| v1; v2 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p8_c3_body v1 v0 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p8_c3_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:equal/2

   %% clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)).
   %% clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))).
   %% clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))).
   %% clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)).
   %% clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)).
   %% clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))).
   %% clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)).
   %% clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))).
   %% clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))).
   %% clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)).
   %% clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0).
   %% clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))).
   %% clause 12:  equal(dsort(V0),sort2(V0)).
   %% clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))).
   %% clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0).
   %% clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))).
   %% clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)).
   %% clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0).
   %% clause 18:  equal(fact_(V0),fact_loop(V0,1)).
   %% clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])).
   %% clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)).
   %% clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))).
   %% clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0).
   %% clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))).
   %% clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))).
   %% clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))).
   %% clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)).
   %% clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))).
   %% clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))).
   %% clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)).
   %% clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))).
   %% clause 31:  equal(length(V1),V0):-mylength(V1,V0).
   %% clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))).
   %% clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0).
   %% clause 34:  equal(listp(gopher(V0)),listp(V0)).
   %% clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)).
   %% clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0).
   %% clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0).
   %% clause 38:  equal(not(V0),if(V0,f,t)).
   %% clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0).
   %% clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))).
   %% clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)).
   %% clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0).
   %% clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0).
   %% clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))).
   %% clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))).
   %% clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0).
   %% clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0).
   %% clause 48:  equal(reverse_(V0),reverse_loop(V0,[])).
   %% clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))).
   %% clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0).
   %% clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))).
   %% clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)).
   %% clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))).
   %% clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])).
   %% clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0).
   %% clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))).
   %% clause 57:  equal(value(normalize(V1),V0),value(V1,V0)).
   %% clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p19 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p19_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c1 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c2 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c3 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c4 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c5 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c6 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c7 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c8 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c9 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c10 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c11 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c12 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c13 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c14 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c15 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c16 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c17 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c18 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c19 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c20 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c21 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c22 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c23 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c24 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c25 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c26 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c27 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c28 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c29 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c30 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c31 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c32 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c33 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c34 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c35 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c36 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c37 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c38 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c39 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c40 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c41 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c42 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c43 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c44 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c45 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c46 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c47 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c48 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c49 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c50 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c51 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c52 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c53 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c54 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c55 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c56 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c57 a0 a1 ctx cc (plPushAlt (fun alt -> p19_c58 a0 a1 ctx cc alt) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)) alt)
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("and", 2) -> p19_c0 a0 a1 ctx cc alt | ("append", 2) -> p19_c1 a0 a1 ctx cc alt | ("assignment", 2) -> p19_c2 a0 a1 ctx cc alt | ("assume_false", 2) -> p19_c3 a0 a1 ctx cc alt | ("assume_true", 2) -> p19_c4 a0 a1 ctx cc alt | ("boolean", 1) -> p19_c5 a0 a1 ctx cc alt | ("boyer_difference", 2) -> p19_c10 a0 a1 ctx cc alt | ("boyer_member", 2) -> p19_c37 a0 a1 ctx cc alt | ("car", 1) -> p19_c6 a0 a1 ctx cc alt | ("compile", 1) -> p19_c7 a0 a1 ctx cc alt | ("count_list", 2) -> p19_c8 a0 a1 ctx cc alt | ("countps_", 2) -> p19_c9 a0 a1 ctx cc alt | ("divides", 2) -> p19_c11 a0 a1 ctx cc alt | ("dsort", 1) -> p19_c12 a0 a1 ctx cc alt | ("eqp", 2) -> p19_c13 a0 a1 ctx cc alt | ("equal", 2) -> p19_c14 a0 a1 ctx cc alt | ("even1", 1) -> p19_c15 a0 a1 ctx cc alt | ("exec", 3) -> p19_c16 a0 a1 ctx cc alt | ("exp", 2) -> p19_c17 a0 a1 ctx cc alt | ("fact_", 1) -> p19_c18 a0 a1 ctx cc alt | ("falsify", 1) -> p19_c19 a0 a1 ctx cc alt | ("fix", 1) -> p19_c20 a0 a1 ctx cc alt | ("flatten", 1) -> p19_c21 a0 a1 ctx cc alt | ("gcd", 2) -> p19_c22 a0 a1 ctx cc alt | ("get", 2) -> p19_c23 a0 a1 ctx cc alt | ("greatereqp", 2) -> p19_c24 a0 a1 ctx cc alt | ("greatereqpr", 2) -> p19_c25 a0 a1 ctx cc alt | ("greaterp", 2) -> p19_c26 a0 a1 ctx cc alt | ("if", 3) -> p19_c27 a0 a1 ctx cc alt | ("iff", 2) -> p19_c28 a0 a1 ctx cc alt | ("implies", 2) -> p19_c29 a0 a1 ctx cc alt | ("last", 1) -> p19_c30 a0 a1 ctx cc alt | ("length", 1) -> p19_c31 a0 a1 ctx cc alt | ("lesseqp", 2) -> p19_c32 a0 a1 ctx cc alt | ("lessp", 2) -> p19_c33 a0 a1 ctx cc alt | ("listp", 1) -> p19_c34 a0 a1 ctx cc alt | ("mc_flatten", 2) -> p19_c35 a0 a1 ctx cc alt | ("meaning", 2) -> p19_c36 a0 a1 ctx cc alt | ("not", 1) -> p19_c38 a0 a1 ctx cc alt | ("nth", 2) -> p19_c39 a0 a1 ctx cc alt | ("numberp", 1) -> p19_c40 a0 a1 ctx cc alt | ("or", 2) -> p19_c41 a0 a1 ctx cc alt | ("plus", 2) -> p19_c42 a0 a1 ctx cc alt | ("power_eval", 2) -> p19_c43 a0 a1 ctx cc alt | ("prime", 1) -> p19_c44 a0 a1 ctx cc alt | ("prime_list", 1) -> p19_c45 a0 a1 ctx cc alt | ("quotient", 2) -> p19_c46 a0 a1 ctx cc alt | ("remainder", 2) -> p19_c47 a0 a1 ctx cc alt | ("reverse", 1) -> p19_c49 a0 a1 ctx cc alt | ("reverse_", 1) -> p19_c48 a0 a1 ctx cc alt | ("reverse_loop", 2) -> p19_c50 a0 a1 ctx cc alt | ("samefringe", 2) -> p19_c51 a0 a1 ctx cc alt | ("sigma", 2) -> p19_c52 a0 a1 ctx cc alt | ("sort2", 1) -> p19_c53 a0 a1 ctx cc alt | ("tautology_checker", 1) -> p19_c54 a0 a1 ctx cc alt | ("times", 2) -> p19_c55 a0 a1 ctx cc alt | ("times_list", 1) -> p19_c56 a0 a1 ctx cc alt | ("value", 2) -> p19_c57 a0 a1 ctx cc alt | ("zerop", 1) -> p19_c58 a0 a1 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  equal(and(V0,V1),if(V0,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: and(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("and", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x440 = xs.(0) in let x441 = xs.(1) in let x449 = xs.(2) in
        match Jit.unify_sync v0 x440 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x441 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x442 = xs.(0) in let x443 = xs.(1) in let x445 = xs.(2) in
              match Jit.unify_sync v1 x442 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x443 k444 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x445 k446 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k447; k448 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x449 k450 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k451; k452 |]) :> plTerm); k453 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c0_slow a0 a1 ctx cc alt | Ok ->
  p19_c0_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "and" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k454; k455 |]) :> plTerm); k456 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c0_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c0_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 1:  equal(append(append(V2,V1),V0),append(V2,append(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: append(append(V2,V1),V0) *)
  let st, v2, v1, v0 = match pl_deref a0 with
    | `Compound2 ("append", x457, v0) ->
        (let st, v2, v1 = match pl_deref x457 with
          | `Compound2 ("append", v2, v1) ->
              (Ok, v2, v1)
          | `V _ as v ->
              let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v2, v1, v0))
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v2, v1, v0)
    | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(V2,append(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x458, x459) ->
        (match Jit.unify_sync v2 x458 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x459 with
          | `Compound2 ("append", x460, x461) ->
              (match Jit.unify_sync v1 x460 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x461 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "append" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c1_slow a0 a1 ctx cc alt | Ok ->
  p19_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "append" [| ((pl_callable "append" [| v2; v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| v2; ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 2:  equal(assignment(V1,append(V0,V2)),if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c2 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c2_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assignment(V1,append(V0,V2)) *)
  let st, v1, v0, v2 = match pl_deref a0 with
    | `Compound2 ("assignment", v1, x462) ->
        (let st, v0, v2 = match pl_deref x462 with
          | `Compound2 ("append", v0, v2) ->
              (Ok, v0, v2)
          | `V _ as v ->
              let v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v2 |]) :> plTerm); (Ok, v0, v2)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2)
    | t -> (Jit.compound_mismatch t "assignment" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c2_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(assignedp(V1,V0),assignment(V1,V0),assignment(V1,V2)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x463 = xs.(0) in let x466 = xs.(1) in let x469 = xs.(2) in
        let st = match pl_deref x463 with
          | `Compound2 ("assignedp", x464, x465) ->
              (match Jit.unify_sync v1 x464 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x465 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignedp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x466 with
          | `Compound2 ("assignment", x467, x468) ->
              (match Jit.unify_sync v1 x467 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x468 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x469 with
          | `Compound2 ("assignment", x470, x471) ->
              (match Jit.unify_sync v1 x470 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x471 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "assignment" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "assignment" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c2_slow a0 a1 ctx cc alt | Ok ->
  p19_c2_body v1 v0 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c2_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assignment" [| v1; ((pl_callable "append" [| v0; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "assignedp" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v0 |]) :> plTerm); ((pl_callable "assignment" [| v1; v2 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c2_body v1 v0 v2 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c2_body v1 v0 v2 (ctx:pl_context) cc alt =
  cc alt

(* clause 3:  equal(assume_false(V1,V0),cons(cons(V1,f),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c3 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c3_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assume_false(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_false", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_false" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c3_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons(cons(V1,f),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x472, x477) ->
        (let st = match pl_deref x472 with
          | `Compound2 ("cons", x473, x474) ->
              (match Jit.unify_sync v1 x473 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x474 k475 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; k476 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x477 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k478 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c3_slow a0 a1 ctx cc alt | Ok ->
  p19_c3_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c3_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_false" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k479 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c3_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c3_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 4:  equal(assume_true(V1,V0),cons(cons(V1,t),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c4 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c4_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: assume_true(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("assume_true", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "assume_true" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c4_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: cons(cons(V1,t),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("cons", x480, x485) ->
        (let st = match pl_deref x480 with
          | `Compound2 ("cons", x481, x482) ->
              (match Jit.unify_sync v1 x481 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x482 k483 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| v1; k484 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cons" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x485 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k486 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "cons" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c4_slow a0 a1 ctx cc alt | Ok ->
  p19_c4_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c4_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "assume_true" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "cons" [| ((pl_callable "cons" [| v1; k487 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c4_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c4_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 5:  equal(boolean(V0),or(equal(V0,t),equal(V0,f))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c5 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c5_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boolean(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("boolean", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boolean" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "boolean" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c5_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: or(equal(V0,t),equal(V0,f)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x488, x493) ->
        (let st = match pl_deref x488 with
          | `Compound2 ("equal", x489, x490) ->
              (match Jit.unify_sync v0 x489 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x490 k491 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k492 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x493 with
          | `Compound2 ("equal", x494, x495) ->
              (match Jit.unify_sync v0 x494 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x495 k496 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k497 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k498 |]) :> plTerm); ((pl_callable "equal" [| v0; k499 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c5_slow a0 a1 ctx cc alt | Ok ->
  p19_c5_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c5_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boolean" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k500 |]) :> plTerm); ((pl_callable "equal" [| v0; k501 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c5_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c5_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 6:  equal(car(gopher(V0)),if(listp(V0),car(flatten(V0)),zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c6 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c6_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: car(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("car", x502) ->
        (let st, v0 = match pl_deref x502 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "car" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c6_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),car(flatten(V0)),zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x503 = xs.(0) in let x505 = xs.(1) in let x508 = xs.(2) in
        let st = match pl_deref x503 with
          | `Compound1 ("listp", x504) ->
              (match Jit.unify_sync v0 x504 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x505 with
          | `Compound1 ("car", x506) ->
              (let st = match pl_deref x506 with
                | `Compound1 ("flatten", x507) ->
                    (match Jit.unify_sync v0 x507 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "car" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x508 k509 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k510 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c6_slow a0 a1 ctx cc alt | Ok ->
  p19_c6_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c6_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "car" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "car" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k511 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c6_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c6_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 7:  equal(compile(V0),reverse(codegen(optimize(V0),[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c7 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c7_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: compile(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("compile", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "compile" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "compile" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c7_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: reverse(codegen(optimize(V0),[])) *)
  let st = match pl_deref a1 with
    | `Compound1 ("reverse", x512) ->
        (let st = match pl_deref x512 with
          | `Compound2 ("codegen", x513, x515) ->
              (let st = match pl_deref x513 with
                | `Compound1 ("optimize", x514) ->
                    (match Jit.unify_sync v0 x514 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "optimize" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "optimize" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x515 Jit.nil with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
          | t -> Jit.compound_mismatch t "codegen" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c7_slow a0 a1 ctx cc alt | Ok ->
  p19_c7_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c7_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "compile" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse" [| ((pl_callable "codegen" [| ((pl_callable "optimize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c7_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c7_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 8:  equal(count_list(V1,sort_lp(V2,V0)),plus(count_list(V1,V2),count_list(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c8 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c8_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: count_list(V1,sort_lp(V2,V0)) *)
  let st, v1, v2, v0 = match pl_deref a0 with
    | `Compound2 ("count_list", v1, x516) ->
        (let st, v2, v0 = match pl_deref x516 with
          | `Compound2 ("sort_lp", v2, v0) ->
              (Ok, v2, v0)
          | `V _ as v ->
              let v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm); (Ok, v2, v0)
          | t -> (Jit.compound_mismatch t "sort_lp" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v2, v0)
    | t -> (Jit.compound_mismatch t "count_list" 2, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c8_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: plus(count_list(V1,V2),count_list(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("plus", x517, x520) ->
        (let st = match pl_deref x517 with
          | `Compound2 ("count_list", x518, x519) ->
              (match Jit.unify_sync v1 x518 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x519 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v2 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x520 with
          | `Compound2 ("count_list", x521, x522) ->
              (match Jit.unify_sync v1 x521 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x522 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "count_list" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "count_list" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "plus" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c8_slow a0 a1 ctx cc alt | Ok ->
  p19_c8_body v1 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c8_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "count_list" [| v1; ((pl_callable "sort_lp" [| v2; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "plus" [| ((pl_callable "count_list" [| v1; v2 |]) :> plTerm); ((pl_callable "count_list" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c8_body v1 v2 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c8_body v1 v2 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 9:  equal(countps_(V0,V1),countps_loop(V0,V1,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c9 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c9_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: countps_(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("countps_", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "countps_" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "countps_" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c9_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: countps_loop(V0,V1,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("countps_loop", xs) when Array.length xs = 3 ->
        (let x523 = xs.(0) in let x524 = xs.(1) in let x525 = xs.(2) in
        match Jit.unify_sync v0 x523 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v1 x524 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x525 k526 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "countps_loop" [| v0; v1; k527 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "countps_loop" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c9_slow a0 a1 ctx cc alt | Ok ->
  p19_c9_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c9_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "countps_" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "countps_loop" [| v0; v1; k528 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c9_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c9_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 10:  equal(boyer_difference(V2,V1),V0):-boyer_difference(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c10 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c10_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boyer_difference(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_difference", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_difference" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c10_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c10_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c10_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_difference" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c10_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c10_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p20 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 11:  equal(divides(V0,V1),zerop(remainder(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c11 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c11_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: divides(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("divides", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "divides" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "divides" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c11_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: zerop(remainder(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("zerop", x529) ->
        (let st = match pl_deref x529 with
          | `Compound2 ("remainder", x530, x531) ->
              (match Jit.unify_sync v1 x530 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x531 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "remainder" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "remainder" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "zerop" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c11_slow a0 a1 ctx cc alt | Ok ->
  p19_c11_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c11_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "divides" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "zerop" [| ((pl_callable "remainder" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c11_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c11_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 12:  equal(dsort(V0),sort2(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c12 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c12_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: dsort(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("dsort", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "dsort" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "dsort" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c12_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: sort2(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("sort2", x532) ->
        (match Jit.unify_sync v0 x532 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "sort2" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c12_slow a0 a1 ctx cc alt | Ok ->
  p19_c12_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c12_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "dsort" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "sort2" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c12_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c12_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 13:  equal(eqp(V1,V0),equal(fix(V1),fix(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c13 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c13_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: eqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("eqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "eqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c13_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: equal(fix(V1),fix(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x533, x535) ->
        (let st = match pl_deref x533 with
          | `Compound1 ("fix", x534) ->
              (match Jit.unify_sync v1 x534 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x535 with
          | `Compound1 ("fix", x536) ->
              (match Jit.unify_sync v0 x536 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "fix" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c13_slow a0 a1 ctx cc alt | Ok ->
  p19_c13_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c13_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "eqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "fix" [| v1 |]) :> plTerm); ((pl_callable "fix" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c13_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c13_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 14:  equal(equal(V2,V1),V0):-eq(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c14 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c14_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: equal(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("equal", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "equal" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "equal" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c14_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c14_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c14_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "equal" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c14_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c14_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p16 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 15:  equal(even1(V0),if(zerop(V0),t,odd(decr(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c15 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c15_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: even1(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("even1", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "even1" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "even1" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c15_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(zerop(V0),t,odd(decr(V0))) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x537 = xs.(0) in let x539 = xs.(1) in let x541 = xs.(2) in
        let st = match pl_deref x537 with
          | `Compound1 ("zerop", x538) ->
              (match Jit.unify_sync v0 x538 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "zerop" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x539 k540 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x541 with
          | `Compound1 ("odd", x542) ->
              (let st = match pl_deref x542 with
                | `Compound1 ("decr", x543) ->
                    (match Jit.unify_sync v0 x543 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "decr" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "odd" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k544; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c15_slow a0 a1 ctx cc alt | Ok ->
  p19_c15_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c15_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "even1" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "zerop" [| v0 |]) :> plTerm); k545; ((pl_callable "odd" [| ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c15_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c15_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 16:  equal(exec(append(V1,V0),V2,V3),exec(V0,exec(V1,V2,V3),V3)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c16 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c16_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exec(append(V1,V0),V2,V3) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x546 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v1, v0 = match pl_deref x546 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2, v3))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "exec" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c16_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: exec(V0,exec(V1,V2,V3),V3) *)
  let st = match pl_deref a1 with
    | `CompoundN ("exec", xs) when Array.length xs = 3 ->
        (let x547 = xs.(0) in let x548 = xs.(1) in let x552 = xs.(2) in
        match Jit.unify_sync v0 x547 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x548 with
          | `CompoundN ("exec", xs) when Array.length xs = 3 ->
              (let x549 = xs.(0) in let x550 = xs.(1) in let x551 = xs.(2) in
              match Jit.unify_sync v1 x549 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x550 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x551 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "exec" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v3 x552 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "exec" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c16_slow a0 a1 ctx cc alt | Ok ->
  p19_c16_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c16_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exec" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "exec" [| v0; ((pl_callable "exec" [| v1; v2; v3 |]) :> plTerm); v3 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c16_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c16_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 17:  equal(exp(V2,V1),V0):-exp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c17 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c17_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: exp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("exp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "exp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "exp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c17_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c17_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c17_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "exp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c17_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c17_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p2 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 18:  equal(fact_(V0),fact_loop(V0,1)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c18 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c18_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: fact_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fact_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fact_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fact_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c18_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: fact_loop(V0,1) *)
  let st = match pl_deref a1 with
    | `Compound2 ("fact_loop", x553, x554) ->
        (match Jit.unify_sync v0 x553 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x554 k555 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "fact_loop" [| v0; k556 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "fact_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c18_slow a0 a1 ctx cc alt | Ok ->
  p19_c18_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c18_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fact_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "fact_loop" [| v0; k557 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c18_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c18_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 19:  equal(falsify(V0),falsify1(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c19 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c19_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: falsify(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("falsify", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "falsify" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "falsify" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c19_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: falsify1(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("falsify1", x558, x560) ->
        (let st = match pl_deref x558 with
          | `Compound1 ("normalize", x559) ->
              (match Jit.unify_sync v0 x559 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x560 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "falsify1" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c19_slow a0 a1 ctx cc alt | Ok ->
  p19_c19_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c19_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "falsify" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "falsify1" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c19_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c19_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 20:  equal(fix(V0),if(numberp(V0),V0,zero)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c20 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c20_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: fix(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("fix", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "fix" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "fix" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c20_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(numberp(V0),V0,zero) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x561 = xs.(0) in let x563 = xs.(1) in let x564 = xs.(2) in
        let st = match pl_deref x561 with
          | `Compound1 ("numberp", x562) ->
              (match Jit.unify_sync v0 x562 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "numberp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x563 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x564 k565 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k566 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c20_slow a0 a1 ctx cc alt | Ok ->
  p19_c20_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c20_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "fix" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "numberp" [| v0 |]) :> plTerm); v0; k567 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c20_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c20_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 21:  equal(flatten(cdr(gopher(V0))),if(listp(V0),cdr(flatten(V0)),cons(zero,[]))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c21 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c21_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: flatten(cdr(gopher(V0))) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("flatten", x568) ->
        (let st, v0 = match pl_deref x568 with
          | `Compound1 ("cdr", x569) ->
              (let st, v0 = match pl_deref x569 with
                | `Compound1 ("gopher", v0) ->
                    (Ok, v0)
                | `V _ as v ->
                    let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
                | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
              (Ok, v0))
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "cdr" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "flatten" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c21_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),cdr(flatten(V0)),cons(zero,[])) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x570 = xs.(0) in let x572 = xs.(1) in let x575 = xs.(2) in
        let st = match pl_deref x570 with
          | `Compound1 ("listp", x571) ->
              (match Jit.unify_sync v0 x571 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x572 with
          | `Compound1 ("cdr", x573) ->
              (let st = match pl_deref x573 with
                | `Compound1 ("flatten", x574) ->
                    (match Jit.unify_sync v0 x574 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "flatten" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "cdr" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_ground x575 k576 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k577 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c21_slow a0 a1 ctx cc alt | Ok ->
  p19_c21_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c21_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "flatten" [| ((pl_callable "cdr" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "cdr" [| ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm); k578 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c21_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c21_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 22:  equal(gcd(V2,V1),V0):-gcd(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c22 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c22_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: gcd(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("gcd", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gcd" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "gcd" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c22_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c22_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c22_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "gcd" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c22_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c22_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p17 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 23:  equal(get(V1,set(V0,V2,V3)),if(eqp(V1,V0),V2,get(V1,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c23 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c23_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: get(V1,set(V0,V2,V3)) *)
  let st, v1, v0, v2, v3 = match pl_deref a0 with
    | `Compound2 ("get", v1, x579) ->
        (let st, v0, v2, v3 = match pl_deref x579 with
          | `CompoundN ("set", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
              (Ok, v0, v2, v3)
          | `V _ as v ->
              let v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm); (Ok, v0, v2, v3)
          | t -> (Jit.compound_mismatch t "set" 3, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0, v2, v3))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0, v2, v3)
    | t -> (Jit.compound_mismatch t "get" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c23_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(eqp(V1,V0),V2,get(V1,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x580 = xs.(0) in let x583 = xs.(1) in let x584 = xs.(2) in
        let st = match pl_deref x580 with
          | `Compound2 ("eqp", x581, x582) ->
              (match Jit.unify_sync v1 x581 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x582 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "eqp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "eqp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v2 x583 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x584 with
          | `Compound2 ("get", x585, x586) ->
              (match Jit.unify_sync v1 x585 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x586 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "get" [| v1; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "get" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c23_slow a0 a1 ctx cc alt | Ok ->
  p19_c23_body v1 v0 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c23_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "get" [| v1; ((pl_callable "set" [| v0; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "eqp" [| v1; v0 |]) :> plTerm); v2; ((pl_callable "get" [| v1; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c23_body v1 v0 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c23_body v1 v0 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 24:  equal(greatereqp(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c24 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c24_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greatereqp(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqp", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c24_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x587) ->
        (let st = match pl_deref x587 with
          | `Compound2 ("lessp", x588, x589) ->
              (match Jit.unify_sync v1 x588 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x589 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c24_slow a0 a1 ctx cc alt | Ok ->
  p19_c24_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c24_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqp" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c24_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c24_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 25:  equal(greatereqpr(V1,V0),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c25 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c25_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greatereqpr(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("greatereqpr", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "greatereqpr" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c25_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x590) ->
        (let st = match pl_deref x590 with
          | `Compound2 ("lessp", x591, x592) ->
              (match Jit.unify_sync v1 x591 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x592 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c25_slow a0 a1 ctx cc alt | Ok ->
  p19_c25_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c25_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greatereqpr" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c25_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c25_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 26:  equal(greaterp(V0,V1),lessp(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c26 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c26_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: greaterp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("greaterp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "greaterp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c26_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: lessp(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("lessp", x593, x594) ->
        (match Jit.unify_sync v1 x593 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x594 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "lessp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c26_slow a0 a1 ctx cc alt | Ok ->
  p19_c26_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c26_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "greaterp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c26_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c26_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 27:  equal(if(if(V0,V1,V4),V2,V3),if(V0,if(V1,V2,V3),if(V4,V2,V3))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c27 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c27_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: if(if(V0,V1,V4),V2,V3) *)
  let st, v0, v1, v4, v2, v3 = match pl_deref a0 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x595 = xs.(0) in let v2 = xs.(1) in let v3 = xs.(2) in
        let st, v0, v1, v4 = match pl_deref x595 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              let v0 = xs.(0) in let v1 = xs.(1) in let v4 = xs.(2) in
              (Ok, v0, v1, v4)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); (Ok, v0, v1, v4)
          | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1, v4, v2, v3))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () and v4 = plFreshVar () and v2 = plFreshVar () and v3 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm); (Ok, v0, v1, v4, v2, v3)
    | t -> (Jit.compound_mismatch t "if" 3, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c27_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,V2,V3),if(V4,V2,V3)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x596 = xs.(0) in let x597 = xs.(1) in let x601 = xs.(2) in
        match Jit.unify_sync v0 x596 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x597 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x598 = xs.(0) in let x599 = xs.(1) in let x600 = xs.(2) in
              match Jit.unify_sync v1 x598 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x599 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x600 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x601 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x602 = xs.(0) in let x603 = xs.(1) in let x604 = xs.(2) in
              match Jit.unify_sync v4 x602 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v2 x603 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v3 x604 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c27_slow a0 a1 ctx cc alt | Ok ->
  p19_c27_body v0 v1 v4 v2 v3 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c27_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v4 = plFreshVar () in let v2 = plFreshVar () in let v3 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "if" [| ((pl_callable "if" [| v0; v1; v4 |]) :> plTerm); v2; v3 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; v2; v3 |]) :> plTerm); ((pl_callable "if" [| v4; v2; v3 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c27_body v0 v1 v4 v2 v3 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c27_body v0 v1 v4 v2 v3 (ctx:pl_context) cc alt =
  cc alt

(* clause 28:  equal(iff(V0,V1),and(implies(V0,V1),implies(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c28 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c28_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: iff(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("iff", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "iff" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "iff" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c28_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(implies(V0,V1),implies(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x605, x608) ->
        (let st = match pl_deref x605 with
          | `Compound2 ("implies", x606, x607) ->
              (match Jit.unify_sync v0 x606 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v1 x607 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x608 with
          | `Compound2 ("implies", x609, x610) ->
              (match Jit.unify_sync v1 x609 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x610 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c28_slow a0 a1 ctx cc alt | Ok ->
  p19_c28_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c28_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "iff" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "implies" [| v0; v1 |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c28_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c28_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 29:  equal(implies(V0,V1),if(V0,if(V1,t,f),t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c29 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c29_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: implies(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("implies", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c29_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,if(V1,t,f),t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x611 = xs.(0) in let x612 = xs.(1) in let x620 = xs.(2) in
        match Jit.unify_sync v0 x611 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x612 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x613 = xs.(0) in let x614 = xs.(1) in let x616 = xs.(2) in
              match Jit.unify_sync v1 x613 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x614 k615 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x616 k617 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k618; k619 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x620 k621 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k622; k623 |]) :> plTerm); k624 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c29_slow a0 a1 ctx cc alt | Ok ->
  p19_c29_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c29_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; ((pl_callable "if" [| v1; k625; k626 |]) :> plTerm); k627 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c29_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c29_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 30:  equal(last(append(V1,V0)),if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c30 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c30_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: last(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("last", x628) ->
        (let st, v1, v0 = match pl_deref x628 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "last" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c30_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(listp(V0),last(V0),if(listp(V1),cons(car(last(V1))),V0)) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x629 = xs.(0) in let x631 = xs.(1) in let x633 = xs.(2) in
        let st = match pl_deref x629 with
          | `Compound1 ("listp", x630) ->
              (match Jit.unify_sync v0 x630 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "listp" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x631 with
          | `Compound1 ("last", x632) ->
              (match Jit.unify_sync v0 x632 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "last" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x633 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x634 = xs.(0) in let x636 = xs.(1) in let x640 = xs.(2) in
              let st = match pl_deref x634 with
                | `Compound1 ("listp", x635) ->
                    (match Jit.unify_sync v1 x635 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v1 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "listp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x636 with
                | `Compound1 ("cons", x637) ->
                    (let st = match pl_deref x637 with
                      | `Compound1 ("car", x638) ->
                          (let st = match pl_deref x638 with
                            | `Compound1 ("last", x639) ->
                                (match Jit.unify_sync v1 x639 with (Fail | Slow) as st -> st | Ok ->
                                Ok)
                            | `V _ as v ->
                                Jit.bind_checked (v :> plTerm) ((pl_callable "last" [| v1 |]) :> plTerm)
                            | t -> Jit.compound_mismatch t "last" 1 in
                          match st with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "car" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "cons" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x640 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c30_slow a0 a1 ctx cc alt | Ok ->
  p19_c30_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c30_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "last" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| ((pl_callable "listp" [| v0 |]) :> plTerm); ((pl_callable "last" [| v0 |]) :> plTerm); ((pl_callable "if" [| ((pl_callable "listp" [| v1 |]) :> plTerm); ((pl_callable "cons" [| ((pl_callable "car" [| ((pl_callable "last" [| v1 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c30_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c30_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 31:  equal(length(V1),V0):-mylength(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c31 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c31_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: length(V1) *)
  let st, v1 = match pl_deref a0 with
    | `Compound1 ("length", v1) ->
        (Ok, v1)
    | `V _ as v ->
        let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "length" [| v1 |]) :> plTerm); (Ok, v1)
    | t -> (Jit.compound_mismatch t "length" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c31_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c31_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c31_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "length" [| v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c31_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c31_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p10 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 32:  equal(lesseqp(V0,V1),not(lessp(V1,V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c32 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c32_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: lesseqp(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("lesseqp", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "lesseqp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c32_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(lessp(V1,V0)) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x641) ->
        (let st = match pl_deref x641 with
          | `Compound2 ("lessp", x642, x643) ->
              (match Jit.unify_sync v1 x642 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x643 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "lessp" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "lessp" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c32_slow a0 a1 ctx cc alt | Ok ->
  p19_c32_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c32_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lesseqp" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "lessp" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c32_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c32_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 33:  equal(lessp(V2,V1),V0):-lessp(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c33 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c33_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: lessp(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("lessp", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "lessp" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "lessp" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c33_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c33_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c33_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "lessp" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c33_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c33_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p1 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 34:  equal(listp(gopher(V0)),listp(V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c34 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c34_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: listp(gopher(V0)) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("listp", x644) ->
        (let st, v0 = match pl_deref x644 with
          | `Compound1 ("gopher", v0) ->
              (Ok, v0)
          | `V _ as v ->
              let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "gopher" [| v0 |]) :> plTerm); (Ok, v0)
          | t -> (Jit.compound_mismatch t "gopher" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "listp" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c34_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: listp(V0) *)
  let st = match pl_deref a1 with
    | `Compound1 ("listp", x645) ->
        (match Jit.unify_sync v0 x645 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "listp" [| v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "listp" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c34_slow a0 a1 ctx cc alt | Ok ->
  p19_c34_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c34_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "listp" [| ((pl_callable "gopher" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "listp" [| v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c34_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c34_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 35:  equal(mc_flatten(V1,V0),append(flatten(V1),V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c35 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c35_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: mc_flatten(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("mc_flatten", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "mc_flatten" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c35_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(flatten(V1),V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x646, x648) ->
        (let st = match pl_deref x646 with
          | `Compound1 ("flatten", x647) ->
              (match Jit.unify_sync v1 x647 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x648 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c35_slow a0 a1 ctx cc alt | Ok ->
  p19_c35_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c35_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "mc_flatten" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c35_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c35_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 36:  equal(meaning(V2,V1),V0):-meaning(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c36 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c36_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: meaning(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("meaning", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "meaning" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "meaning" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c36_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c36_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c36_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "meaning" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c36_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c36_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p18 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 37:  equal(boyer_member(V2,V1),V0):-myboyer_member(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c37 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c37_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: boyer_member(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("boyer_member", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "boyer_member" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c37_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c37_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c37_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "boyer_member" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c37_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c37_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p5 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 38:  equal(not(V0),if(V0,f,t)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c38 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c38_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: not(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("not", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "not" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "not" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c38_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,f,t) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 3 ->
        (let x649 = xs.(0) in let x650 = xs.(1) in let x652 = xs.(2) in
        match Jit.unify_sync v0 x649 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x650 k651 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x652 k653 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; k654; k655 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 3 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c38_slow a0 a1 ctx cc alt | Ok ->
  p19_c38_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c38_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "not" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k656; k657 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c38_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c38_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 39:  equal(nth(V2,V1),V0):-nth(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c39 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c39_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: nth(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("nth", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "nth" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "nth" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c39_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c39_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c39_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "nth" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c39_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c39_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p12 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 40:  equal(numberp(greatest_factor(V0,V1)),not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c40 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c40_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: numberp(greatest_factor(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("numberp", x658) ->
        (let st, v0, v1 = match pl_deref x658 with
          | `Compound2 ("greatest_factor", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "greatest_factor" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "numberp" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c40_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: not(and(or(zerop(V1),equal(V1,1)),not(numberp(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound1 ("not", x659) ->
        (let st = match pl_deref x659 with
          | `Compound2 ("and", x660, x669) ->
              (let st = match pl_deref x660 with
                | `Compound2 ("or", x661, x663) ->
                    (let st = match pl_deref x661 with
                      | `Compound1 ("zerop", x662) ->
                          (match Jit.unify_sync v1 x662 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v1 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "zerop" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x663 with
                      | `Compound2 ("equal", x664, x665) ->
                          (match Jit.unify_sync v1 x664 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_atomic x665 k666 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v1; k667 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k668 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "or" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x669 with
                | `Compound1 ("not", x670) ->
                    (let st = match pl_deref x670 with
                      | `Compound1 ("numberp", x671) ->
                          (match Jit.unify_sync v0 x671 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "numberp" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k672 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k673 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "not" 1 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c40_slow a0 a1 ctx cc alt | Ok ->
  p19_c40_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c40_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "numberp" [| ((pl_callable "greatest_factor" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "not" [| ((pl_callable "and" [| ((pl_callable "or" [| ((pl_callable "zerop" [| v1 |]) :> plTerm); ((pl_callable "equal" [| v1; k674 |]) :> plTerm) |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c40_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c40_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 41:  equal(or(V0,V1),if(V0,t,if(V1,t,f),f)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c41 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c41_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: or(V0,V1) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound2 ("or", v0, v1) ->
        (Ok, v0, v1)
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "or" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "or" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c41_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: if(V0,t,if(V1,t,f),f) *)
  let st = match pl_deref a1 with
    | `CompoundN ("if", xs) when Array.length xs = 4 ->
        (let x675 = xs.(0) in let x676 = xs.(1) in let x678 = xs.(2) in let x686 = xs.(3) in
        match Jit.unify_sync v0 x675 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x676 k677 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x678 with
          | `CompoundN ("if", xs) when Array.length xs = 3 ->
              (let x679 = xs.(0) in let x680 = xs.(1) in let x682 = xs.(2) in
              match Jit.unify_sync v1 x679 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x680 k681 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x682 k683 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v1; k684; k685 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "if" 3 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x686 k687 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "if" [| v0; k688; ((pl_callable "if" [| v1; k689; k690 |]) :> plTerm); k691 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "if" 4 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c41_slow a0 a1 ctx cc alt | Ok ->
  p19_c41_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c41_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "or" [| v0; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "if" [| v0; k692; ((pl_callable "if" [| v1; k693; k694 |]) :> plTerm); k695 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c41_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c41_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 42:  equal(plus(V2,V1),V0):-plus(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c42 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c42_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: plus(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("plus", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "plus" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "plus" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c42_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c42_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c42_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "plus" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c42_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c42_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p3 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 43:  equal(power_eval(V2,V1),V0):-power_eval(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c43 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c43_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: power_eval(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("power_eval", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "power_eval" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c43_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c43_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c43_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "power_eval" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c43_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c43_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p8 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 44:  equal(prime(V0),and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0))))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c44 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c44_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: prime(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("prime", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "prime" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c44_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(not(zerop(V0)),and(not(equal(V0,add1(zero))),prime1(V0,decr(V0)))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x696, x699) ->
        (let st = match pl_deref x696 with
          | `Compound1 ("not", x697) ->
              (let st = match pl_deref x697 with
                | `Compound1 ("zerop", x698) ->
                    (match Jit.unify_sync v0 x698 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "zerop" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x699 with
          | `Compound2 ("and", x700, x707) ->
              (let st = match pl_deref x700 with
                | `Compound1 ("not", x701) ->
                    (let st = match pl_deref x701 with
                      | `Compound2 ("equal", x702, x703) ->
                          (match Jit.unify_sync v0 x702 with (Fail | Slow) as st -> st | Ok ->
                          match Jit.match_ground x703 k704 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k705 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "equal" 2 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "equal" [| v0; k706 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "not" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x707 with
                | `Compound2 ("prime1", x708, x709) ->
                    (match Jit.unify_sync v0 x708 with (Fail | Slow) as st -> st | Ok ->
                    let st = match pl_deref x709 with
                      | `Compound1 ("decr", x710) ->
                          (match Jit.unify_sync v0 x710 with (Fail | Slow) as st -> st | Ok ->
                          Ok)
                      | `V _ as v ->
                          Jit.bind_checked (v :> plTerm) ((pl_callable "decr" [| v0 |]) :> plTerm)
                      | t -> Jit.compound_mismatch t "decr" 1 in
                    match st with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm)
                | t -> Jit.compound_mismatch t "prime1" 2 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k711 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "and" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k712 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c44_slow a0 a1 ctx cc alt | Ok ->
  p19_c44_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c44_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "zerop" [| v0 |]) :> plTerm) |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "not" [| ((pl_callable "equal" [| v0; k713 |]) :> plTerm) |]) :> plTerm); ((pl_callable "prime1" [| v0; ((pl_callable "decr" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c44_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c44_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 45:  equal(prime_list(append(V1,V0)),and(prime_list(V1),prime_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c45 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c45_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: prime_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("prime_list", x714) ->
        (let st, v1, v0 = match pl_deref x714 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "prime_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c45_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: and(prime_list(V1),prime_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("and", x715, x717) ->
        (let st = match pl_deref x715 with
          | `Compound1 ("prime_list", x716) ->
              (match Jit.unify_sync v1 x716 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x717 with
          | `Compound1 ("prime_list", x718) ->
              (match Jit.unify_sync v0 x718 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "prime_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "prime_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "and" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c45_slow a0 a1 ctx cc alt | Ok ->
  p19_c45_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c45_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "prime_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "and" [| ((pl_callable "prime_list" [| v1 |]) :> plTerm); ((pl_callable "prime_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c45_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c45_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 46:  equal(quotient(V2,V1),V0):-quotient(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c46 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c46_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: quotient(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("quotient", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "quotient" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "quotient" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c46_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c46_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c46_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "quotient" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c46_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c46_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p6 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 47:  equal(remainder(V2,V1),V0):-remainder(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c47 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c47_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: remainder(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("remainder", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "remainder" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "remainder" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c47_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c47_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c47_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "remainder" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c47_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c47_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p13 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 48:  equal(reverse_(V0),reverse_loop(V0,[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c48 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c48_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse_(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("reverse_", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "reverse_" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c48_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: reverse_loop(V0,[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("reverse_loop", x719, x720) ->
        (match Jit.unify_sync v0 x719 with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x720 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "reverse_loop" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c48_slow a0 a1 ctx cc alt | Ok ->
  p19_c48_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c48_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "reverse_loop" [| v0; Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c48_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c48_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 49:  equal(reverse(append(V0,V1)),append(reverse(V1),reverse(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c49 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c49_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse(append(V0,V1)) *)
  let st, v0, v1 = match pl_deref a0 with
    | `Compound1 ("reverse", x721) ->
        (let st, v0, v1 = match pl_deref x721 with
          | `Compound2 ("append", v0, v1) ->
              (Ok, v0, v1)
          | `V _ as v ->
              let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v0; v1 |]) :> plTerm); (Ok, v0, v1)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v0, v1))
    | `V _ as v ->
        let v0 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm); (Ok, v0, v1)
    | t -> (Jit.compound_mismatch t "reverse" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c49_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: append(reverse(V1),reverse(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("append", x722, x724) ->
        (let st = match pl_deref x722 with
          | `Compound1 ("reverse", x723) ->
              (match Jit.unify_sync v1 x723 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x724 with
          | `Compound1 ("reverse", x725) ->
              (match Jit.unify_sync v0 x725 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "reverse" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "reverse" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "append" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c49_slow a0 a1 ctx cc alt | Ok ->
  p19_c49_body v0 v1 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c49_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse" [| ((pl_callable "append" [| v0; v1 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "append" [| ((pl_callable "reverse" [| v1 |]) :> plTerm); ((pl_callable "reverse" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c49_body v0 v1 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c49_body v0 v1 (ctx:pl_context) cc alt =
  cc alt

(* clause 50:  equal(reverse_loop(V2,V1),V0):-reverse_loop(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c50 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c50_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: reverse_loop(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("reverse_loop", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "reverse_loop" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c50_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c50_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c50_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "reverse_loop" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c50_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c50_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p24 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 51:  equal(samefringe(V1,V0),equal(flatten(V1),flatten(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c51 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c51_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: samefringe(V1,V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("samefringe", v1, v0) ->
        (Ok, v1, v0)
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "samefringe" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c51_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: equal(flatten(V1),flatten(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("equal", x726, x728) ->
        (let st = match pl_deref x726 with
          | `Compound1 ("flatten", x727) ->
              (match Jit.unify_sync v1 x727 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x728 with
          | `Compound1 ("flatten", x729) ->
              (match Jit.unify_sync v0 x729 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "flatten" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "flatten" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "equal" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c51_slow a0 a1 ctx cc alt | Ok ->
  p19_c51_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c51_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "samefringe" [| v1; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "equal" [| ((pl_callable "flatten" [| v1 |]) :> plTerm); ((pl_callable "flatten" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c51_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c51_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 52:  equal(sigma(zero,V0),quotient(times(V0,add1(V0)),2)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c52 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c52_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sigma(zero,V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound2 ("sigma", x730, v0) ->
        (match Jit.match_atomic x730 k731 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sigma" [| k732; v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "sigma" 2, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c52_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: quotient(times(V0,add1(V0)),2) *)
  let st = match pl_deref a1 with
    | `Compound2 ("quotient", x733, x737) ->
        (let st = match pl_deref x733 with
          | `Compound2 ("times", x734, x735) ->
              (match Jit.unify_sync v0 x734 with (Fail | Slow) as st -> st | Ok ->
              let st = match pl_deref x735 with
                | `Compound1 ("add1", x736) ->
                    (match Jit.unify_sync v0 x736 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "add1" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "add1" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x737 k738 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k739 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "quotient" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c52_slow a0 a1 ctx cc alt | Ok ->
  p19_c52_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c52_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sigma" [| k740; v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "quotient" [| ((pl_callable "times" [| v0; ((pl_callable "add1" [| v0 |]) :> plTerm) |]) :> plTerm); k741 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c52_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c52_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 53:  equal(sort2(delete(V1,V0)),delete(V1,sort2(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c53 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c53_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: sort2(delete(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("sort2", x742) ->
        (let st, v1, v0 = match pl_deref x742 with
          | `Compound2 ("delete", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "delete" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "delete" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "sort2" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c53_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: delete(V1,sort2(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("delete", x743, x744) ->
        (match Jit.unify_sync v1 x743 with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x744 with
          | `Compound1 ("sort2", x745) ->
              (match Jit.unify_sync v0 x745 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "sort2" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "sort2" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "delete" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c53_slow a0 a1 ctx cc alt | Ok ->
  p19_c53_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c53_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "sort2" [| ((pl_callable "delete" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "delete" [| v1; ((pl_callable "sort2" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c53_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c53_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 54:  equal(tautology_checker(V0),tautologyp(normalize(V0),[])). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c54 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c54_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: tautology_checker(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("tautology_checker", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "tautology_checker" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "tautology_checker" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c54_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: tautologyp(normalize(V0),[]) *)
  let st = match pl_deref a1 with
    | `Compound2 ("tautologyp", x746, x748) ->
        (let st = match pl_deref x746 with
          | `Compound1 ("normalize", x747) ->
              (match Jit.unify_sync v0 x747 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "normalize" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "normalize" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        match Jit.match_atomic x748 Jit.nil with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm)
    | t -> Jit.compound_mismatch t "tautologyp" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c54_slow a0 a1 ctx cc alt | Ok ->
  p19_c54_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c54_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "tautology_checker" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "tautologyp" [| ((pl_callable "normalize" [| v0 |]) :> plTerm); Jit.nil |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c54_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c54_body v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 55:  equal(times(V2,V1),V0):-times(V2,V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c55 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c55_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times(V2,V1) *)
  let st, v2, v1 = match pl_deref a0 with
    | `Compound2 ("times", v2, v1) ->
        (Ok, v2, v1)
    | `V _ as v ->
        let v2 = plFreshVar () and v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times" [| v2; v1 |]) :> plTerm); (Ok, v2, v1)
    | t -> (Jit.compound_mismatch t "times" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c55_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p19_c55_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c55_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times" [| v2; v1 |]) :> plTerm) (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p19_c55_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c55_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p22 (v2) (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)

(* clause 56:  equal(times_list(append(V1,V0)),times(times_list(V1),times_list(V0))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c56 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c56_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: times_list(append(V1,V0)) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound1 ("times_list", x749) ->
        (let st, v1, v0 = match pl_deref x749 with
          | `Compound2 ("append", v1, v0) ->
              (Ok, v1, v0)
          | `V _ as v ->
              let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "append" [| v1; v0 |]) :> plTerm); (Ok, v1, v0)
          | t -> (Jit.compound_mismatch t "append" 2, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "times_list" 1, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c56_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: times(times_list(V1),times_list(V0)) *)
  let st = match pl_deref a1 with
    | `Compound2 ("times", x750, x752) ->
        (let st = match pl_deref x750 with
          | `Compound1 ("times_list", x751) ->
              (match Jit.unify_sync v1 x751 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v1 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x752 with
          | `Compound1 ("times_list", x753) ->
              (match Jit.unify_sync v0 x753 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "times_list" [| v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "times_list" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "times" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c56_slow a0 a1 ctx cc alt | Ok ->
  p19_c56_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c56_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "times_list" [| ((pl_callable "append" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "times" [| ((pl_callable "times_list" [| v1 |]) :> plTerm); ((pl_callable "times_list" [| v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c56_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c56_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 57:  equal(value(normalize(V1),V0),value(V1,V0)). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c57 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c57_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: value(normalize(V1),V0) *)
  let st, v1, v0 = match pl_deref a0 with
    | `Compound2 ("value", x754, v0) ->
        (let st, v1 = match pl_deref x754 with
          | `Compound1 ("normalize", v1) ->
              (Ok, v1)
          | `V _ as v ->
              let v1 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "normalize" [| v1 |]) :> plTerm); (Ok, v1)
          | t -> (Jit.compound_mismatch t "normalize" 1, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm); (Ok, v1, v0)
    | t -> (Jit.compound_mismatch t "value" 2, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c57_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: value(V1,V0) *)
  let st = match pl_deref a1 with
    | `Compound2 ("value", x755, x756) ->
        (match Jit.unify_sync v1 x755 with (Fail | Slow) as st -> st | Ok ->
        match Jit.unify_sync v0 x756 with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "value" [| v1; v0 |]) :> plTerm)
    | t -> Jit.compound_mismatch t "value" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c57_slow a0 a1 ctx cc alt | Ok ->
  p19_c57_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c57_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "value" [| ((pl_callable "normalize" [| v1 |]) :> plTerm); v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "value" [| v1; v0 |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c57_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c57_body v1 v0 (ctx:pl_context) cc alt =
  cc alt

(* clause 58:  equal(zerop(V0),or(equal(V0,zero),not(numberp(V0)))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p19_c58 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p19_c58_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: zerop(V0) *)
  let st, v0 = match pl_deref a0 with
    | `Compound1 ("zerop", v0) ->
        (Ok, v0)
    | `V _ as v ->
        let v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "zerop" [| v0 |]) :> plTerm); (Ok, v0)
    | t -> (Jit.compound_mismatch t "zerop" 1, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p19_c58_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: or(equal(V0,zero),not(numberp(V0))) *)
  let st = match pl_deref a1 with
    | `Compound2 ("or", x757, x762) ->
        (let st = match pl_deref x757 with
          | `Compound2 ("equal", x758, x759) ->
              (match Jit.unify_sync v0 x758 with (Fail | Slow) as st -> st | Ok ->
              match Jit.match_atomic x759 k760 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "equal" [| v0; k761 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "equal" 2 in
        match st with (Fail | Slow) as st -> st | Ok ->
        let st = match pl_deref x762 with
          | `Compound1 ("not", x763) ->
              (let st = match pl_deref x763 with
                | `Compound1 ("numberp", x764) ->
                    (match Jit.unify_sync v0 x764 with (Fail | Slow) as st -> st | Ok ->
                    Ok)
                | `V _ as v ->
                    Jit.bind_checked (v :> plTerm) ((pl_callable "numberp" [| v0 |]) :> plTerm)
                | t -> Jit.compound_mismatch t "numberp" 1 in
              match st with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm)
          | t -> Jit.compound_mismatch t "not" 1 in
        match st with (Fail | Slow) as st -> st | Ok ->
        Ok)
    | `V _ as v ->
        Jit.bind_checked (v :> plTerm) ((pl_callable "or" [| ((pl_callable "equal" [| v0; k765 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm)
    | t -> Jit.compound_mismatch t "or" 2 in
  match st with
  | Fail -> plFail alt | Slow -> p19_c58_slow a0 a1 ctx cc alt | Ok ->
  p19_c58_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p19_c58_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "zerop" [| v0 |]) :> plTerm) (fun alt -> Jit.unify a1 ((pl_callable "or" [| ((pl_callable "equal" [| v0; k766 |]) :> plTerm); ((pl_callable "not" [| ((pl_callable "numberp" [| v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p19_c58_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p19_c58_body v0 (ctx:pl_context) cc alt =
  cc alt


(* ==========================================================================
   user:rewrite_args/3

   %% clause 0:  rewrite_args(0,V0,V1):-!.
   %% clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p0 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt)
  | `Int z -> if Z.equal z k11 then p0_c0 a0 a1 a2 ctx cc (plPushAlt (fun alt -> p0_c1 a0 a1 a2 ctx cc alt) alt) else p0_c1 a0 a1 a2 ctx cc alt
  | _ -> p0_c1 a0 a1 a2 ctx cc alt

(* clause 0:  rewrite_args(0,V0,V1):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: 0 *)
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
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  rewrite_args(V0,V1,V2):-arg(V0,V1,V5),arg(V0,V2,V4),rewrite(V5,V4),V3isV0-1,rewrite_args(V3,V1,V2). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p0_c1 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p0_c1_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p0_c1_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p0_c1_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p0_c1_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p0_c1_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk10 = (fun alt ->
      (let kk8 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v5) (v4) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk4 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) in (match (try Some (Z.sub (Jit.int_of v0) k7) with Jit.Not_int -> None) with
 | Some z -> if pl_unify v3 (plIntTerm_of_z z) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt
 | None -> let[@inline never] general () = (let n = (let n1 = (BasicArithmetic.num ~me:Jit.me_is v0) in let n2 = k6 in o5 ~me:Jit.me_is n1 n2) in if pl_unify v3 (n :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk4 alt | _ -> flush_wakeups kk4 alt) else plFail alt) in general ()))) alt) alt else plFail alt)) in (if s9 [| v0; v2; v4 |] ctx alt then (match !pending_wakeups with [] -> kk8 alt | _ -> flush_wakeups kk8 alt) else plFail alt))) in (if s9 [| v0; v1; v5 |] ctx alt then (match !pending_wakeups with [] -> kk10 alt | _ -> flush_wakeups kk10 alt) else plFail alt))

(* ==========================================================================
   user:rewrite/2

   %% clause 0:  rewrite(V0,V0):-atomic(V0),!.
   %% clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
and p9 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p9_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p9_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  rewrite(V0,V0):-atomic(V0),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V0 *)
  match Jit.unify_sync v0 a1 with
  | Fail -> plFail alt | Slow -> p9_c0_slow a0 a1 ctx cc alt | Ok ->
  p9_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c0_body v0 (ctx:pl_context) cc alt =
  (let kk144 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (if s145 [| v0 |] ctx alt then (match !pending_wakeups with [] -> kk144 alt | _ -> flush_wakeups kk144 alt) else plFail alt))

(* clause 1:  rewrite(V1,V0):-functor(V1,V5,V4),functor(V2,V5,V4),rewrite_args(V4,V1,V2),(equal(V2,V3),rewrite(V3,V0);V0=V2),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p9_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p9_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p9_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p9_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p9_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p9_c1_body v1 v0 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v2 = plFreshVar () in let v4 = plFreshVar () in let v5 = plFreshVar () in 
  (let kk149 = (fun alt ->
      (let kk147 = (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p0 (v4) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (let kk146 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt = plPushAlt (fun alt -> (if pl_unify v0 v2 ctx alt then (match !pending_wakeups with [] -> kk146 alt | _ -> flush_wakeups kk146 alt) else plFail alt)) alt in (if not !limits_active || limits_check (ctx.depth + 1) then p19 (v2) (v3) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v3) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk146 alt) alt else plFail alt)) alt) alt else plFail alt)))) alt) alt else plFail alt)) in (if s148 [| v2; v5; v4 |] ctx alt then (match !pending_wakeups with [] -> kk147 alt | _ -> flush_wakeups kk147 alt) else plFail alt))) in (if s148 [| v1; v5; v4 |] ctx alt then (match !pending_wakeups with [] -> kk149 alt | _ -> flush_wakeups kk149 alt) else plFail alt))


(* ==========================================================================
   user:boyer_member/2

   %% clause 0:  boyer_member(V1,[V1|V0]):-!.
   %% clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p14 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p14_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p14_c1 a0 a1 ctx cc alt) alt)

(* clause 0:  boyer_member(V1,[V1|V0]):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: [V1|V0] *)
  let st, v0 = match pl_deref a1 with
    | #is_CONS as c ->
        (let h192 = head_of_CONS c and v0 = tail_of_CONS c in
        match Jit.unify_sync v1 h192 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
        (Ok, v0))
    | `V _ as v ->
        let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) (Jit.cons v1 v0), v0)
    | `AV _ | `Mut _ -> (Slow, Jit.nil)
    | _ -> (Fail, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p14_c0_slow a0 a1 ctx cc alt | Ok ->
  p14_c0_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c0_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c0_body v1 v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  boyer_member(V2,[V1|V0]):-boyer_member(V2,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p14_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p14_c1_slow a0 a1 ctx cc alt | [] ->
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
  | Fail -> plFail alt | Slow -> p14_c1_slow a0 a1 ctx cc alt | Ok ->
  p14_c1_body v2 v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p14_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v2 = plFreshVar () in let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v2 (fun alt -> Jit.unify a1 (Jit.cons v1 v0) (fun alt -> flush_wakeups (fun alt -> p14_c1_body v2 v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p14_c1_body v2 v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v2) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:truep/2

   %% clause 0:  truep(t,V0):-!.
   %% clause 1:  truep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p23 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "t" -> p23_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p23_c1 a0 a1 ctx cc alt) alt) | _ -> p23_c1 a0 a1 ctx cc alt)
  | _ -> p23_c1 a0 a1 ctx cc alt

(* clause 0:  truep(t,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: t *)
  match Jit.match_atomic a0 k830 with
  | Fail -> plFail alt | Slow -> p23_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k831 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  truep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p23_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p23_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p23_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p23_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p23_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p23_c1_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:falsep/2

   %% clause 0:  falsep(f,V0):-!.
   %% clause 1:  falsep(V1,V0):-boyer_member(V1,V0).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p7 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt)
  | `Atom s -> (match s with "f" -> p7_c0 a0 a1 ctx cc (plPushAlt (fun alt -> p7_c1 a0 a1 ctx cc alt) alt) | _ -> p7_c1 a0 a1 ctx cc alt)
  | _ -> p7_c1 a0 a1 ctx cc alt

(* clause 0:  falsep(f,V0):-!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c0 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c0_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: f *)
  match Jit.match_atomic a0 k119 with
  | Fail -> plFail alt | Slow -> p7_c0_slow a0 a1 ctx cc alt | Ok ->
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c0_slow a0 a1 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 k120 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c0_body v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c0_body v0 (ctx:pl_context) cc alt =
  (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))

(* clause 1:  falsep(V1,V0):-boyer_member(V1,V0). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p7_c1 a0 a1 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p7_c1_slow a0 a1 ctx cc alt | [] ->
  (* arg 1: V1 *)
  let v1 = a0 in
  (* arg 2: V0 *)
  let v0 = a1 in
  p7_c1_body v1 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p7_c1_slow a0 a1 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 v1 (fun alt -> Jit.unify a1 v0 (fun alt -> flush_wakeups (fun alt -> p7_c1_body v1 v0 ctx cc alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p7_c1_body v1 v0 (ctx:pl_context) cc alt =
  (if not !limits_active || limits_check (ctx.depth + 1) then p14 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)


(* ==========================================================================
   user:tautology/3

   %% clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!.
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p15 a0 a1 a2 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p15_c0 a0 a1 a2 ctx cc alt

(* clause 0:  tautology(V0,V1,V2):-(truep(V0,V1)->true;falsep(V0,V2)->fail;V0=if(V4,V5,V3)->(truep(V4,V1)->tautology(V5,V1,V2);falsep(V4,V2)->tautology(V3,V1,V2);tautology(V5,[V4|V1],V2),tautology(V3,V1,[V4|V2]))),!. *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p15_c0 a0 a1 a2 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p15_c0_slow a0 a1 a2 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  (* arg 2: V1 *)
  let v1 = a1 in
  (* arg 3: V2 *)
  let v2 = a2 in
  p15_c0_body v0 v1 v2 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p15_c0_slow a0 a1 a2 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in let v1 = plFreshVar () in let v2 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> Jit.unify a1 v1 (fun alt -> Jit.unify a2 v2 (fun alt -> flush_wakeups (fun alt -> p15_c0_body v0 v1 v2 ctx cc alt) alt) alt) alt) alt
(* body (head variables bound by either path) *)
and p15_c0_body v0 v1 v2 (ctx:pl_context) cc alt =
  let v3 = plFreshVar () in let v5 = plFreshVar () in let v4 = plFreshVar () in 
  (let kk194 = (fun alt ->
      (let cp = ctx.cut_parent in if cp == alt then cc alt else raise (CutTo (cp.depth, cc, cp)))) in (let alt193 = alt in let alt = plPushAlt (fun alt -> (let alt195 = alt in let alt = plPushAlt (fun alt -> (let alt196 = alt in (let kk199 = (fun _ -> scc_prune alt196; let alt = alt196 in (let alt197 = alt in let alt = plPushAlt (fun alt -> (let alt198 = alt in let alt = plPushAlt (fun alt -> (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) ((Jit.cons v4 v1)) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) ((Jit.cons v4 v2)) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk194 alt) alt else plFail alt)) alt) alt else plFail alt)) alt198 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v4) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt198; let alt = alt198 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v3) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk194 alt) alt else plFail alt)) alt) alt else plFail alt))) alt197 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v4) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt197; let alt = alt197 in (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v5) (v1) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups kk194 alt) alt else plFail alt)) alt) alt else plFail alt))) in (if pl_unify v0 ((pl_callable "if" [| v4; v5; v3 |]) :> plTerm) ctx alt then (match !pending_wakeups with [] -> kk199 alt | _ -> flush_wakeups kk199 alt) else plFail alt)))) alt195 in (if not !limits_active || limits_check (ctx.depth + 1) then p7 (v0) (v2) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt195; let alt = alt195 in plFail alt) alt) alt else plFail alt))) alt193 in (if not !limits_active || limits_check (ctx.depth + 1) then p23 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun _ -> scc_prune alt193; let alt = alt193 in kk194 alt) alt) alt else plFail alt)))


(* ==========================================================================
   user:tautology/1

   %% clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p4 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p4_c0 a0 ctx cc alt

(* clause 0:  tautology(V0):-rewrite(V0,V1),tautology(V1,[],[]). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p4_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p4_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: V0 *)
  let v0 = a0 in
  p4_c0_body v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p4_c0_slow a0 (ctx:pl_context) cc alt =
  let v0 = plFreshVar () in 
  Jit.unify a0 v0 (fun alt -> flush_wakeups (fun alt -> p4_c0_body v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p4_c0_body v0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in 
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v0) (v1) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v1) (Jit.nil) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:benchmark/2

   %% clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p11 a0 a1 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | _ -> p11_c0 a0 a1 ctx cc alt

(* clause 0:  benchmark(V1,V0):-rewrite(V1,V0),tautology(V0,[],[]). *)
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
  (if not !limits_active || limits_check (ctx.depth + 1) then p9 (v1) (v0) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } (fun alt -> flush_wakeups (fun alt ->
      (if not !limits_active || limits_check (ctx.depth + 1) then p15 (v0) (Jit.nil) (Jit.nil) { source_module = m3; cut_parent = alt; depth = ctx.depth + 1 } cc alt else plFail alt)) alt) alt else plFail alt)


(* ==========================================================================
   user:data/1

   %% clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))).
   ========================================================================== *)
(* entry: first-argument indexing, then the candidate clauses in order *)
let rec p21 a0 (ctx:pl_context) cc alt =
  match pl_deref a0 with
  | #is_var -> p21_c0 a0 ctx cc alt
  | #is_compound as c -> (match functor_and_arity_of_callable (c :> is_callable) with ("implies", 2) -> p21_c0 a0 ctx cc alt | _ -> plFail alt)
  | _ -> plFail alt

(* clause 0:  data(implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0))):-V1=f(plus(plus(a,b),plus(c,zero))),V4=f(times(times(a,b),plus(c,d))),V3=f(reverse(append(append(a,b),[]))),V2=equal(plus(a,b),boyer_difference(x,y)),V0=lessp(remainder(a,b),boyer_member(a,length(b))). *)
(* fast path: synchronous head unification; on Slow redo the head generically *)
and p21_c0 a0 (ctx:pl_context) cc alt =
  match !pending_wakeups with _ :: _ -> p21_c0_slow a0 ctx cc alt | [] ->
  (* arg 1: implies(and(implies(V1,V4),and(implies(V4,V3),and(implies(V3,V2),implies(V2,V0)))),implies(V1,V0)) *)
  let st, v1, v4, v3, v2, v0 = match pl_deref a0 with
    | `Compound2 ("implies", x792, x802) ->
        (let st, v1, v4, v3, v2, v0 = match pl_deref x792 with
          | `Compound2 ("and", x793, x794) ->
              (let st, v1, v4 = match pl_deref x793 with
                | `Compound2 ("implies", v1, v4) ->
                    (Ok, v1, v4)
                | `V _ as v ->
                    let v1 = plFreshVar () and v4 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| v1; v4 |]) :> plTerm); (Ok, v1, v4)
                | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              let st, v3, v2, v0 = match pl_deref x794 with
                | `Compound2 ("and", x795, x797) ->
                    (let st, v3 = match pl_deref x795 with
                      | `Compound2 ("implies", x796, v3) ->
                          (match Jit.unify_sync v4 x796 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                          (Ok, v3))
                      | `V _ as v ->
                          let v3 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v4; v3 |]) :> plTerm), v3)
                      | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    let st, v2, v0 = match pl_deref x797 with
                      | `Compound2 ("and", x798, x800) ->
                          (let st, v2 = match pl_deref x798 with
                            | `Compound2 ("implies", x799, v2) ->
                                (match Jit.unify_sync v3 x799 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v2))
                            | `V _ as v ->
                                let v2 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v3; v2 |]) :> plTerm), v2)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          let st, v0 = match pl_deref x800 with
                            | `Compound2 ("implies", x801, v0) ->
                                (match Jit.unify_sync v2 x801 with (Fail | Slow) as st -> (st, Jit.nil) | Ok ->
                                (Ok, v0))
                            | `V _ as v ->
                                let v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v2; v0 |]) :> plTerm), v0)
                            | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil) in
                          match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil) | Ok ->
                          (Ok, v2, v0))
                      | `V _ as v ->
                          let v2 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm), v2, v0)
                      | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil) in
                    match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil) | Ok ->
                    (Ok, v3, v2, v0))
                | `V _ as v ->
                    let v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in (Jit.bind_checked (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm), v3, v2, v0)
                | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil) in
              match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
              (Ok, v1, v4, v3, v2, v0))
          | `V _ as v ->
              let v1 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
          | t -> (Jit.compound_mismatch t "and" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        let st = match pl_deref x802 with
          | `Compound2 ("implies", x803, x804) ->
              (match Jit.unify_sync v1 x803 with (Fail | Slow) as st -> st | Ok ->
              match Jit.unify_sync v0 x804 with (Fail | Slow) as st -> st | Ok ->
              Ok)
          | `V _ as v ->
              Jit.bind_checked (v :> plTerm) ((pl_callable "implies" [| v1; v0 |]) :> plTerm)
          | t -> Jit.compound_mismatch t "implies" 2 in
        match st with (Fail | Slow) as st -> (st, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) | Ok ->
        (Ok, v1, v4, v3, v2, v0))
    | `V _ as v ->
        let v1 = plFreshVar () and v4 = plFreshVar () and v3 = plFreshVar () and v2 = plFreshVar () and v0 = plFreshVar () in Jit.bind_plain (v :> plTerm) ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm); (Ok, v1, v4, v3, v2, v0)
    | t -> (Jit.compound_mismatch t "implies" 2, Jit.nil, Jit.nil, Jit.nil, Jit.nil, Jit.nil) in
  match st with
  | Fail -> plFail alt | Slow -> p21_c0_slow a0 ctx cc alt | Ok ->
  p21_c0_body v1 v4 v3 v2 v0 ctx cc alt
(* slow path: generic CPS head unification (attvars, occurs check, ...) *)
and p21_c0_slow a0 (ctx:pl_context) cc alt =
  let v1 = plFreshVar () in let v4 = plFreshVar () in let v3 = plFreshVar () in let v2 = plFreshVar () in let v0 = plFreshVar () in 
  Jit.unify a0 ((pl_callable "implies" [| ((pl_callable "and" [| ((pl_callable "implies" [| v1; v4 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v4; v3 |]) :> plTerm); ((pl_callable "and" [| ((pl_callable "implies" [| v3; v2 |]) :> plTerm); ((pl_callable "implies" [| v2; v0 |]) :> plTerm) |]) :> plTerm) |]) :> plTerm) |]) :> plTerm); ((pl_callable "implies" [| v1; v0 |]) :> plTerm) |]) :> plTerm) (fun alt -> flush_wakeups (fun alt -> p21_c0_body v1 v4 v3 v2 v0 ctx cc alt) alt) alt
(* body (head variables bound by either path) *)
and p21_c0_body v1 v4 v3 v2 v0 (ctx:pl_context) cc alt =
  (let kk791 = (fun alt ->
      (let kk789 = (fun alt ->
      (let kk787 = (fun alt ->
      (let kk785 = (fun alt ->
      (if pl_unify v0 k783 ctx alt then cc alt else plFail alt)) in (if pl_unify v2 k784 ctx alt then (match !pending_wakeups with [] -> kk785 alt | _ -> flush_wakeups kk785 alt) else plFail alt))) in (if pl_unify v3 k786 ctx alt then (match !pending_wakeups with [] -> kk787 alt | _ -> flush_wakeups kk787 alt) else plFail alt))) in (if pl_unify v4 k788 ctx alt then (match !pending_wakeups with [] -> kk789 alt | _ -> flush_wakeups kk789 alt) else plFail alt))) in (if pl_unify v1 k790 ctx alt then (match !pending_wakeups with [] -> kk791 alt | _ -> flush_wakeups kk791 alt) else plFail alt))

let () = Jit.register "ed2d5152e11a74257139b5b7b1444fe3" (fun () ->
  let batch = "ed2d5152e11a74257139b5b7b1444fe3" in
  Jit.install batch "user" "rewrite_args" 3 (fun args ctx cc alt -> p0 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "lessp" 3 (fun args ctx cc alt -> p1 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "exp" 3 (fun args ctx cc alt -> p2 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "plus" 3 (fun args ctx cc alt -> p3 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "tautology" 1 (fun args ctx cc alt -> p4 args.(0) ctx cc alt);
  Jit.install batch "user" "myboyer_member" 3 (fun args ctx cc alt -> p5 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "quotient" 3 (fun args ctx cc alt -> p6 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "falsep" 2 (fun args ctx cc alt -> p7 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "power_eval" 3 (fun args ctx cc alt -> p8 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "rewrite" 2 (fun args ctx cc alt -> p9 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "mylength" 2 (fun args ctx cc alt -> p10 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "benchmark" 2 (fun args ctx cc alt -> p11 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "nth" 3 (fun args ctx cc alt -> p12 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "remainder" 3 (fun args ctx cc alt -> p13 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "boyer_member" 2 (fun args ctx cc alt -> p14 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "tautology" 3 (fun args ctx cc alt -> p15 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "eq" 3 (fun args ctx cc alt -> p16 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "gcd" 3 (fun args ctx cc alt -> p17 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "meaning" 3 (fun args ctx cc alt -> p18 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "equal" 2 (fun args ctx cc alt -> p19 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "boyer_difference" 3 (fun args ctx cc alt -> p20 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "data" 1 (fun args ctx cc alt -> p21 args.(0) ctx cc alt);
  Jit.install batch "user" "times" 3 (fun args ctx cc alt -> p22 args.(0) args.(1) args.(2) ctx cc alt);
  Jit.install batch "user" "truep" 2 (fun args ctx cc alt -> p23 args.(0) args.(1) ctx cc alt);
  Jit.install batch "user" "reverse_loop" 3 (fun args ctx cc alt -> p24 args.(0) args.(1) args.(2) ctx cc alt);
  ())
