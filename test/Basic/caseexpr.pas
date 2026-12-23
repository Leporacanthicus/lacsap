// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program testcases;


const
   nine	= 1+8;
   five	= 5;

var
   i : integer;

procedure numbertotext(n : integer);

begin
   case n of
     0	    : writeln('zero');
     0+1    : writeln('one');
     1+1    : writeln('two');
     1+1*2  : writeln('three');
     2+2    : writeln('four');
     10 div 2: writeln('five');
     five+1 : writeln('six');
     7+0    : writeln('seven');
     0+8    : writeln('eight');
     nine   : writeln('nine');
     10 mod 20: writeln('ten');
     otherwise   writeln('unknown');
   end;
end; { numbertotext }


begin
   for i := -1 to 12 do
      numbertotext(i);
end.   
// CHECK: unknown
// CHECK: zero
// CHECK: one
// CHECK: two
// CHECK: three
// CHECK: four
// CHECK: five
// CHECK: six
// CHECK: seven
// CHECK: eight
// CHECK: nine
// CHECK: ten
// CHECK: unknown
// CHECK: unknown
