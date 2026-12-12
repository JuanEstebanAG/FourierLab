import pandas as pd
import matplotlib.pyplot as plt

# Cargar datos desde el archivo CSV
datos = pd.read_csv("nombre_del_archivo.csv")

# Suponiendo que tus datos tengan columnas 'tiempo' y 'liberacion'
# Puedes ajustar esto según la estructura real de tus datos
tiempo = datos['tiempo']
liberacion_condicion1 = datos['liberacion_condicion1']
liberacion_condicion2 = datos['liberacion_condicion2']
liberacion_condicion3 = datos['liberacion_condicion3']

# Crear gráfico
plt.figure(figsize=(10, 6))

# Superponer las diferentes curvas de liberación
plt.plot(tiempo, liberacion_condicion1, label='Condición 1')
plt.plot(tiempo, liberacion_condicion2, label='Condición 2')
plt.plot(tiempo, liberacion_condicion3, label='Condición 3')

# Añadir etiquetas y título
plt.xlabel('Tiempo')
plt.ylabel('Liberación')
plt.title('Curvas de Liberación para Diferentes Condiciones')
plt.legend()

# Mostrar el gráfico
plt.show()
