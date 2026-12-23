// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program recpass;

(* Record passing, assignment of records, etc *)

type
r = record
       x : integer;
       y : real;
       z : boolean;
    end;

var
   c : r;
   d : r;
   e : r;

procedure test(a : r; var b :r);
begin
   b := a;
end; { test }

function test2(a : r) : r;
begin
   a.y := a.y + 1.0;
   test2 := a;
end;

begin
   c.x := 4;
   c.y := 9.2;
   c.z := true;
   test(c, d);
   e := test2(d);
   writeln('x=', e.x:1, ' y=', e.y:3:1, ' z=',e.z);
end.
// CHECK: x=4 y=10.2 z=TRUE
