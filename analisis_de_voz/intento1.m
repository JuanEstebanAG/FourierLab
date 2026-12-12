Fs = 44100 ; 
nBits = 16 ; 
nChannels = 2 ; 
ID = -1; % default audio input device 
recObj = audiorecorder(Fs,nBits,nChannels,ID);
disp('Start speaking.')
recordblocking(recObj,5);
disp('End of Recording.');
play(recObj);
a=getaudiodata(recObj);
t=0:5/220499:5;
plot(t,a(:,1))
L=length(t);
u=abs(fft(a(:,1))/L);
f = Fs*(0:(L/2))/L;
P1 = u(1:L/2+1);
P1(2:end-1) = 2*P1(2:end-1);
plot(f,P1)
title('Single-Sided Amplitude Spectrum of S(t)')
xlabel('f (Hz)')
ylabel('|P1(f)|')
figure
yy1=smooth(f,P1,0.1,'sgolay');
plot(f,P1,'b.',f,yy1,'r-')