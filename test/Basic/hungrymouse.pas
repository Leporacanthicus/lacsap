// RUN: %lacsap %s && ./%{s:stem} < ./%{s:stem}.in | FileCheck %s
program hungrymouse;

const 
   nmax	       = 4;
   nrofdoors   = 4;
   nrofevents  = 3;
   nrofchoices = 40;

type
   slhvector = array [1..nmax] of real;
   smatrix   = array [1..nrofdoors] of slhvector;

var
   door, event, choice : integer;
   doorprob	       : slhvector;
   eventprob	       : smatrix;
   factor	       : array [1..nrofevents] of real;

function val(var p : slhvector; n:integer):integer;
var
   slump, psum : real;
   k	       : integer;

begin
   slump := random;
   k := 0;
   psum := 0;
   repeat
      k := k + 1;
      psum := psum + p[k];
   until (psum > slump) or (k = n);
   val := k;
end; { val }

procedure update(var p : slhvector; n, index:integer; factor:real);
var
   i	   : integer;
   divisor : real;

begin
   divisor := 1 + (factor-1)*p[index];
   p[index] := factor*p[index];
   for i := 1 to n do
      p[i] := p[i]/divisor;
end; { update }

begin
   for door := 1 to nrofdoors do
      doorprob[door] := 1/nrofdoors;
   for door := 1 to nrofdoors do
      for event := 1 to nrofevents do
	 read(eventprob[door,event]);
   for event := 1 to nrofevents do
      read(factor[event]);

   writeln('Probability for the mouse to select door no:');
   for door := 1 to nrofdoors do
      write(door:10);
   writeln;

   for door := 1 to nrofdoors do
      write(doorprob[door]:10:3);
   writeln;

   for choice := 1 to nrofchoices do
   begin
      door := val(doorprob, nrofdoors);
      event := val(eventprob[door], nrofevents);

      update(doorprob, nrofdoors, door, factor[event]);
      for door := 1 to nrofdoors do
	 write(doorprob[door]:10:3);
      writeln;
   end;
end.
// CHECK: Probability for the mouse to select door no:
// CHECK:          1         2         3         4
// CHECK:      0.250     0.250     0.250     0.250
// CHECK:      0.400     0.200     0.200     0.200
// CHECK:      0.250     0.250     0.250     0.250
// CHECK:      0.200     0.200     0.200     0.400
// CHECK:      0.167     0.167     0.333     0.333
// CHECK:      0.125     0.125     0.500     0.250
// CHECK:      0.111     0.222     0.444     0.222
// CHECK:      0.185     0.370     0.074     0.370
// CHECK:      0.135     0.541     0.054     0.270
// CHECK:      0.106     0.426     0.043     0.426
// CHECK:      0.075     0.299     0.030     0.597
// CHECK:      0.047     0.187     0.019     0.748
// CHECK:      0.056     0.022     0.022     0.899
// CHECK:      0.102     0.041     0.041     0.816
// CHECK:      0.056     0.022     0.022     0.899
// CHECK:      0.030     0.012     0.012     0.947
// CHECK:      0.200     0.080     0.080     0.640
// CHECK:      0.472     0.189     0.189     0.151
// CHECK:      0.641     0.128     0.128     0.103
// CHECK:      0.472     0.189     0.189     0.151
// CHECK:      0.568     0.227     0.023     0.182
// CHECK:      0.481     0.192     0.019     0.308
// CHECK:      0.316     0.253     0.025     0.405
// CHECK:      0.253     0.404     0.020     0.323
// CHECK:      0.191     0.305     0.015     0.489
// CHECK:      0.263     0.042     0.021     0.674
// CHECK:      0.417     0.033     0.017     0.533
// CHECK:      0.588     0.024     0.012     0.376
// CHECK:      0.741     0.015     0.007     0.237
// CHECK:      0.588     0.024     0.012     0.376
// CHECK:      0.741     0.015     0.007     0.237
// CHECK:      0.851     0.009     0.004     0.136
// CHECK:      0.920     0.005     0.002     0.074
// CHECK:      0.958     0.002     0.001     0.038
// CHECK:      0.920     0.005     0.002     0.074
// CHECK:      0.851     0.009     0.004     0.136
// CHECK:      0.749     0.007     0.004     0.240
// CHECK:      0.604     0.006     0.003     0.387
// CHECK:      0.753     0.004     0.002     0.241
// CHECK:      0.607     0.003     0.002     0.388
// CHECK:      0.436     0.004     0.002     0.558
