% -*- prolog -*-
% bad quoted items: only the clause they are in is lost
rq(1).
rx('\q', c).
rq(2).
rx('a\q', 'it''s').
rq(3).
rx("\q", "x. y").
rq(4).
rx('\x').
rq(5).
rx('\x4', '\400\', '\12', "\xzz").
rq(6).
rx('open).
rq(7).
rx("open 'x').
rq(8).
rx('ab\
cd').
rq(9).
rx((.
rq(10).
rx('é').
rq(11).
rx('é', 'b. c').
rq(12).
rx(0'é).
rq(13).
