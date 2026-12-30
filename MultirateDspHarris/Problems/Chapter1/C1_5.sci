//**********************************************************************
// File Name: C1_5.sci
//**********************************************************************

// Bring in all of the utility functions.
exec('../../utils.sci',-1);

//**********************************************************************
// Mainline code.
//**********************************************************************
// Generate time sequence.
n = 0:0.1:8;

// Set sample eate.
Fs = 48000;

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

// Generate output file.
xs2eps(1,'C1_5');
unix("ps2pdf C1_5.eps");
unix("rm C1_5.eps");
