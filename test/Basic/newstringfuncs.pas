// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program newstringfuncs;

var
   a : array [1..10] of char;

begin
   a := '  World   ';
   WriteLn(Index('Hello', 'lo'));
   WriteLn('"', Substr('Hello', 4, 2), '"');
   WriteLn('"', Trim(' Hello '), '"');
   WriteLn('"', Trim(a), '"');
   Writeln('"', Trim('        '), '"');
end.
// CHECK: 4
// CHECK: "lo"
// CHECK: "Hello"
// CHECK: "World"
// CHECK: ""
