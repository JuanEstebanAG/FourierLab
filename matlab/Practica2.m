function practica2
clear all; close all; clc;
f = figure
f.Position = [100 100 1000 500]

%Series
tramo1 = uicontrol('Style', 'edit', 'Position',[150 380 300 40],...
    'string', 'Tramo 1', 'fontsize', 15, 'fontname', 'Times New Roman')
tramo2 = uicontrol('Style', 'edit', 'Position',[500 380 300 40],...
    'string', 'Tramo 2', 'fontsize', 15, 'fontname', 'Times New Roman')
periodo = uicontrol('Style','edit','string','Ingrese el periodo','Position',...
    [300 320 400 40], 'fontsize', 15, 'fontName', 'Times New Roman')
inf = uicontrol('Style','edit','string','Limite inferior ','Position',...
    [150 270 300 40], 'FontSize',15, 'fontname', 'Times New Roman')
sup = uicontrol('Style','edit','string','Limite superior ','Position',...
    [500 270 300 40], 'FontSize',15, 'fontname', 'Times New Roman')
ejecute = uicontrol('Style','pushbutton','Position',...
    [300 210 400 40],'string','Ejecute','Callback', @series, ...
    'fontsize', 15, 'fontname','Times New Roman')


    function series(atributos, timbre)
        t = sym('t')
        n = sym('n')
        tra1 = str2sym( get( tramo1, 'string' ) )
        tra2 = str2sym( get( tramo2, 'string' ) )
        T = str2sym( get( periodo, 'string' ) )
        in = str2sym( get( inf, 'string') )
        su = str2sym( get( sup, 'string') )

        tramos = {tra1, tra2};
        intervalos = {[in, 0], [0, su]};
        a0 = 0; bn = 0; an = 0;
        w0 = 2*pi / T;

        for i = 1:length (tramos)
            a0 = a0 + 2 / T * int( tramos{1, i}, t, intervalos{1, i} );
            an = an + 2 / T * int( tramos{1, i} * cos(n * w0 * t), t, intervalos{1, i} );
            bn = bn + 2 / T * int( tramos{1, i} * sin(n * w0 * t), t, intervalos{1, i} );
        end
        s=0; t1= -2*T:4*T/100:2*T
        for k = 1:20
            s = s + eval(subs(an, n, k) * cos(k* w0 * t1) + eval(subs(bn, n, k)) * sin(k* w0*t1 ));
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
        s1 = a0 / 2+s;
        plot(t1, s1)
        hold on
        %plot(frecuencia,energia, '*m')
        %hold on
        %plot(frecuencia, energia)

        set(tramo1, 'visible', 'off')
        set(tramo2, 'visible', 'off')
        set(inf, 'visible', 'off')
        set(sup, 'visible', 'off')
        set(periodo, 'visible', 'off')
        set(ejecute, 'visible', 'off')
    end
end