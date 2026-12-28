# python3 tools/sigint/prompt.py: Ctrl-C at the prompt and in goals, on a pseudo terminal; prints how long the answer took.
import os, pty, re, select, signal, time
b = './MI_Pl.opt'
pid, fd = pty.fork()
if pid == 0:
    os.environ['TERM'] = 'dumb'
    os.execv(b, [b, '-noinfo', '-nologo'])
def answer(timeout=15):
    t, out = time.time(), ''
    while time.time() - t < timeout:
        if select.select([fd], [], [], 0.05)[0]: out += os.read(fd, 65536).decode(errors='replace')
        if re.search(r'\?- $', out): return out, time.time() - t
    return out + '<TIMEOUT>', time.time() - t
def show(name, a):
    print('%-12s %.3fs %s' % (name, a[1], ' | '.join(x.strip() for x in a[0].replace('\r', '').split('\n') if x.strip())[-150:]))
def send(s): os.write(fd, s.encode())
answer()
send('\x03'); show('prompt', answer())
send('foo(X'); time.sleep(.2); send('\x03'); show('half a line', answer())
send('foo(X,\n'); time.sleep(.2); send('\x03'); show('2nd line', answer())
# loading a file: Ctrl-C ends all of it, also a file that loads another one, and [user]
import tempfile
d = tempfile.mkdtemp()
open(d + '/a.pl', 'w').write('la(1).\n:- repeat, fail.\n:- write(further), nl.\nla(2).\n')
open(d + '/b.pl', 'w').write("lb(1).\n:- consult('%s/a').\n:- write(further), nl.\nlb(2).\n" % d)
open(d + '/c.pl', 'w').write(''.join('lc(%d,X) :- X = f(Y), Y = %d.\n' % (i, i) for i in range(200000)))
for name, g, more in [('load', "consult('%s/b')" % d, ''), ('load long', "consult('%s/c')" % d, ''),
                      ('[user]', '[user]', 'lu(1).\nlu(2)'), ('after load', 'findall(A,(la(A);lb(A);lu(A)),L)', None)]:
    send(g + '.\n'); time.sleep(0.4)
    if more: send(more); time.sleep(0.2)
    if more is not None: send('\x03')
    show(name, answer())
send('use_module(library(engines)), use_module(library(between)), use_module(library(system),[sleep/1]), use_module(library(timeout)).\n'); answer()
L = '(repeat,fail)'
for name, g in [('loop', L), ('sleep', 'sleep(3)'), ('read', 'read(X)'), ('built-in', '(repeat, numlist(1,3000000,L), L = [])'),
                ('engine', 'engine_run(%s,R)' % L), ('engines', 'engines_run([%s,%s],R)' % (L, L)),
                ('engine tl', 'engine_run(%s,R,[time_limit(20)])' % L), ('concurrent', 'concurrent(2,[%s,%s],[monitor(true,0.01)])' % (L, L)),
                ('monitor', 'concurrent(2,[%s,%s],[monitor(%s,0.01)])' % (L, L, L)), ('time_out', 'time_out(%s,20000,R)' % L),
                ('catch', 'catch(%s,E,true)' % L), ('cleanup', 'call_cleanup(%s,(write(cl),nl))' % L), ('more?', '(X = a ; X = b)'),
                ('after', 'X = 1, Y = f(X,_)'), ('next', 'engine_create(x,%s,E), engine_next(E,_)' % L)]:
    send(g + '.\n'); time.sleep(0.4)
    if name != 'after': send('\x03')
    show(name, answer())
os.kill(pid, signal.SIGKILL)
