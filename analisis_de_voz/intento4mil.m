clear all; close all; clc;

% Lista de archivos de audio y sus vocales correspondientes
audio_files = {'a.ogg', 'e.ogg', 'i.ogg', 'o.ogg', 'u.ogg'};
vowels = {'a', 'e', 'i', 'o', 'u'};
image_paths = {'E:\USER\Desktop\a.jpg', 'E:\USER\Desktop\e.jpg', ...
               'E:\USER\Desktop\i.jpg', 'E:\USER\Desktop\o.jpg', 'E:\USER\Desktop\u.jpg'};

% Configuración de grabación de audio
Fs = 44100; % Frecuencia de muestreo

% Procesar cada archivo de audio
for k = 1:length(audio_files)
    % Leer el archivo de audio
    [myRecording, Fs] = audioread(audio_files{k});
    
    % Normalizar la señal de audio
    myRecording = myRecording / max(abs(myRecording));
    
    % Mostrar la forma de onda y el espectro de amplitud en la misma figura
    figure;
    subplot(2,1,1);
    plot(myRecording);
    title(['Forma de onda de la grabación de la vocal ''', vowels{k}, '''']);
    xlabel('Tiempo');
    ylabel('Amplitud');
    
    % Análisis de Fourier
    L = length(myRecording);
    NFFT = 2^nextpow2(L); % Siguiente potencia de 2 desde la longitud de y
    Y = fft(myRecording, NFFT) / L;
    f = Fs / 2 * linspace(0, 1, NFFT / 2 + 1);
    
    % Mostrar el espectro de amplitud de un solo lado
    subplot(2,1,2);
    plot(f, 2 * abs(Y(1:NFFT / 2 + 1)));
    axis([0 3000 0 0.1]); % Incrementar el límite superior del eje y para una mejor visualización
    title('Espectro de amplitud de un solo lado de y(t)');
    xlabel('Frecuencia (Hz)');
    ylabel('|Y(f)|');
    
    % Pausar para permitir que el usuario vea las gráficas
    pause(3); % Ajustar el tiempo de pausa según sea necesario
    
    % Identificación de picos significativos
    threshold = 0.01; % Ajustar según sea necesario
    [peaks, locs] = findpeaks(2 * abs(Y(1:NFFT / 2 + 1)), 'MinPeakHeight', threshold);
    
    % Ordenar los picos por amplitud descendente y obtener los 5 más altos
    [sorted_peaks, sorted_indices] = sort(peaks, 'descend');
    top_peaks = sorted_peaks(1:min(10, length(sorted_peaks)));
    top_freqs = f(locs(sorted_indices(1:min(10, length(sorted_indices)))));
    
    disp(['Picos más altos para la vocal ''', vowels{k}, ''':']);
    disp('Frecuencia (Hz) | Amplitud');
    
    % Asegurarse de que las matrices tengan las mismas dimensiones
    top_freqs = top_freqs(:); % Convertir a columna
    top_peaks = top_peaks(:); % Convertir a columna
    
    disp([top_freqs, top_peaks]);
    
    % Cerrar la figura después de la pausa
    close(gcf);
    
    % Caracterizar la vocal con base en los picos más altos
    detected_vowel = '';
    
    % Ajustar los rangos de frecuencia y amplitud basados en los datos proporcionados
    for i = 1:length(top_freqs)
        freq = top_freqs(i);
        amplitude = top_peaks(i);

        if 600 <= freq && freq <= 800 && amplitude > 0.02  % Aproximación de frecuencias para la vocal "a"
            detected_vowel = 'a';
            break;
        elseif 200 <= freq && freq < 400 && amplitude > 0.03 % Aproximación de frecuencias para la vocal "e"
            detected_vowel = 'e';
            break;
        elseif 500 <= freq && freq < 700 && amplitude > 0.04  % Aproximación de frecuencias para la vocal "i"
            detected_vowel = 'i';
            break;
        elseif 400 <= freq && freq < 500 && amplitude > 0.04  % Aproximación de frecuencias para la vocal "o"
            detected_vowel = 'o';
            break;
        elseif 230 <= freq && freq < 356 && amplitude > 0.017  % Aproximación de frecuencias para la vocal "u"
            detected_vowel = 'u';
            break;
        end
    end
    
    % Mostrar la imagen correspondiente a la vocal detectada
    switch detected_vowel
        case 'a'
            disp('Vocal ''a'' detectada.');
            imshow(image_paths{1}); % Cambia la ruta a tu imagen
        case 'e'
            disp('Vocal ''e'' detectada.');
            imshow(image_paths{2}); % Cambia la ruta a tu imagen
        case 'i'
            disp('Vocal ''i'' detectada.');
            imshow(image_paths{3}); % Cambia la ruta a tu imagen
        case 'o'
            disp('Vocal ''o'' detectada.');
            imshow(image_paths{4}); % Cambia la ruta a tu imagen
        case 'u'
            disp('Vocal ''u'' detectada.');
            imshow(image_paths{5}); % Cambia la ruta a tu imagen
        otherwise
            disp('No se pudo identificar la vocal.');
    end
    
    % Pausa para permitir ver la imagen antes de procesar el siguiente archivo
    pause(1.5);
end

function moverMouse(comando)
    import java.awt.Robot;
    import java.awt.event.*;
    mouse = Robot;
    
    % Obtener la posición actual del mouse
    p = java.awt.MouseInfo.getPointerInfo().getLocation();
    x = p.getX();
    y = p.getY();
    
    if strcmp(comando, 'derecha')
        mouse.mouseMove(x + 100, y); % Mueve el mouse 100 píxeles a la derecha
    elseif strcmp(comando, 'izquierda')
        mouse.mouseMove(x - 100, y); % Mueve el mouse 100 píxeles a la izquierda
    end
end

% Ejemplo de uso
% moverMouse('derecha');
