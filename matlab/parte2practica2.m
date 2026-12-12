% Grafique el espectro discreto de cualquier señal que se introduzca
% por consola

% F = -1 si -pi<t<0
% F = 1 si 0<t<pi
% Periódica de periodo 2*pi
T = 2*pi;
w0 = 2*pi/T;
f={-1,1};
t = sym ('t');
n = sym ('n');
a0 = 0; an = 0; bn = 0;
intervalos = {[-pi,0], [0,pi]};
for k=1 : length(f)
    a0 = a0 + 2/T * int(f{1,k}, t, intervalos{1,k});
    an = an + 2/T * int(f{1,k} * cos(n*w0*t), t, intervalos{1,k});
    bn = bn + 2/T * int(f{1,k} * sin(n*w0*t), t, intervalos{1,k});
end

for k =1:15
    if k == 0
        frecuencia(1, k+1) = k * w0;
        energia(1, k+1) = eval(a0);
    else
    frecuencia (1,k) = k * w0;
    energia(1,k) = sqrt(eval(subs(an,n,k)^2) + subs(bn,n,k)^2);
    end
end
plot(frecuencia,energia,'*b')
hold on
plot(frecuencia,energia)