(* a module of its own: the JIT's plugins can be loaded only when MI_Pl has
   been initialized, so main must not be called from within MI_Pl *)
MI_Pl.main ();;
