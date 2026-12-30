//**********************************************************************
// File Name: C1_6.sci
//**********************************************************************

// Bring in all of the utility functions.
exec('../../utils.sci',-1);

//**********************************************************************
// Mainline code.
//**********************************************************************
// Generate time sequence.
n = 0:0.1:12;

// Set sample eate.
Fs = 4 * 48000;

// Set single-sided bandwidth of the signal.
B = 20000;

// Compute frequency samples.
f = %pi * B * n / Fs;
f(1) = 0.0001;

// Compute spectrum of ZOH.
s = abs(sin(f) ./ f);

////_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/
// Plot results.
//_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/_/
scf(1);
a = gca();
a.grid = [1 1];

title('ZOH Magnitude Response');
xlabel('Frequency, Hz');
ylabel('Magnitude');

plot(f * Fs / %pi,s);

// Generate output.
xs2eps(1,"C1_6');
unix("ps2pdf C1_6.eps");
unix("rm C1_6.eps");

