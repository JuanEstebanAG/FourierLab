import numpy as np
import matplotlib.pyplot as plt

# Definir la función transformada de Fourier
def F_omega(omega):
    return (2 * np.sin(omega)) / (omega**2) * (omega - 1)

# Rango de frecuencias
omega = np.linspace(-1000, 1000, 360)

# Calcular el espectro
espectro = np.abs(F_omega(omega))

# Graficar el espectro
plt.figure(figsize=(10, 6))
plt.plot(omega, espectro, label='Espectro de f(t)')
plt.title('Espectro Josué y Esteban')
plt.xlabel('Frecuencia ω')
plt.ylabel('|F(ω)|')
plt.grid(True)
plt.legend()
plt.show()
