# Beauty Retail Intelligence

[English](README.md) | Español

## Descripción del proyecto

Beauty Retail Intelligence es un proyecto personal de portafolio de análisis de datos sobre un comercio colombiano ficticio de productos para el cuidado de la piel y el cuidado personal. Abarca de enero de 2024 a diciembre de 2025 e incluye la generación y limpieza de datos sintéticos, el análisis financiero, consultas SQL y un tablero ejecutivo.

## Problema de negocio

El comercio necesita entender qué factores se asocian con los ingresos, dónde se observan márgenes brutos más bajos y cómo varían las ventas según el periodo, el producto, el canal y la actividad de los clientes. El análisis ofrece un punto de partida para evaluar decisiones de inventario, precios y promociones.

## Objetivos del proyecto

- Crear un conjunto de datos reproducible y documentar las decisiones sobre calidad de datos.
- Calcular y validar indicadores comerciales y financieros con Pandas y SQLite.
- Identificar patrones estacionales, productos con margen bajo y hábitos de compra.
- Presentar recomendaciones de negocio con acciones de seguimiento medibles.

## Descripción del conjunto de datos

El generador utiliza la semilla 20261127. El archivo original contiene 10.035 filas, entre ellas 35 copias duplicadas de filas válidas, y 10.000 transacciones distintas. Cada transacción corresponde a un producto y puede incluir varias unidades. La simulación abarca seis ciudades colombianas, dos canales de venta, cuatro marcas, cuatro categorías y 12 productos.

| Campos | Descripción |
| --- | --- |
| transaction_id, purchase_date | Identificador de compra y fecha (AAAA-MM-DD) |
| customer_id, city, sales_channel | Identificador sintético del cliente, ciudad registrada y canal de venta en línea o tienda física |
| brand, category, product | Atributos del catálogo |
| quantity, unit_price_cop, unit_cost_cop | Unidades, precio de lista por unidad y costo por unidad |
| discount_pct, payment_method | Descuento en puntos porcentuales y método de pago |

Todas las compras, los clientes y las marcas son sintéticos. Los CSV generados y la base SQLite se excluyen de Git y se reconstruyen localmente.

## Herramientas y tecnologías

Python 3.12, Pandas, NumPy, Matplotlib, Seaborn, Jupyter Notebook, SQLite mediante el módulo estándar sqlite3 de Python, Git y GitHub.

## Estructura del proyecto

| Ruta | Propósito |
| --- | --- |
| [scripts/generate_transactions.py](scripts/generate_transactions.py) | Generar los datos originales con una semilla fija |
| [notebooks/01_data_cleaning.ipynb](notebooks/01_data_cleaning.ipynb) | Explorar, limpiar, validar y exportar las transacciones |
| [notebooks/02_exploratory_analysis.ipynb](notebooks/02_exploratory_analysis.ipynb) | Calcular indicadores y explorar tendencias y rentabilidad |
| [notebooks/03_sql_analysis.ipynb](notebooks/03_sql_analysis.ipynb) | Construir la base SQLite, ejecutar consultas y exportar el tablero |
| [sql/](sql/) | Esquema de la base de datos y consultas de negocio |
| [reports/figures/](reports/figures/) | Gráficos del portafolio y tablero ejecutivo |
| [reports/business_insights.md](reports/business_insights.md) | Hallazgos, recomendaciones y limitaciones |
| data/raw/ y data/processed/ | Datos locales, registro de rechazos y base SQLite |
| [requirements.txt](requirements.txt) | Paquetes de Python con versiones fijas |

## Limpieza de datos y metodología

El desarrollo del código y la documentación se realizaron con asistencia de herramientas de inteligencia artificial.

El notebook de limpieza conserva 9.955 filas. Elimina 35 copias duplicadas, rechaza 20 filas con cantidad cero y 25 con descuentos inválidos, y guarda las 80 filas excluidas junto con su número de línea de origen y el motivo de exclusión. Normaliza 40 nombres de ciudades y usa **Unknown** para 45 ciudades y 50 métodos de pago faltantes. El CSV original se conserva intacto.

Las ventas brutas se calculan multiplicando las unidades por el precio de lista. Los ingresos netos son las ventas brutas menos los descuentos. La utilidad bruta se obtiene restando el costo de mercancía vendida (COGS) de los ingresos netos. El margen bruto divide la utilidad bruta total por los ingresos netos totales. El ticket promedio usa los ingresos netos por transacción. Un cliente recurrente realizó al menos dos compras en los 24 meses analizados. Las tasas de crecimiento quedan en blanco para los meses que carecen de un periodo comparable.

## Indicadores clave de desempeño

| Indicador | Resultado |
| --- | ---: |
| Transacciones | 9.955 |
| Ventas brutas | COP 878.882.000 |
| Descuentos totales | COP 35.748.300 |
| Ingresos netos | COP 843.133.700 |
| Costo de mercancía vendida (COGS) | COP 501.188.000 |
| Utilidad bruta | COP 341.945.700 |
| Margen bruto | 40,56 % |
| Ticket promedio | COP 84.694,50 |
| Unidades vendidas | 14.078 |
| Clientes únicos | 2.197 |
| Tasa de clientes recurrentes | 81,66 % |
| Crecimiento de ingresos de diciembre de 2025 frente a noviembre de 2025 | +11,12 % |
| Crecimiento de ingresos de diciembre de 2025 frente a diciembre de 2024 | +7,41 % |
| Crecimiento de ingresos de 2025 frente a 2024 | +10,87 % |

## Tablero ejecutivo

![Indicadores y gráficos de ingresos mensuales, márgenes por categoría, marcas, descuentos y frecuencia de compra](reports/figures/executive_summary.png)

## Hallazgos principales

- Diciembre lideró en ambos años. En diciembre de 2025, los ingresos netos alcanzaron COP 52.119.150.
- Protección solar generó los mayores ingresos por categoría. Cuidado facial obtuvo el mayor margen bruto por categoría, con 46,29 %.
- Champú de avena y Protector corporal SPF 50 superaron la mediana de ingresos por producto. Sus márgenes fueron 30,57 % y 24,92 %, ambos inferiores al margen global de 40,56 %.
- El margen bruto fue de 43,02 % en las ventas sin descuento y de 22,10 % en las ventas con descuentos superiores al 20 %. Es una asociación observada dentro de la simulación.
- Las tiendas físicas generaron el 62,11 % de los ingresos netos. En el conjunto de ambos canales, 1.794 clientes realizaron al menos dos compras.

## Recomendaciones de negocio

- Planificar el inventario y el personal para diciembre. Hacer seguimiento a los quiebres de inventario y al error de pronóstico.
- Revisar los costos de proveedor, los precios y las promociones de los dos productos con margen bajo e ingresos superiores a la mediana.
- Usar metas de ingresos y margen para asignar espacio a las categorías.
- Probar distintos niveles de descuento en el canal en línea con grupos comparables. Medir la conversión y la utilidad bruta.
- Probar una campaña de segunda compra con un periodo fijo de seguimiento. Consulta el [informe de negocio](reports/business_insights.md) para ver las métricas y los próximos pasos.

## Análisis SQL

La base de datos relaciona transacciones, productos y clientes. El notebook de SQL ejecuta 17 consultas, comprueba las claves foráneas y la integridad de la base, y compara los resultados con Pandas. Las consultas avanzan desde filtros, agrupaciones y uniones hasta subconsultas, expresiones de tabla comunes (CTE) y funciones de ventana.

- [01_create_tables.sql](sql/01_create_tables.sql) define el esquema y la vista con los cálculos financieros.
- [02_business_queries.sql](sql/02_business_queries.sql) cubre totales, segmentos y volúmenes por producto.
- [03_advanced_queries.sql](sql/03_advanced_queries.sql) cubre crecimiento, recompra, descuentos y clasificaciones.

## Cómo ejecutar el proyecto

Descarga el repositorio o clónalo con Git. Abre la carpeta raíz del proyecto en PowerShell. Usa Python 3.12 y guarda el proyecto en una ruta corta de Windows para evitar problemas durante la instalación de paquetes.

```powershell
python --version
python -m venv .venv
$python = ".\.venv\Scripts\python.exe"
& $python -m pip install -r requirements.txt
& $python -m pip check
& $python -m ipykernel install --sys-prefix --name beauty-retail-intelligence --display-name "Python 3.12 (Beauty Retail Intelligence)"
& $python scripts/generate_transactions.py
& $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=120 notebooks/01_data_cleaning.ipynb
& $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=120 notebooks/02_exploratory_analysis.ipynb
& $python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=120 notebooks/03_sql_analysis.ipynb
```

Los comandos regeneran el dataset limpio de 9.955 filas, el registro de rechazos, la base SQLite y los siete gráficos. También actualizan las salidas de los notebooks en sus archivos. Para explorarlos de forma interactiva, ejecuta `& $python -m notebook` y selecciona **Python 3.12 (Beauty Retail Intelligence)**.

## Limitaciones

Los datos sintéticos reflejan los supuestos del generador. No permiten determinar la demanda real en Colombia ni el efecto causal de los descuentos. Como cada transacción cubre un único producto, el modelo no permite analizar canastas de varios productos. La utilidad bruta tiene en cuenta el costo de los productos. El dataset carece de gastos operativos e impuestos para estimar la utilidad neta, y tampoco incluye devoluciones ni niveles de inventario.

## Autora

**Nair Giovanna Marín Navas**

Aspirante a analista de datos | Python, SQL e inteligencia de negocios

GitHub: [nairmarin0308-beep](https://github.com/nairmarin0308-beep)
