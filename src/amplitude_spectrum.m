function [f, a] = amplitude_spectrum(x, dt)
%AMPLITUDE_SPECTRUM  Frequencies 0..Nyquist and one-sided amplitudes of a real series.
%   A cosine of amplitude a that falls on a Fourier frequency gives a at that
%   frequency; the value at f = 0 is the mean of x.
x = x(:);
n = numel(x);
X = fft(x);
m = floor(n/2) + 1;
a = 2*abs(X(1:m))/n;
a(1) = a(1)/2;
if mod(n, 2) == 0
    a(end) = a(end)/2;                   % the Nyquist term is not doubled
end
f = (0:m-1)'/(n*dt);
end
