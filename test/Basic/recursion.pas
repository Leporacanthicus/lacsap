// RUN: %lacsap %s && ./%{s:stem} < %{s:stem}.in| FileCheck %s
program rec;

var
   fcalls : integer;
   x	  : integer;
   res	  : integer;
	   

function g(x : integer) : integer; forward;

function f(x : integer) : integer;

begin
   fcalls := fcalls + 1;
   if x < 1 then
      f := 1
   else
      f := f(x-1) + g(x);
end;


function g(x : integer) : integer;

begin
   if (x < 2) then
      g := 1
   else
      g := f(x-1) + g(x div 2);
end; { g }

begin
   readln(x);
   res := f(x);
   writeln('Calls to f:', fcalls:0, ' res=', res:0);
end.
// CHECK: Calls to f:15905 res=15905
