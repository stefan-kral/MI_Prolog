(* Minimaler REPL mit linenoise: History, Completion, Hints *)

let history_file = ".repl_history"

let keywords =
  [ "halt."; "listing."; "consult("; "assert("; "retract(";
    "write("; "nl."; "true."; "fail." ]

(* Tab-Completion: alle Keywords, die mit der Eingabe beginnen *)
let completion line comps =
  List.iter
    (fun kw ->
       if String.starts_with ~prefix:line kw then
         LNoise.add_completion comps kw)
    keywords

(* Hint rechts neben dem Cursor (grau/farbig, nicht editierbar).
   Rückgabe: Some (text, farbe, fett) *)
let hints line =
  match line with
  | "consult(" -> Some ("'datei.pl').", LNoise.Yellow, false)
  | "write("   -> Some ("Term).", LNoise.Cyan, false)
  | _ -> None

let rec loop () =
  match LNoise.linenoise "?- " with
  | None -> print_endline "\nbye."           (* Ctrl-D / EOF *)
  | Some "" -> loop ()
  | Some "halt." -> print_endline "bye."
  | Some line ->
      ignore (LNoise.history_add line);
      ignore (LNoise.history_save ~filename:history_file);
      Printf.printf "Eingabe: %S\n%!" line;
      loop ()

let () =
  LNoise.set_multiline false; (*  true; *)
  LNoise.catch_break true;                   (* Ctrl-C -> Sys.Break *)
  ignore (LNoise.history_set ~max_length:500);
  ignore (LNoise.history_load ~filename:history_file);
  LNoise.set_completion_callback completion;
  LNoise.set_hints_callback hints;
  try loop ()
  with Sys.Break -> print_endline "\n[interrupted]"
