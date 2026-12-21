// RUN: not %lacsap %s 2>&1 | FileCheck %s
program chrchar;

begin
   writeln(chr('b'));
// CHECK: [[@LINE-1]]:21: Error: Builtin function: 'chr' wrong argument type(s)
end.
