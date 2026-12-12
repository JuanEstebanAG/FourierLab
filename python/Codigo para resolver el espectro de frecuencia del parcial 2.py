# Serie de Fourier, espectro con n coeficientes
# Lathi ej 6.1 p599
import numpy as np
import sympy as sym

# INGRESO
t = sym.Symbol('t', real=True,)

T0 = sym.pi ; t0 = 0 # periodo ; t_inicio
ft = sym.exp(-t)
n = 10  # número de coeficientes

t_a = t0   # intervalo de t =[t_a,t_b]
t_b = t0 + T0

# PROCEDIMIENTO
serieF = sym.fourier_series(ft,(t,t0,t0+T0))
serieFk = serieF.truncate(n)

def fourier_series_coef(serieF,n,T0, casicero=1e-10):
    ''' coeficientes de serie de Fourier
        ak,bk,ck_mag, ck_fase
    '''
    w0 = 2*sym.pi/T0
    ak = [float(serieF.a0.evalf())]
    bk = [0]; k_i=[0]
    ak_coef = serieF.an
    bk_coef = serieF.bn
    ck_mag  = [ak[0]] ; ck_fase = [0]
    for i in range(1,n,1):
        ak_valor = ak_coef.coeff(i).subs(t,0)
        ak_valor = float(ak_valor.evalf())
        ak.append(ak_valor)
        bk_term = bk_coef.coeff(i).evalf()
        bk_valor = 0
        term_mul = sym.Mul.make_args(bk_term)
        for term_k in term_mul:
            if not(term_k.has(sym.sin)):
                bk_valor = float(term_k)
            else: # sin(2*w0*t)
                ki = term_k.args[0].subs(t,1)/w0
        bk.append(bk_valor)
        k_i.append(i)
        
        # magnitud y fase
        ak_signo = 1 ; bk_signo = 1
        if abs(ak_valor)>casicero:
            ak_signo = np.sign(ak_valor)
        if abs(bk_valor)>casicero:
            bk_signo = np.sign(bk_valor)
        signo_ck = ak_signo*bk_signo
        ck_mvalor = signo_ck*np.sqrt(ak_valor**2 + bk_valor**2)
        ck_mag.append(ck_mvalor)
        pendiente = np.nan
        if (abs(ak_valor)>=casicero):
            pendiente = -bk_valor/ak_valor
        ck_fvalor = np.arctan(pendiente)
        ck_fase.append(ck_fvalor)
    coef_fourier = {'k_i': k_i,'ak': ak,'bk': bk,
                    'ck_mag' : ck_mag,'ck_fase': ck_fase}
    return (coef_fourier)

coef_fourier = fourier_series_coef(serieF,n,T0)



# SALIDA
#print('\n serie de Fourier fs(t): ')
#sym.pprint(serieF)

print('\n serie de Fourier fs(t), n términos no cero: ')
term_suma = sym.Add.make_args(serieFk)
for term_k in term_suma:
    operador = '+'
    factor_mul = sym.Mul.make_args(term_k)
    for factor_k in factor_mul:
        if not(factor_k.has(t)):
            if sym.sign(factor_k)<0:
                operador = ''
    print(operador,term_k.evalf())

print('\n coeficientes: ')
m = len(coef_fourier['k_i'])
print(list(coef_fourier.keys()))
for i in range(0,m,1):
    print(str(coef_fourier['k_i'][i]),
          'ak:',str(coef_fourier['ak'][i]),
          'bk:',str(coef_fourier['bk'][i]) )
    print('  ','ck_mag:',str(coef_fourier['ck_mag'][i]),
          'ck_fase:',str(coef_fourier['ck_fase'][i]) )
    


# Grafica

import sympy as sp
import numpy as np
import matplotlib.pyplot as plt

# Define la variable simbólica t
t = sp.symbols('t')

# Define la serie de Fourier en términos de t
fs_t = 0.304554468779694 + \
       0.121821787511877*sp.cos(2*t) + \
       0.0358299375034934*sp.cos(4*t) + \
       0.0164624037178213*sp.cos(6*t) + \
       0.00937090673168288*sp.cos(8*t) + \
       0.00603078155999393*sp.cos(10*t) + \
       0.00420075129351302*sp.cos(12*t) + \
       0.0030919235409106*sp.cos(14*t) + \
       0.00237007368700151*sp.cos(16*t) + \
       0.00187418134633658*sp.cos(18*t) + \
       0.243643575023755*sp.sin(2*t) + \
       0.143319750013974*sp.sin(4*t) + \
       0.0987744223069277*sp.sin(6*t) + \
       0.0749672538534631*sp.sin(8*t) + \
       0.0603078155999393*sp.sin(10*t) + \
       0.0504090155221562*sp.sin(12*t) + \
       0.0432869295727484*sp.sin(14*t) + \
       0.0379211789920241*sp.sin(16*t) + \
       0.0337352642340584*sp.sin(18*t)

# Convertir la función SymPy a una función lambda que se pueda evaluar numéricamente
fs_numeric = sp.lambdify(t, fs_t, 'numpy')

# Crear un conjunto de valores de t para evaluar la función
t_values = np.linspace(0, 10, 1000)

# Evaluar la función en los valores de t
fs_values = fs_numeric(t_values)

# Graficar la función
plt.figure(figsize=(10, 6))
plt.plot(t_values, fs_values, label='fs(t)')
plt.title('Serie de Fourier')
plt.xlabel('t')
plt.ylabel('fs(t)')
plt.grid(True)
plt.legend()
plt.show()



#Espectro

import numpy as np
import matplotlib.pyplot as plt

# Coeficientes de Fourier proporcionados
ak = [0.3045544687796937, 0.12182178751187747, 0.03582993750349338, 0.016462403717821282,
      0.009370906731682883, 0.006030781559993935, 0.004200751293513017, 0.0030919235409105957,
      0.002370073687001507, 0.0018741813463365765]

bk = [0, 0.243643575023755, 0.1433197500139735, 0.0987744223069277,
      0.07496725385346308, 0.06030781559993935, 0.0504090155221562, 0.04328692957274835,
      0.03792117899202412, 0.033735264234058385]

# Calcular las magnitudes de los coeficientes
ck_magnitudes = np.sqrt(np.array(ak)**2 + np.array(bk)**2)

# Frecuencias
frequencies = np.arange(0, len(ak))

# Graficar el espectro de frecuencia
plt.figure(figsize=(10, 6))
plt.stem(frequencies, ck_magnitudes, basefmt=" ", use_line_collection=True)
plt.title('Espectro de Frecuencia')
plt.xlabel('k')
plt.ylabel('|ck|')
plt.grid(True)

# Agregar etiquetas a cada punto
for i, txt in enumerate(ck_magnitudes):
    plt.text(frequencies[i], ck_magnitudes[i], f'{ck_magnitudes[i]:.4f}', ha='left', va='bottom')


plt.show()
