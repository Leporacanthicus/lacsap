// RUN: %lacsap %s && ./%{s:stem} < %{s:stem}.in | FileCheck %s
program main;

var a : integer;
    b : real;
   
{this is a comment}

(* Another comment containing { and  *)

{ A comment containing (* }

function frob(x : integer; y: integer ) : integer;
begin
   frob := x + y;
end;

function foo(x : integer; y: integer ) : integer;
begin
   if x <> 0 then
      foo := frob(x * 2, y * 2)
   else
      foo := frob(x, y) + x + y;
end;

function bar(y :  real) : real;
begin
   y := y * 7.9;
   bar := y * 3.1415926;
end; 


function baz(i : integer): real;
begin
   for i := 0 to 100 do
      bar(1.2);
   baz := 5.0 * (4.0 * 3.9);
end; { baz }


function fact(n	: integer): integer;
begin
   if n < 1 then
   begin
      fact := 1;
   end else begin
      fact := fact(n - 1) * n;
   end;
end; { fact }


function fact2(n : integer): integer;

var b : integer;
    i : integer;
   
begin
   b := 1;
   for i := 1 to n do
   begin
      b := b * i;
   end;
   
   fact2 := b;
end; { fact2 }

procedure ifemptyelse;

begin
   if a < 0 then
   else writeln('a is greater than zero');
end;

function testIntToFloat(x :  integer) : real;
var r :  real;
begin
   r := x;
   testIntToFloat := r;
end; { testIntToFloat }
   
procedure testRoundTrunc(r : real);
begin
   writeln('trunc(', r:1:3, ')=', trunc(r));
   writeln('trunc(', -r:1:3, ')=', trunc(-r));
   writeln('round(', r:1:3, ')=', round(r));
   writeln('round(', -r:1:3, ')=', round(-r));
   writeln('int(', r:1:3, ')=', int(r):1:3);
   writeln('int(', -r:1:3, ')=', int(-r):1:3);
end; { testRoundTrunc }
   
procedure testProcWithNoArgs;
begin
   writeln('In procedure with no args');
end; { testProcWithNoArgs }

procedure testChar;
var
   ch : char;
   i  : integer;
   
begin
   ch := 'a';
   for i := 1 to 10 do
   begin
      write(ch);
      ch := succ(ch);
   end;
   for i := 1 to 10 do
   begin
      write(ch);
      ch := pred(ch);
   end;
   writeln;
end; { testChar }

procedure testIncDec;

var
   ch : char;
   i  : integer;
   
begin
   ch := 'a';
   inc(ch);
   write(ch);
   inc(ch);
   write(ch);
   dec(ch);
   writeln(ch);
   i := 42;
   inc(i);
   write(i:3);
   inc(i);
   write(i:3);
   dec(i);
   writeln(i:3);
end;

procedure readTest;
var
   x : integer;
   y : real;

begin
   write('Enter a number:');
   readln(x);
   writeln('x=', x:2);
   write('Enter a floating point number:');
   readln(y);
   writeln('y=', y:2:8);
end; { readTest }


procedure updateVars(var x : integer; var y: real);
begin
   x := 42;
   y := 17.243;
end; { updateVars }

procedure testUpdateVars;
var x : integer; y : real;
begin
   updateVars(x, y);
   writeln('x=',x:1,' y=',y:8:3);
end; { testUpdateVars }

procedure whileTest;
var x :  integer;
begin
   x := 10;
   while x > 0 do
   begin
      writeln('x=', x:1);
      x := x-1;
   end;
end; { whileTest }

procedure repeatTest;
var y : integer;
begin
   y := 0;
   repeat
      writeln('y=', y:1);
      y := y + 1;
   until y > 10;
end; { repeatTest }

procedure arrayTest;
var
   arr : array [1..100] of integer;
   i   : integer;
begin
   for i := 1 to 100 do
      arr[i] := i;

   for i := 1 to 100 do
      writeln('arr[', i:0, ']=', arr[i]:0);
end; { arrayTest }
   
begin
   a := 12;
   ifemptyelse;
   writeln('Hello, world!');
   write(4711);
   writeln(3.14:5:3);
   writeln('a=', a);
   writeln('Factorial of ', 12:1, ' is:', fact(12));
   writeln('fact2(13) = ', fact2(13));
   writeln;
   writeln(foo(2, 3):1);
   writeln('abs(-3.7)=', abs(-3.7):8:4);
   testRoundTrunc(2.61);
   testRoundTrunc(6.2);
   testProcWithNoArgs;
   writeln('testIntToFloat(12)=', testIntToFloat(12):5:3);

   writeln('sqr(16)=', sqr(16));
   writeln('sqr(4.2)=', sqr(4.2):8:3);
   writeln('sqrt(16)=', sqrt(16):8:3);
   writeln('sqrt(169.0)=', sqrt(169.0):8:3);

   whileTest;
   repeatTest;
   arrayTest;

   testUpdateVars;
   testChar;
   write('Enter a number:');
   readln(a);
   writeln('a=', a:2);
   write('Enter a floating point number:');
   readln(b);
   writeln('a=', b:2:5);
   readTest;
   testIncDec;
   for a := 0 to 4 do
      writeln(odd(a):6);
end.
// CHECK: a is greater than zero
// CHECK: Hello, world!
// CHECK: 47113.140
// CHECK: a=12
// CHECK: Factorial of 12 is:479001600
// CHECK: fact2(13) = 1932053504
// CHECK: 10
// CHECK: abs(-3.7)=  3.7000
// CHECK: trunc(2.610)=2
// CHECK: trunc(-2.610)=-2
// CHECK: round(2.610)=3
// CHECK: round(-2.610)=-3
// CHECK: int(2.610)=2.000
// CHECK: int(-2.610)=-2.000
// CHECK: trunc(6.200)=6
// CHECK: trunc(-6.200)=-6
// CHECK: round(6.200)=6
// CHECK: round(-6.200)=-6
// CHECK: int(6.200)=6.000
// CHECK: int(-6.200)=-6.000
// CHECK: In procedure with no args
// CHECK: testIntToFloat(12)=12.000
// CHECK: sqr(16)=256
// CHECK: sqr(4.2)=  17.640
// CHECK: sqrt(16)=   4.000
// CHECK: sqrt(169.0)=  13.000
// CHECK: x=10
// CHECK: x=9
// CHECK: x=8
// CHECK: x=7
// CHECK: x=6
// CHECK: x=5
// CHECK: x=4
// CHECK: x=3
// CHECK: x=2
// CHECK: x=1
// CHECK: y=0
// CHECK: y=1
// CHECK: y=2
// CHECK: y=3
// CHECK: y=4
// CHECK: y=5
// CHECK: y=6
// CHECK: y=7
// CHECK: y=8
// CHECK: y=9
// CHECK: y=10
// CHECK: arr[1]=1
// CHECK: arr[2]=2
// CHECK: arr[3]=3
// CHECK: arr[4]=4
// CHECK: arr[5]=5
// CHECK: arr[6]=6
// CHECK: arr[7]=7
// CHECK: arr[8]=8
// CHECK: arr[9]=9
// CHECK: arr[10]=10
// CHECK: arr[11]=11
// CHECK: arr[12]=12
// CHECK: arr[13]=13
// CHECK: arr[14]=14
// CHECK: arr[15]=15
// CHECK: arr[16]=16
// CHECK: arr[17]=17
// CHECK: arr[18]=18
// CHECK: arr[19]=19
// CHECK: arr[20]=20
// CHECK: arr[21]=21
// CHECK: arr[22]=22
// CHECK: arr[23]=23
// CHECK: arr[24]=24
// CHECK: arr[25]=25
// CHECK: arr[26]=26
// CHECK: arr[27]=27
// CHECK: arr[28]=28
// CHECK: arr[29]=29
// CHECK: arr[30]=30
// CHECK: arr[31]=31
// CHECK: arr[32]=32
// CHECK: arr[33]=33
// CHECK: arr[34]=34
// CHECK: arr[35]=35
// CHECK: arr[36]=36
// CHECK: arr[37]=37
// CHECK: arr[38]=38
// CHECK: arr[39]=39
// CHECK: arr[40]=40
// CHECK: arr[41]=41
// CHECK: arr[42]=42
// CHECK: arr[43]=43
// CHECK: arr[44]=44
// CHECK: arr[45]=45
// CHECK: arr[46]=46
// CHECK: arr[47]=47
// CHECK: arr[48]=48
// CHECK: arr[49]=49
// CHECK: arr[50]=50
// CHECK: arr[51]=51
// CHECK: arr[52]=52
// CHECK: arr[53]=53
// CHECK: arr[54]=54
// CHECK: arr[55]=55
// CHECK: arr[56]=56
// CHECK: arr[57]=57
// CHECK: arr[58]=58
// CHECK: arr[59]=59
// CHECK: arr[60]=60
// CHECK: arr[61]=61
// CHECK: arr[62]=62
// CHECK: arr[63]=63
// CHECK: arr[64]=64
// CHECK: arr[65]=65
// CHECK: arr[66]=66
// CHECK: arr[67]=67
// CHECK: arr[68]=68
// CHECK: arr[69]=69
// CHECK: arr[70]=70
// CHECK: arr[71]=71
// CHECK: arr[72]=72
// CHECK: arr[73]=73
// CHECK: arr[74]=74
// CHECK: arr[75]=75
// CHECK: arr[76]=76
// CHECK: arr[77]=77
// CHECK: arr[78]=78
// CHECK: arr[79]=79
// CHECK: arr[80]=80
// CHECK: arr[81]=81
// CHECK: arr[82]=82
// CHECK: arr[83]=83
// CHECK: arr[84]=84
// CHECK: arr[85]=85
// CHECK: arr[86]=86
// CHECK: arr[87]=87
// CHECK: arr[88]=88
// CHECK: arr[89]=89
// CHECK: arr[90]=90
// CHECK: arr[91]=91
// CHECK: arr[92]=92
// CHECK: arr[93]=93
// CHECK: arr[94]=94
// CHECK: arr[95]=95
// CHECK: arr[96]=96
// CHECK: arr[97]=97
// CHECK: arr[98]=98
// CHECK: arr[99]=99
// CHECK: arr[100]=100
// CHECK: x=42 y=  17.243
// CHECK: abcdefghijkjihgfedcb
// CHECK: Enter a number:a=13
// CHECK: Enter a floating point number:a=18.00000
// CHECK: Enter a number:x=19
// CHECK: Enter a floating point number:y=23.00000000
// CHECK: bcb
// CHECK:  43 44 43
// CHECK:  FALSE
// CHECK:   TRUE
// CHECK:  FALSE
// CHECK:   TRUE
// CHECK:  FALSE
 
