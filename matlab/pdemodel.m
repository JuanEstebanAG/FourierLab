% This script is written and read by pdetool and should NOT be edited.
% There are two recommended alternatives:
% 1) Export the required variables from pdetool and create a MATLAB script
%    to perform operations on these.
% 2) Define the problem completely using a MATLAB script. See
%    https://www.mathworks.com/help/pde/examples.html for examples
%    of this approach.
function pdemodel
pdeModeler('new'); % Inicialización del PDE Modeler

% Establecimiento de la geometría
[pde_fig, ax] = pdeinit;
pdetool('appl_cb', 9);
set(ax, 'DataAspectRatio', [1 1 1]);
set(ax, 'PlotBoxAspectRatio', [1 1 1]);
set(ax, 'XLimMode', 'auto');
set(ax, 'YLimMode', 'auto');
set(ax, 'XTickMode', 'auto');
set(ax, 'YTickMode', 'auto');
pdeellip(0, 0, 1, 1, 0, 'E1');
pderect([-0.97499999999999998 0.97499999999999998 0.20000000000000001 -0.20000000000000001], 'R1');
set(findobj(get(pde_fig, 'Children'), 'Tag', 'PDEEval'), 'String', 'E1+R1');

% Condiciones de contorno
pdetool('changemode', 0)
pdesetbd(8, 'dir', 1, '1', '100'); % Temperatura alta en el borde 8
pdesetbd(7, 'dir', 1, '1', '100'); % Temperatura alta en el borde 7
pdesetbd(6, 'dir', 1, '1', 'atan2(-y, x)');
pdesetbd(5, 'dir', 1, '1', '-atan2(-y, -x)');

% Generación de malla
setappdata(pde_fig, 'Hgrad', 1.3);
setappdata(pde_fig, 'refinemethod', 'regular');
setappdata(pde_fig, 'jiggle', char('on', 'mean', ''));
setappdata(pde_fig, 'MesherVersion', 'preR2013a');
pdetool('initmesh');
pdetool('refine');

% Coeficientes de la PDE
c = '1.0';
a = '1.0';
f = '(1.0)+(1.0).*(0.0)';
d = '1.0';
c_rect = '1e-6'; % Baja conductividad térmica para el rectángulo

pdeseteq(1, ...
['(x >= -0.975 & x <= 0.975 & y >= -0.2 & y <= 0.2) * ' c_rect ' + (x < -0.975 | x > 0.975 | y < -0.2 | y > 0.2) * ' c], ...
a, f, d, ...
'0:10', ...
'0.0', ...
'0.0', ...
'[0 100]');
setappdata(pde_fig, 'currparam', ...
[c ';' ...
'1.0'; ...
'1.0'; ...
'1.0'; ...
'1.0'; ...
'0.0']);

% Parámetros de resolución
setappdata(pde_fig, 'solveparam', ...
char('0', '8898', '10', 'pdeadworst', ...
'0.5', 'longest', '1', '1', '', 'fixed', 'inf'));

% Configuración de gráficos
setappdata(pde_fig, 'plotflags', [1 1 1 1 1 1 7 1 0 0 0 1 1 1 0 1 0 1]);
setappdata(pde_fig, 'colstring', '');
setappdata(pde_fig, 'arrowstring', '');
setappdata(pde_fig, 'deformstring', '');
setappdata(pde_fig, 'heightstring', '');

% Resolución de la PDE
pdetool('solve');
