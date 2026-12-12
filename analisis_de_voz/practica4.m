% Pedir al usuario el tipo de gráfico
prompt = 'Ingrese el tipo de gráfico (1: Barra, 2: Placa rectangular, 3: Plato circular): ';
graph_type = input(prompt);

if graph_type == 1
    % Gráfico de distribución de calor en una barra
    % Parámetros del problema
    L = 1; % Longitud de la barra
    Nx = 50; % Número de nodos
    delta_x = L / (Nx + 1); % Espaciamiento entre nodos
    delta_t = 0.01; % Paso de tiempo
    t_total = 1; % Tiempo total de simulación

    % Pedir al usuario la función de calor inicial
    prompt = 'Ingrese la función de calor inicial para la barra: ';
    heat_function = input(prompt, 's');
    f = str2func(['@(x) ' heat_function]);

    % Condiciones iniciales
    x = linspace(0, L, Nx);
    u = f(x); % Vector de temperaturas inicializado con la función de calor inicial

    % Crear la figura y el gráfico
    figure;
    plot_handle = plot(x, u);
    xlabel('Posición (x)');
    ylabel('Temperatura');
    title('Distribución de calor en la barra');

    % Parámetros para la simulación
    num_steps = t_total / delta_t; % Número de pasos de tiempo

    % Bucle principal de la simulación
    for step = 1:num_steps
        u_new = u;

        % Aplicar el método de diferencias finitas para calcular las temperaturas en el siguiente paso de tiempo
        for i = 2:Nx-1
            u_new(i) = u(i) + (delta_t / delta_x^2) * (u(i+1) - 2*u(i) + u(i-1));
        end

        % Actualizar el vector de temperaturas
        u = u_new;

        % Actualizar el gráfico dinámicamente
        set(plot_handle, 'YData', u);
        drawnow;
    end


elseif graph_type == 2
    % Gráfico de distribución de calor en una placa rectangular
    % Parámetros del problema
    Lx = 1; % Longitud de la placa en el eje x
    Ly = 1; % Longitud de la placa en el eje y
    Nx = 50; % Número de nodos en el eje x
    Ny = 50; % Número de nodos en el eje y
    delta_x = Lx / (Nx + 1); % Espaciamiento entre nodos en el eje x
    delta_y = Ly / (Ny + 1); % Espaciamiento entre nodos en el eje y
    delta_t = 0.01; % Paso de tiempo
    t_total = 1; % Tiempo total de simulación

    % Pedir al usuario la función de calor inicial
    prompt = 'Ingrese la función de calor inicial para la placa rectangular: ';
    heat_function = input(prompt, 's');
    f = str2func(['@(x, y) ' heat_function]);

    % Condiciones iniciales
    x = linspace(0, Lx, Nx);
    y = linspace(0, Ly, Ny);
    [X, Y] = meshgrid(x, y);
    u = f(X, Y); % Matriz de temperaturas inicializada con la función de calor inicial

    % Crear la figura y el gráfico
    figure;
    h = imagesc(x, y, u);
    xlabel('Eje x');
    ylabel('Eje y');
    title('Distribución de calor en la placa rectangular');
    colorbar;

    % Parámetros para la simulación
    num_steps = t_total / delta_t; % Número de pasos de tiempo

    % Bucle principal de la simulación
    for step = 1:num_steps
        u_new = u;

        % Aplicar el método de diferencias finitas para calcular las temperaturas en el siguiente paso de tiempo
        for i = 2:Nx-1
            for j = 2:Ny-1
                u_new(i, j) = u(i, j) + (delta_t / delta_x^2) * (u(i+1, j) - 2*u(i, j) + u(i-1, j)) ...
                    + (delta_t / delta_y^2) * (u(i, j+1) - 2*u(i, j) + u(i, j-1));
            end
        end

        % Actualizar el vector de temperaturas
        u = u_new;

        % Actualizar el gráfico dinámicamente
        set(h, 'CData', u);
        drawnow;
    end

    
elseif graph_type == 3
    % Gráfico de distribución de calor en un plato circular
    % Parámetros del problema
    R = 1; % Radio del plato
    Nr = 50; % Número de nodos radiales
    Ntheta = 100; % Número de nodos angulares
    delta_r = R / (Nr + 1); % Espaciamiento entre nodos radiales
    delta_theta = 2*pi / Ntheta; % Espaciamiento entre nodos angulares
    delta_t = 0.01; % Paso de tiempo
    t_total = 1; % Tiempo total de simulación

    % Pedir al usuario la función de calor inicial
    prompt = 'Ingrese la función de calor inicial para el plato circular: ';
    heat_function = input(prompt, 's');
    f = str2func(['@(r,theta) ' heat_function]);

    % Condiciones iniciales
    r = linspace(0, R, Nr);
    theta = linspace(0, 2*pi, Ntheta);
    [R, Theta] = meshgrid(r, theta);
    u = f(R, Theta); % Matriz de temperaturas inicializada con la función de calor inicial

    % Convertir coordenadas polares a cartesianas para el gráfico
    X = R .* cos(Theta);
    Y = R .* sin(Theta);

    % Crear la figura y el gráfico
    figure;
    h = pcolor(X, Y, u);
    axis equal;
    xlabel('Eje x');
    ylabel('Eje y');
    title('Distribución de calor en el plato circular');
    colorbar;

    % Parámetros para la simulación
    num_steps = t_total / delta_t; % Número de pasos de tiempo

    % Bucle principal de la simulación
    for step = 1:num_steps
        u_new = u;

        % Aplicar el método de diferencias finitas para calcular las temperaturas en el siguiente paso de tiempo
        for i = 2:Nr-1
            for j = 2:Ntheta-1
                u_new(i, j) = u(i, j) + (delta_t / delta_r^2) * (u(i+1, j) - 2*u(i, j) + u(i-1, j)) ...
                    + (delta_t / (r(i)^2 * delta_theta^2)) * (u(i, j+1) - 2*u(i, j) + u(i, j-1));
            end
        end

        % Actualizar el vector de temperaturas
        u = u_new;

        % Actualizar el gráfico dinámicamente
        set(h, 'CData', u);
        drawnow;
    end
else
    disp('Tipo de gráfico no válido');
end