// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program nestedfunctions;

var
   v :  integer;

function func1(x : integer) : integer;

var
   y : integer;
   z : real;
   
  function func2(x : integer) : integer;

    procedure func3;

    begin
       z := 7.2;
    end;

  begin
     y := 3;
     func2 := x * 2;
     func3;
  end; { func2 }

begin
   y := 2;
   func1 := func2(x);
   writeln('x=', x:0, ' y=', y:0, ' z=', z:2:1);
end; { func1 }


begin
   v := func1(4);
   writeln('func1(4) = ', v);
end.
// CHECK: x=4 y=3 z=7.2
// CHECK: func1(4) = 8
