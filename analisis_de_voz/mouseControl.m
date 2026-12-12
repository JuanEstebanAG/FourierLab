function mouseControl(action, dx, dy)
    % Controla el ratón en Windows utilizando funciones de la API de Windows
    % action: 'move' para mover el ratón
    % dx: desplazamiento en píxeles en el eje x
    % dy: desplazamiento en píxeles en el eje y
    
    % Cargar la biblioteca si no está cargada
    if ~libisloaded('user32')
        loadlibrary('user32.dll', 'user32.h', 'alias', 'user32');
    end

    switch action
        case 'move'
            % Llama a la función de la API de Windows para mover el ratón
            calllib('user32', 'mouse_event', 0x0001, dx, dy, 0, 0);
        case 'get_position'
            % Llama a la función de la API de Windows para obtener la posición del ratón
            [x, y] = GetMousePosition();
            disp(['Posición del ratón: (', num2str(x), ', ', num2str(y), ')']);
    end
end

function [x, y] = GetMousePosition()
    % Obtiene la posición actual del ratón
    point = libpointer('POINT', [0, 0]);
    calllib('user32', 'GetCursorPos', point);
    pos = get(point, 'Value');
    x = pos(1);
    y = pos(2);
end
