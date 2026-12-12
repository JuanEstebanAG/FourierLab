clear all; close all; clc;

% Configuración de grabación de audio
Fs = 44100; % Frecuencia de muestreo
nBits = 16; % Resolución de bits
nChannels = 1; % Número de canales (mono)
ID = -1; % Dispositivo de entrada de audio predeterminado

% Definición de las vocales
vowels = {'a', 'e', 'i', 'o', 'u'};
image_paths = {'E:\USER\Desktop\a.jpg', 'E:\USER\Desktop\e.jpg', ...
               'E:\USER\Desktop\i.jpg', 'E:\USER\Desktop\o.jpg', 'E:\USER\Desktop\u.jpg'};

% Número de picos significativos teóricos para cada vocal
num_peaks = [8, 4, 3, 4, 4];

% Rango de frecuencias para cada vocal
frequency_ranges = {
    [650 800; 550 600; 670 700; 580 600; 750 800; 90 100; 770 790; 660 680],  % 'a'
    [320 530; 320 530; 420 530; 420 530],                                     % 'e'
    [420 300; 240 400; 330 400],                                              % 'i'
    [160 240; 310 240; 250 460; 230 740],                                     % 'o'
    [210 370; 210 370; 210 320; 470 500]                                      % 'u'
};

% Rango de amplitudes para cada vocal
amplitude_ranges = {
    [0.04; 0.04; 0.03; 0.03; 0.03; 0.02; 0.02; 0.02],  % 'a'
    [0.12; 0.09; 0.08; 0.07],                          % 'e'
    [0.08; 0.07; 0.05],                                % 'i'
    [0.1; 0.09; 0.06; 0.04],                           % 'o'
    [0.03; 0.02; 0.01; 0.01]                           % 'u'
};

% Grabar audio
recObj = audiorecorder(Fs, nBits, nChannels, ID);
disp('Empieza a hablar.');
recordblocking(recObj, 2);
disp('Fin de la grabación.');
myRecording = getaudiodata(recObj);

% Normalizar la señal de audio
myRecording = myRecording / max(abs(myRecording));

% Mostrar la forma de onda y el espectro de amplitud en la misma figura
figure;
subplot(2,1,1);
plot(myRecording);
title('Forma de onda de la grabación');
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
pause(3);

% Identificación de picos significativos
threshold = 0.01; % Ajustar según sea necesario
[peaks, locs] = findpeaks(2 * abs(Y(1:NFFT / 2 + 1)), 'MinPeakHeight', threshold);

% Ordenar los picos por amplitud descendente y obtener los picos relevantes
[sorted_peaks, sorted_indices] = sort(peaks, 'descend');
num_significant_peaks = max(num_peaks);
top_peaks = sorted_peaks(1:min(num_significant_peaks, length(sorted_peaks)));
top_freqs = f(locs(sorted_indices(1:min(num_significant_peaks, length(sorted_indices)))));

disp('Picos más altos para la grabación:');
disp('Frecuencia (Hz) | Amplitud');

% Asegurarse de que las matrices tengan las mismas dimensiones
top_freqs = top_freqs(:); % Convertir a columna
top_peaks = top_peaks(:); % Convertir a columna

disp([top_freqs, top_peaks]);

% Inicializar variables para determinar la vocal detectada
detected_vowel = '';
max_match_count = 0;

% Comparar frecuencias detectadas con los rangos de frecuencias y amplitudes
for k = 1:length(vowels)
    match_count = 0;
    for i = 1:length(top_freqs)
        if any(frequency_ranges{k}(:,1) <= top_freqs(i) & top_freqs(i) <= frequency_ranges{k}(:,2) & ...
               top_peaks(i) >= amplitude_ranges{k})
            match_count = match_count + 1;
        end
    end
    if match_count > max_match_count
        max_match_count = match_count;
        detected_vowel = vowels{k};
    end
end

% Mostrar la imagen correspondiente a la vocal detectada
if ~isempty(detected_vowel)
    disp(['Vocal ''', detected_vowel, ''' detectada.']);
    switch detected_vowel
        case 'a'
            imshow(image_paths{1});
        case 'e'
            imshow(image_paths{2});
        case 'i'
            imshow(image_paths{3});
        case 'o'
            imshow(image_paths{4});
        case 'u'
            imshow(image_paths{5});
    end
else
    disp('No se pudo identificar la vocal.');
end

% Pausa para permitir ver la imagen antes de finalizar
pause(0.5);
