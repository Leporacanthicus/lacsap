// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program consts3;

// Initialization with basic built-in types.
const
   a  = integer[17];
   b  = real[12.25];
   c  = char['d'];
   d  = longint[1000*1000*1000*1000+1];
   d2 =  longint[13];
   
// Custom type declarations.
type
   range  = 1..1000;
   range2 =  1..2*1000*1000*1000*1000;
   
const
   e = range[42];
   f = range2[1000*1000*1000*1000+12];
   g = range2[11];
   
begin
   writeln(a);
   writeln(b:6:2);
   writeln(c);
   writeln(d);
   writeln(d2);
   writeln(e);
   writeln(f);
   writeln(g);
end.
// CHECK: 17
// CHECK: 12.25
// CHECK: d
// CHECK: 1000000000001
// CHECK: 13
// CHECK: 42
// CHECK: 1000000000012
// CHECK: 11
