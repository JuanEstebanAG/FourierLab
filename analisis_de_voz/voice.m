clear all;close all;clc;
t=0:2/88200:2;
f=19000;f1=500
w0=2*pi*f;
w1=2*pi*f1;
myRecording=.25*sin(w0*t)+.25*sin(w1*t);
L=size(myRecording,2);
Fs=L;
NFFT = 2^nextpow2(L); % Next power of 2 from length of y
Y = fft(myRecording,NFFT)/L;
f = Fs/4*linspace(0,1,NFFT/2+1);
pause(3);
% Plot single-sided amplitude spectrum.
plot(f,2*abs(Y(1:NFFT/2+1))) 
title('Single-Sided Amplitude Spectrum of y(t)')
xlabel('Frequency (Hz)')
ylabel('|Y(f)|')