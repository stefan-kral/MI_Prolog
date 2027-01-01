#define _GNU_SOURCE         /* See feature_test_macros(7) */
#include <string.h>

#define CAML_NAME_SPACE
#ifndef CAML_INTERNALS
#define CAML_INTERNALS      /* struct channel of caml/io.h */
#endif
#include "caml/mlvalues.h"
#include "caml/fail.h"
#include "caml/alloc.h"

#include "caml/signals.h"
#include "caml/memory.h"
#include "caml/io.h"


//////////////////////////////////////////////////////////////////////////////
// cause havoc by forcing a C stack overflow
//////////////////////////////////////////////////////////////////////////////

CAMLprim value mi__cause_c_stack_overflow(value v) {
  return (mi__cause_c_stack_overflow(v) + mi__cause_c_stack_overflow(v+1));
}


//////////////////////////////////////////////////////////////////////////////
// non-interruptible unmarking functions
//////////////////////////////////////////////////////////////////////////////

CAMLprim value mi__plTermList_unmark(value v) {
  while (Is_block(v)) {
    value t = Field(v,0);
    Field(t,0) &= (1UL<<31)-1;
    v = Field(v,1);
  }
  return Val_unit;
}

CAMLprim value mi__plTermArray_unmark(value v_arr, value v_len) {
  const long len = Long_val(v_len);

  for (long i = 0; i < len; i++) {
    value t = Field(v_arr,i);
    Field(t,0) &= (1UL<<31)-1;
  }
  
  return Val_unit;
}

CAMLprim value mi__pairPlTermAnyArray_unmark(value v_arr, value v_len) {
  const long len = Long_val(v_len);

  for (long i = 0; i < len; i++) {
    value t = Field(v_arr,i);
    Field(Field(t,0),0) &= (1UL<<31)-1;
  }
  
  return Val_unit;
}


//////////////////////////////////////////////////////////////////////////////
// occurs check: does the unbound variable e occur in term t?  0: no, 1: yes,
// 2: don't know, more than b compound terms, arguments of CompoundN and list
// elements (or too many levels) seen: a big or cyclic term, or one with much
// sharing.  The caller then decides with a walk that
// marks what it has seen.  No allocation, no recursion, nothing is changed.
// The blocks are those of type plTerm (MI_Pl.mlp): a polymorphic variant
// [tag; argument], with a tuple as the argument of the compound ones.
//////////////////////////////////////////////////////////////////////////////

static value t_V, t_Atom, t_Int, t_AV, t_Cons, t_Pair, t_Compound1, t_Compound2, t_CompoundN, t_List;

CAMLprim value mi__occurs_init(value unit) {
  (void) unit;
  t_V         = caml_hash_variant("V");
  t_Atom      = caml_hash_variant("Atom");
  t_Int       = caml_hash_variant("Int");
  t_AV        = caml_hash_variant("AV");
  t_Cons      = caml_hash_variant("Cons");
  t_Pair      = caml_hash_variant("Pair");
  t_Compound1 = caml_hash_variant("Compound1");
  t_Compound2 = caml_hash_variant("Compound2");
  t_CompoundN = caml_hash_variant("CompoundN");
  t_List      = caml_hash_variant("List");
  return Val_unit;
}

#define FLD(x,i) (((const value *)(x))[i])
#define OCC_LEVELS 512

intnat mi__occurs(value e, value t, intnat b) {
  // what is left to do: n terms at p; n < 0: those of the OCaml list p
  struct { const value *p; long n; } todo[OCC_LEVELS];
  int sp = 0;
  const value *p = NULL, *q;
  long n = 0, m;
  value x = t, y, tag;

  for (;;) {
    if (Is_long(x)) goto next;
    if (x == e) return 1;
    tag = FLD(x,0);
    if (tag == t_V) {                             // `V id, or bound: `V term
      y = FLD(x,1);
      if (Is_long(y)) goto next;
      x = y; continue;
    }
    if (tag == t_Atom || tag == t_Int) goto next; // the common atomic ones first
    y = FLD(x,1);
    if      (tag == t_Compound2)                { q = &FLD(y,1); m = 2; }
    else if (tag == t_Cons || tag == t_Pair)    { q = &FLD(y,0); m = 2; }
    else if (tag == t_CompoundN)                { y = FLD(y,1); q = &FLD(y,0); m = Wosize_val(y); if (m > 8) b -= m; }
    else if (tag == t_Compound1)                { q = &FLD(y,1); m = 1; }
    else if (tag == t_List)                     { q = (const value *)y; m = -1; }   // x::xs
    else if (tag == t_AV) {                       // the record's first field: its value, if bound
      y = FLD(y,0);
      if (Is_long(y)) goto next;
      x = y; continue;
    }
    else goto next;                               // atomic
    if (--b < 0) return 2;
    if (n != 0) {
      if (sp == OCC_LEVELS) return 2;
      todo[sp].p = p; todo[sp].n = n; sp++;
    }
    p = q; n = m;
  next:
    while (n == 0) {
      if (sp == 0) return 0;
      sp--; p = todo[sp].p; n = todo[sp].n;
    }
    if (n > 0) { x = *p++; n--; }
    else {
      x = p[0];
      p = (const value *)p[1];
      if (Is_long((value)p)) n = 0;
      b--;
    }
  }
}

CAMLprim value mi__occurs_byte(value e, value t, value b) {
  return Val_long(mi__occurs(e, t, Long_val(b)));
}


//////////////////////////////////////////////////////////////////////////////
// substring search
//////////////////////////////////////////////////////////////////////////////

CAMLprim value caml__memmem(value v_haystack, value v_haystack_len,
			    value v_pos,
			    value v_needle, value v_needle_len) {
  const char *haystack     = String_val(v_haystack);
  const long  haystack_len = Long_val  (v_haystack_len);
  const long  pos          = Long_val  (v_pos);
  const char   *needle     = String_val(v_needle);
  const long    needle_len = Long_val  (v_needle_len);
  const char *searchresult = memmem(haystack + pos, haystack_len - pos, needle, needle_len);
  return Val_long(searchresult == NULL ? -1 : searchresult - haystack);
}

/* a string fills whole words; the bytes behind its end are 0 to 7 */
CAMLprim value mi__str_is_ascii(value v_str) {
  const uintnat *p = (const uintnat *) String_val(v_str);
  const uintnat *e = p + Wosize_val(v_str);
  const uintnat  h = (uintnat) 0x8080808080808080ULL;
  for (; e - p >= 8; p += 8)
    if ((p[0] | p[1] | p[2] | p[3] | p[4] | p[5] | p[6] | p[7]) & h) return Val_false;
  for (; p < e; p++) if (*p & h) return Val_false;
  return Val_true;
}

CAMLprim value caml__memneq(value v_str, value v_pos, value v_sub, value v_sub_len) {
  const char *str     = String_val(v_str);
  const long  pos     = Long_val  (v_pos);
  const char *sub     = String_val(v_sub);
  const long  sub_len = Long_val  (v_sub_len);
  return  Val_bool(0 != memcmp(str + pos, sub, sub_len));
}


//////////////////////////////////////////////////////////////////////////////
// CRC-32C (Castagnoli) support for X86_64 and ARM64
//////////////////////////////////////////////////////////////////////////////

#include <stdint.h>

#if defined(__SSE4_2__)
#  include <nmmintrin.h>
#elif defined(__ARM_FEATURE_CRC32)
#  include <arm_acle.h>
#endif

static inline uint32_t crc32c_u64(uint32_t crc, uint64_t value) {
#if defined(__SSE4_2__)
    return (uint32_t)_mm_crc32_u64((uint64_t)crc, value);
#elif defined(__ARM_FEATURE_CRC32)
    return __crc32cd(crc, value);
#else
#   error "No hardware CRC32C available"
#endif
}

CAMLprim value caml__acc_int_crc32c(value v_acc, value v_int) {
  return Val_long(crc32c_u64(Long_val(v_acc), Long_val(v_int)));
}
CAMLprim value caml__acc_string_crc32c(value v_acc,value v_str) {
  long *p = (long *)String_val(v_str);
  long  x =           Long_val(v_acc);

  for (long n = Wosize_val(v_str); n > 0; n--) {
    x = crc32c_u64(x, *p++);
  }
  return Val_long(x);
}

CAMLprim value caml__int_crc32c(value v_int) {
  return caml__acc_int_crc32c(0, v_int);
}
CAMLprim value caml__string_crc32c(value v_str) {
  return caml__acc_string_crc32c(0, v_str);
}

//////////////////////////////////////////////////////////////////////////////
// terminal width (columns) of stdout; 0 if stdout is not a tty / query fails
//////////////////////////////////////////////////////////////////////////////

#include <sys/ioctl.h>
#include <unistd.h>

CAMLprim value mi__terminal_width(value unit) {
  struct winsize ws;
  (void) unit;
  if (ioctl(STDOUT_FILENO, TIOCGWINSZ, &ws) == 0 && ws.ws_col > 0)
    return Val_long(ws.ws_col);
  return Val_long(0);
}

//


//////////////////////////////////////////////////////////////////////////////
// OCaml 5 deletion barrier for undoing a variable binding (see var_reset in
// MI_Pl.mlp): darken the old binding as caml_modify would.  OCaml checks
// first that neither the variable block nor the old value is in this
// domain's minor heap, using the bounds from mi__young_bounds.
//////////////////////////////////////////////////////////////////////////////

#define CAML_INTERNALS
#include "caml/version.h"
#if OCAML_VERSION_MAJOR >= 5
#include "caml/address_class.h"
#include "caml/domain_state.h"
#include "caml/major_gc.h"

CAMLprim value mi__darken(value old) {
  if (Is_block(old) && !Is_young(old)) caml_darken(Caml_state, old, 0);
  return Val_unit;
}

// this domain's minor heap as two OCaml ints whose tagged representation
// is start+1 and end+1: a block p is young iff start+1 < p < end+1
// (compared as ints).  Changes when the minor heap is resized.
CAMLprim value mi__young_bounds(value unit) {
  value r = caml_alloc_tuple(2);
  Field(r,0) = Val_long(((uintnat)Caml_state->young_start) >> 1);
  Field(r,1) = Val_long(((uintnat)Caml_state->young_end) >> 1);
  return r;
}
#else
// OCaml 4: one minor heap; caml_modify darkens only while marking
#include "caml/address_class.h"
#include "caml/major_gc.h"

CAMLprim value mi__darken(value old) {
  if (Is_block(old) && !Is_young(old) && caml_gc_phase == Phase_mark) caml_darken(old, NULL);
  return Val_unit;
}

CAMLprim value mi__young_bounds(value unit) {
  value r = caml_alloc_tuple(2);
  Field(r,0) = Val_long(((uintnat)Caml_state->young_start) >> 1);
  Field(r,1) = Val_long(((uintnat)Caml_state->young_end) >> 1);
  return r;
}
#endif

// mi__perf_cores (): the number of performance cores where the OS tells
// it (macOS on Apple Silicon: hw.perflevel0.physicalcpu), else -1.  Used
// for the default of the flag cpu_count: OCaml 5's minor GC stops all
// domains, so engines on the slower efficiency cores hold up the others.
#if defined(__APPLE__)
#include <sys/types.h>
#include <sys/sysctl.h>
#endif
CAMLprim value mi__perf_cores(value unit) {
  (void)unit;
#if defined(__APPLE__)
  int n = 0;
  size_t len = sizeof n;
  if (sysctlbyname("hw.perflevel0.physicalcpu", &n, &len, NULL, 0) == 0 && n > 0)
    return Val_int(n);
#endif
  return Val_int(-1);
}


//////////////////////////////////////////////////////////////////////////////
// the column of the cursor after some output (for format/2).  No allocation.
//////////////////////////////////////////////////////////////////////////////

// after the n bytes at s, if it was col before: as on a terminal (tab: to the
// next multiple of 8); an UTF-8 sequence counts as one character
static intnat column_after(const unsigned char *s, intnat n, intnat col) {
  intnat i = n;
  while (i > 0 && s[i-1] != '\n') i--;
  if (i > 0) col = 0;                                   // behind the last newline
  for (; i < n; i++) {
    const unsigned char c = s[i];
    if      (c >= 0x20)  { if ((c & 0xC0) != 0x80) col++; }
    else if (c == '\t')  col = (col | 7) + 1;
    else if (c == '\r')  col = 0;
    else if (c == '\b')  { if (col > 0) col--; }
    else                 col++;
  }
  return col;
}

CAMLprim intnat mi__column_after(value v_s, intnat col) {
  return column_after((const unsigned char *) String_val(v_s), caml_string_length(v_s), col);
}

CAMLprim value mi__column_after_byte(value v_s, value v_col) {
  return Val_long(mi__column_after(v_s, Long_val(v_col)));
}

// the column of an output channel, given that it was col at position pos: from
// what is still in the channel's buffer.  0 if more has been flushed since.
CAMLprim intnat mi__out_column(value v_ch, intnat pos, intnat col) {
  const struct channel *ch = Channel(v_ch);
  const intnat n = ch->curr - ch->buff;
  intnat from = pos - (intnat) ch->offset;
  if (from < 0 || from > n) { from = 0; col = 0; }
  return column_after((const unsigned char *) ch->buff + from, n - from, col);
}

CAMLprim value mi__out_column_byte(value v_ch, value v_pos, value v_col) {
  return Val_long(mi__out_column(v_ch, Long_val(v_pos), Long_val(v_col)));
}

// how much fits into the buffer of an output channel without flushing it
CAMLprim intnat mi__out_room(value v_ch) {
  const struct channel *ch = Channel(v_ch);
  return ch->end - ch->curr;
}

CAMLprim value mi__out_room_byte(value v_ch) {
  return Val_long(mi__out_room(v_ch));
}

// mi__trim_malloc (): free memory of malloc back to the system.  OCaml 5 takes
// blocks of more than 128 words from malloc, and a compaction frees them one
// by one: glibc keeps the gaps, unless it is asked to (megabytes: ms).
// (Declared here: <malloc/malloc.h> of macOS does not compile after OCaml's
// misc.h, which defines a macro `fallthrough'.)
#if defined(__APPLE__)
extern size_t malloc_zone_pressure_relief(void *zone, size_t goal);
#elif defined(__GLIBC__)
extern int malloc_trim(size_t pad);
#endif
CAMLprim value mi__trim_malloc(value unit) {
#if defined(__APPLE__)
  malloc_zone_pressure_relief(NULL, 0);
#elif defined(__GLIBC__)
  malloc_trim(0);
#endif
  return Val_unit;
}
