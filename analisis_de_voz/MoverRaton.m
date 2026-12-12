clear all; close all; clc;

% Configuración de grabación de audio
Fs = 44100; % Frecuencia de muestreo
nBits = 16; % Resolución de bits
nChannels = 1; % Número de canales (mono)
ID = -1; % Dispositivo de entrada de audio predeterminado

% Definición de los comandos y los movimientos correspondientes
commands = {'derecha', 'izquierda', 'arriba', 'abajo', 'imagen'};
movements = [300, 0; -300, 0; 0, -300; 0, 300; 0, 0]; % Movimientos en [dx, dy], imagen no necesita movimiento

% Rango de frecuencias (aproximado) para cada comando
frequency_ranges = {
    [350 400; 450 550; 150 200; 70 130],           % 'derecha'
    [430 450; 120 125; 40 100; 120 180; 200 320],  % 'izquierda'
    [55 125; 850 950; 850 950; 910 970],           % 'arriba'
    [30 120; 100 110; 220 250; 50 100],            % 'abajo'
    [35 230; 610 650; 900 930; 820 930]            % 'imagen'
};

%arreglar las frecuencias de imagen

% Ruta de la imagen
image_path = 'E:\USER\Desktop\hola.png';

% Grabar audio
recObj = audiorecorder(Fs, nBits, nChannels, ID);
disp('Por favor, diga un comando (derecha, izquierda, arriba, abajo, imagen).');
recordblocking(recObj, 2);
disp('Fin de la grabación.');
myRecording = getaudiodata(recObj);

% Normalizar la señal de audio
myRecording = myRecording / max(abs(myRecording));

% Análisis de Fourier
L = length(myRecording);
NFFT = 2^nextpow2(L); % Siguiente potencia de 2 desde la longitud de y
Y = fft(myRecording, NFFT) / L;
f = Fs / 2 * linspace(0, 1, NFFT / 2 + 1);

% Identificación de picos significativos
threshold = 0.01; % Ajustar según sea necesario
[peaks, locs] = findpeaks(2 * abs(Y(1:NFFT / 2 + 1)), 'MinPeakHeight', threshold);

% Ordenar los picos por amplitud descendente y obtener los picos relevantes
[sorted_peaks, sorted_indices] = sort(peaks, 'descend');
num_significant_peaks = 8; % Número máximo de picos a considerar
top_peaks = sorted_peaks(1:min(num_significant_peaks, length(sorted_peaks)));
top_freqs = f(locs(sorted_indices(1:min(num_significant_peaks, length(sorted_indices)))));

disp('Picos más altos para la grabación:');
disp('Frecuencia (Hz) | Amplitud');

% Asegurarse de que las matrices tengan las mismas dimensiones
top_freqs = top_freqs(:); % Convertir a columna
top_peaks = top_peaks(:); % Convertir a columna

disp([top_freqs, top_peaks]);

% Inicializar variables para determinar el comando detectado
detected_command = '';
max_match_count = 0;

% Comparar frecuencias detectadas con los rangos de frecuencias
for k = 1:length(commands)
    match_count = 0;
    for i = 1:length(top_freqs)
        if any(frequency_ranges{k}(:,1) <= top_freqs(i) & top_freqs(i) <= frequency_ranges{k}(:,2))
            match_count = match_count + 1;
        end
    end
    if match_count > max_match_count
        max_match_count = match_count;
        detected_command = commands{k};
    end
end

% Ejecutar la acción según el comando detectado
if ~isempty(detected_command)
    disp(['Comando detectado: ', detected_command]);
    idx = find(strcmp(commands, detected_command));
    if ~isempty(idx)
        dx = movements(idx, 1);
        dy = movements(idx, 2);
        if strcmp(detected_command, 'imagen')
            % Mostrar la imagen
            figure;
            imshow(imread(image_path));
            title('Imagen detectada: hola.png');
        else
            % Mover el ratón
            moveMouse(dx, dy);
        end
    end
else
    disp('No se pudo identificar el comando.');
end
