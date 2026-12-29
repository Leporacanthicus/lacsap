// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program consts3;

// Initialization with basic built-in types.
const
   a = integer[17];
   b = real[12.25];
   c = char['d'];


begin
   writeln(a);
   writeln(b:6:2);
   writeln(c);
end.
// CHECK: 17
// CHECK: 12.25
// CHECK: d
