// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

begin
   writeln(odd('a'));
//CHECK: [[@LINE-1]]:21: Error: Builtin function: 'odd' wrong argument type(s)
end.
