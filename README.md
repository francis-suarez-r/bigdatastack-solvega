<!-- bigdatastack:inicio -->
# Solvega Energía

Comercializadora de luz y gas (Xirivella, Valencia). Entras como analista junior en una comercializadora de energía. Ventas dice que febrero baja por el precio y tiene un comité a las 13:00, y nadie sabe aún si 4.435 contratos son muchos o pocos. Después vendrán una hoja de comisiones que suma bien, dos cifras que cuentan fechas distintas y una tabla de lecturas que no tiene huecos.

**Análisis de Datos · empresa 1 de 5** · Llevo 2 encargos de 4.

## Qué he hecho

### Encargo 1 · 4.435 contratos: ¿buen mes o desastre?

- He comprobado una cifra con mi propia consulta antes de fiarte de ella
- He comparado febrero con el año anterior y canal por canal
- He separado dónde baja de por qué baja
- He escrito una nota que dice qué sé y qué no

[Ver la carpeta](encargo-01-4-435-contratos-buen-mes-o-desastre/)

### Encargo 2 · Un total impecable antes de pagar

- He comprobado una hoja con una consulta tuya antes de fiarte de su total
- He encontrado ocho filas mal en una hoja que sumaba bien
- He dejado una copia corregida sin tocar el original
- He escrito una nota que dice qué falla, a quién, cuánto y qué no sé

[Ver la carpeta](encargo-02-un-total-impecable-antes-de-pagar/)

## Qué he aprendido

- **Encargo 1.** Para saber si una cifra es mucho o poco, compárala con algo. Aquí, el 4.435 era cierto desde las 10:05, y para saber si era mucho hizo falta el 5.040 de un año antes.
- **Encargo 2.** Aunque el total cuadre, alguna fila puede estar mal. Aquí, el total de la hoja cuadraba con Contabilidad al céntimo y ocho de las nueve agencias cobraban distinto de lo que les tocaba.

## Cómo ejecutarlo

Desde esta carpeta, con Python 3.12:

```bash
python -m venv .venv
source .venv/bin/activate   # En Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

Cada consulta de SQL se ejecuta con DuckDB sobre los ficheros de `datos/`:

```bash
python ejecutar_sql.py encargo-01-.../01-....sql
```

Los ficheros de Python se lanzan también desde aquí, porque leen `datos/` con una ruta relativa: `python encargo-01-.../02-....py`.

## Licencia

Los datos de `datos/` son de bigdatastack.dev, con licencia CC BY-NC 4.0: se pueden reutilizar citando la fuente y sin uso comercial ([LICENCIA-DATOS.md](LICENCIA-DATOS.md)). El código y las notas son míos.

---

Proyecto guiado de [bigdatastack.dev](https://bigdatastack.dev/profesion/analisis-datos/mundo-real/camino-solvega?utm_source=github&utm_medium=repo&utm_campaign=solvega). La empresa es ficticia y los datos son sintéticos. Parte del código venía escrito como punto de partida.
<!-- bigdatastack:fin -->
