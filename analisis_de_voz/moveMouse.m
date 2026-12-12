function moveMouse(dx, dy)
    % Crea un objeto Robot para controlar el ratón
    robot = java.awt.Robot;
    
    % Extraído con el comando con get cero
    % Obtiene la posición actual del ratón
    mousePos = java.awt.MouseInfo.getPointerInfo().getLocation();
    x = mousePos.getX();
    y = mousePos.getY();
    
    % Calcula la nueva posición
    new_x = x + dx;
    new_y = y + dy;
    
    % Mueve el ratón a la nueva posición
    robot.mouseMove(new_x, new_y);
end
