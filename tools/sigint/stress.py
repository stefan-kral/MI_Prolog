# python3 tools/sigint/stress.py N [SEED] [jit]: N busy goals (stress.pl), each interrupted by SIGINT after 0.5 to 6 ms.
# Prints the exit code and the lines of output; right: 0 {'int': N, 'fertig': 1}, no "kaputt", no "falsch".
import collections, random, signal, subprocess, sys, threading, time
n, seed, jit = int(sys.argv[1]), int((sys.argv + ['1'])[2]) if len(sys.argv) > 2 else 1, 'jit' in sys.argv
random.seed(seed)
goal = "consult('tools/sigint/stress.pl'), %srounds(%d), write(fertig), nl, halt" % ('mi_jit:compile_all, ' if jit else '', n)
p = subprocess.Popen(['./MI_Pl.opt', '-noinfo', '-nologo', '--goal', goal], stdin=subprocess.DEVNULL,
                     stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
watchdog = threading.Timer(60 + n / 10, p.kill); watchdog.start()
seen = collections.Counter()
for line in p.stdout:
    line = line.strip()
    if line == 'go':
        time.sleep(random.uniform(0.0005, 0.006)); p.send_signal(signal.SIGINT); seen['int'] += 1
    elif 'loaded' not in line and '% jit' not in line: seen[line[:150]] += 1
print(p.wait(), dict(seen)); watchdog.cancel()
