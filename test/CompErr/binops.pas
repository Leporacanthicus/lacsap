// RUN: not %lacsap %s 2>&1 | FileCheck %s
program binops;

(* Test invalid binary operations *)

begin
   writeln('a' - 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' and 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' xor 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' or 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' * 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' shl 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' shr 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
end.
