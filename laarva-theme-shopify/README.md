# LAARVA / CHARLES FLAMES - Tema Shopify Premium
## Versión 2.0 - Profesional y Listo para Producción

---

## 📦 CONTENIDO DEL PAQUETE

Este paquete contiene un **tema Shopify completo y profesional** listo para instalar en tu tienda.

### ✅ Incluye:
- **Tema Shopify completo** con estructura Liquid nativa
- **37 productos** organizados con descripciones profesionales
- **114 imágenes** de producto optimizadas
- **6 páginas básicas** redactadas profesionalmente
- **Diseño premium** responsive y moderno
- **Configuración lista** para usar

---

## 🗂️ ESTRUCTURA DEL PAQUETE

```
laarva-theme-shopify/
├── layout/               # Layout principal (theme.liquid)
├── templates/            # Templates de páginas
│   ├── index.liquid      # Homepage
│   ├── product.liquid    # Ficha de producto
│   ├── collection.liquid # Página de colección
│   ├── cart.liquid       # Carrito
│   ├── page.liquid       # Páginas genéricas
│   └── 404.liquid        # Página de error
├── sections/             # Secciones personalizables
│   ├── header.liquid     # Cabecera
│   ├── footer.liquid     # Pie de página
│   ├── hero-banner.liquid
│   ├── featured-collections.liquid
│   ├── featured-products.liquid
│   ├── brand-values.liquid
│   └── newsletter.liquid
├── snippets/             # Fragmentos reutilizables
│   ├── product-card.liquid
│   ├── meta-tags.liquid
│   └── css-variables.liquid
├── assets/               # Recursos estáticos
│   ├── css/
│   │   └── theme.css     # CSS principal (optimizado)
│   ├── js/
│   │   └── theme.js      # JavaScript funcional
│   └── products/         # 114 imágenes de productos
├── config/               # Configuración del tema
│   ├── settings_schema.json
│   └── settings_data.json
├── locales/              # Traducciones
│   └── es.json           # Español completo
├── pages/                # Contenido de páginas
│   ├── sobre-nosotros.html
│   ├── envios-devoluciones.html
│   ├── faq.html
│   ├── politica-privacidad.html
│   ├── terminos-condiciones.html
│   └── contacto.html
└── products_shopify_ready.json  # Catálogo completo de productos
```

---

## 🚀 INSTALACIÓN RÁPIDA

### Paso 1: Subir el Tema a Shopify

1. **Accede a tu Admin de Shopify:**
   ```
   https://tu-tienda.myshopify.com/admin
   ```

2. **Navega a Temas:**
   ```
   Tienda online → Temas
   ```

3. **Sube el tema:**
   - Scroll hasta "Biblioteca de temas"
   - Clic en "Agregar tema"
   - Selecciona "Subir archivo ZIP"
   - **IMPORTANTE:** Comprime SOLO el contenido de la carpeta `laarva-theme-shopify/`
     (No la carpeta misma, sino su contenido)
   - Sube el ZIP
   - Espera a que se instale

4. **Publica el tema:**
   - Una vez instalado, haz clic en "Acciones" → "Publicar"
   - O haz clic en "Personalizar" para editarlo primero

### Paso 2: Configuración Inicial

1. **Logo:**
   - En el personalizador: Configuración del tema → Logo y Branding
   - Sube tu logo (recomendado: 400x100px, fondo transparente)

2. **Colores:**
   - Configuración del tema → Colores
   - Los colores por defecto ya están optimizados
   - Puedes ajustarlos según tu preferencia

3. **Menú de navegación:**
   - Shopify Admin → Tienda online → Navegación
   - Edita "Menú principal" (main-menu)
   - Estructura recomendada:
     ```
     - Inicio (/)
     - Tienda (/collections/all)
     - Colecciones
       - Corbatas
       - Relojes
       - Polos
       - Gemelos
     - Sobre Nosotros (/pages/sobre-nosotros)
     - Contacto (/pages/contacto)
     ```

---

## 📦 IMPORTAR PRODUCTOS

### Opción 1: Importación Manual

El archivo `products_shopify_ready.json` contiene toda la información de los 37 productos.

**Para cada producto:**
1. Ve a Productos → Añadir producto
2. Usa la información del JSON:
   - `title`: Título del producto
   - `price`: Precio
   - `description`: Descripción completa
   - `vendor`: Marca (Laarva o Charles Flames)
   - `product_type`: Categoría
   - `tags`: Etiquetas
3. Sube las imágenes desde `assets/products/`
4. Asigna a la colección correspondiente

### Opción 2: Importación con App

**Apps recomendadas (gratuitas o de pago):**
- **Matrixify** (antes Excelify) - La más profesional
- **Bulk Product Edit & CSV import**
- **EZ Importer**

**Pasos:**
1. Instala la app desde Shopify App Store
2. Prepara un CSV con los datos del JSON
3. Importa el CSV
4. Sube las imágenes masivamente

### Subir Imágenes de Productos

1. **Vía Admin:**
   - Contenido → Archivos
   - Sube todas las imágenes de `assets/products/`
   - Son 114 imágenes optimizadas

2. **Nombramiento:**
   - Las imágenes están nombradas según:
     ```
     {categoria}_{producto}_{numero}.{extension}
     ```
   - Ejemplo: `corbatas_azul_lunares_rojos_5.jpg`

---

## 🏷️ CREAR COLECCIONES

Crea estas colecciones en **Productos** → **Colecciones**:

| Colección | Handle | Tipo | Descripción |
|-----------|--------|------|-------------|
| Corbatas | `corbatas` | Manual/Automática | Corbatas elegantes de seda premium |
| Relojes | `relojes` | Manual/Automática | Relojes de madera artesanales |
| Polos | `polos` | Manual/Automática | Polos de algodón premium |
| Gemelos | `gemelos` | Manual/Automática | Gemelos de diseño sofisticado |
| Packs Corbatas | `packs-corbatas` | Manual | Packs exclusivos de corbatas |
| Cinturones | `cinturones` | Manual | Cinturones de cuero genuino |
| Novedades | `novedades` | Automática | Productos recientes |
| Destacados | `destacados` | Manual | Productos seleccionados |

**Para cada colección:**
1. Añade una descripción atractiva
2. Sube una imagen representativa
3. Asigna los productos correspondientes

---

## 📄 CREAR PÁGINAS

Las páginas ya están redactadas en la carpeta `pages/`. 

**Para cada página:**
1. Ve a **Tienda online** → **Páginas** → **Añadir página**
2. Copia el contenido del archivo HTML correspondiente
3. Configura:

| Página | Handle | Archivo fuente |
|--------|--------|----------------|
| Sobre Nosotros | `sobre-nosotros` | sobre-nosotros.html |
| Envíos y Devoluciones | `envios-devoluciones` | envios-devoluciones.html |
| Preguntas Frecuentes | `faq` | faq.html |
| Política de Privacidad | `politica-privacidad` | politica-privacidad.html |
| Términos y Condiciones | `terminos-condiciones` | terminos-condiciones.html |
| Contacto | `contacto` | contacto.html |

---

## 🎨 PERSONALIZAR LA HOMEPAGE

1. **Personalizar tema** → **Homepage**

2. **Añade estas secciones (en orden):**
   - **Hero Banner**
     - Sube una imagen impactante (mínimo 1920x800px)
     - Título sugerido: "Accesorios Premium para el Hombre Moderno"
     - Subtítulo: "Diseño, calidad y estilo en cada detalle"
     - Botón: "Descubrir Colección" → `/collections/all`
   
   - **Colecciones Destacadas**
     - Añade 3-4 bloques de colecciones
     - Selecciona: Corbatas, Relojes, Polos, Gemelos
   
   - **Productos Destacados**
     - Selecciona la colección "Destacados"
     - Muestra 8 productos
   
   - **Valores de Marca**
     - Ya viene con contenido predefinido
     - Muestra: Envío gratuito, Garantía, Pago seguro, Devoluciones
   
   - **Newsletter**
     - Personaliza el título y subtítulo si lo deseas

---

## 🎯 CATÁLOGO DE PRODUCTOS

### Resumen:

| Categoría | Productos | Precio Base |
|-----------|-----------|-------------|
| Corbatas | 22 | 32,50 € |
| Relojes | 5 | 80,00 € |
| Polos | 4 | 37,50 € |
| Gemelos | 3 | 25,00 € |
| Packs Corbatas | 2 | 39,50 € |
| Cinturones | 1 | 22,00 € |

### Marcas:
- **Laarva**: 23 productos
- **Charles Flames**: 14 productos

### Características de los Productos:

Cada producto incluye:
- ✅ Título descriptivo
- ✅ Precio configurado
- ✅ Descripción profesional (150-200 palabras)
- ✅ Características detalladas
- ✅ Instrucciones de cuidado
- ✅ SKU único
- ✅ Inventario inicial (50 unidades)
- ✅ Peso configurado
- ✅ Múltiples imágenes (hasta 8 por producto)
- ✅ Tags para SEO
- ✅ Marca asignada (vendor)

---

## ⚙️ CONFIGURACIÓN DE SHOPIFY

### Información de la Tienda

**Configuración** → **General:**
- Nombre de la tienda
- Email de contacto
- Moneda: EUR (Euro)
- Zona horaria: Europa/Madrid

### Métodos de Pago

**Configuración** → **Pagos:**
- Shopify Payments (recomendado)
- PayPal
- Otros métodos según tu preferencia

### Envíos

**Configuración** → **Envíos y entrega:**

**Zonas de envío recomendadas:**

| Zona | Tarifa | Condición |
|------|--------|-----------|
| España Peninsular | Gratis | Pedidos > 50€ |
| España Peninsular | 4,95€ | Pedidos < 50€ |
| Islas Baleares | 6,95€ | Todos |
| Islas Canarias | 9,95€ | Todos |

### Impuestos

**Configuración** → **Impuestos:**
- España: IVA 21% (automático)
- Activar cobro de impuestos

---

## ✅ CHECKLIST PRE-LANZAMIENTO

Antes de publicar tu tienda, verifica:

### Tema y Diseño
- [ ] Tema instalado y publicado
- [ ] Logo subido y configurado
- [ ] Colores personalizados (si lo deseas)
- [ ] Favicon añadido
- [ ] Probado en móvil y desktop

### Contenido
- [ ] Todas las colecciones creadas
- [ ] Productos importados
- [ ] Imágenes de productos subidas
- [ ] Descripciones completas
- [ ] Precios configurados
- [ ] Inventario configurado

### Navegación
- [ ] Menú principal configurado
- [ ] Menú footer configurado
- [ ] Todos los enlaces funcionan

### Páginas
- [ ] Sobre Nosotros
- [ ] Envíos y Devoluciones
- [ ] FAQ
- [ ] Contacto
- [ ] Política de Privacidad (obligatoria)
- [ ] Términos y Condiciones (obligatoria)

### Configuración
- [ ] Información de contacto completa
- [ ] Métodos de pago activados
- [ ] Zonas de envío configuradas
- [ ] Impuestos configurados
- [ ] Moneda establecida (EUR)

### Redes Sociales
- [ ] Enlaces de redes sociales en configuración
- [ ] Instagram configurado
- [ ] Facebook configurado

### Pruebas
- [ ] Proceso de compra completo probado
- [ ] Carrito funcionando correctamente
- [ ] Formularios probados
- [ ] Búsqueda funcionando
- [ ] Enlaces verificados
- [ ] Responsive probado

### Marketing
- [ ] Google Analytics instalado (opcional)
- [ ] Pixel de Facebook (opcional)
- [ ] Meta description de la tienda
- [ ] Newsletter configurada

---

## 🎨 PALETA DE COLORES

```css
Negro Elegante: #1a1a1a
Dorado Acento: #c9a961
Texto: #333333
Fondo: #ffffff
Borde: #e5e5e5
```

---

## 🔧 PERSONALIZACIÓN AVANZADA

### Editar CSS

Si necesitas personalizar estilos:
1. **Editar código** → `assets/css/theme.css`
2. Modifica las variables CSS en la parte superior
3. Guarda los cambios

### Editar JavaScript

Para funcionalidades personalizadas:
1. **Editar código** → `assets/js/theme.js`
2. Añade tu código personalizado
3. Guarda y prueba

### Añadir Secciones

Las secciones están en `sections/`. Puedes:
1. Duplicar una sección existente
2. Modificar el código Liquid
3. Actualizar el schema
4. Guardar como nueva sección

---

## 📱 CARACTERÍSTICAS DEL TEMA

### Diseño
✨ Estilo premium y sofisticado
📱 100% responsive
🎯 Optimizado para conversión
⚡ Carga rápida
🌐 SEO friendly

### Funcionalidades
🛒 Carrito AJAX (sin recargar)
🖼️ Galería de imágenes en producto
📊 Filtros y ordenación en colecciones
🎁 Badges de ofertas/agotado
📧 Newsletter integrada
🔍 Búsqueda funcional
👤 Sistema de cuentas de cliente

### Secciones Homepage
- Hero banner con imagen de fondo
- Colecciones destacadas (grid elegante)
- Productos destacados
- Valores de marca (envío, garantía, etc.)
- Newsletter

### Plantillas
- Homepage dinámica
- Ficha de producto completa
- Página de colección con filtros
- Carrito funcional
- Páginas genéricas
- Error 404 estilizado

---

## 🆘 SOLUCIÓN DE PROBLEMAS

### El tema no se instala
- Asegúrate de comprimir SOLO el contenido, no la carpeta
- Verifica que el ZIP no supere 50MB
- Comprueba que todos los archivos necesarios están incluidos

### Las imágenes no se ven
- Sube las imágenes a Shopify: Contenido → Archivos
- Verifica que los nombres coincidan con los del JSON
- Asegúrate de asignar las imágenes correctas a cada producto

### El carrito no funciona
- Verifica que JavaScript está habilitado
- Comprueba la consola del navegador para errores
- Asegúrate de que `theme.js` está correctamente cargado

### Problemas con el diseño móvil
- Limpia la caché del navegador
- Prueba en modo incógnito
- Verifica que el CSS está correctamente cargado

---

## 📞 SOPORTE

### Documentación Shopify
- **Help Center**: https://help.shopify.com
- **Community**: https://community.shopify.com
- **Developers**: https://shopify.dev

### Recursos Útiles
- **Liquid Cheatsheet**: https://www.shopify.com/partners/shopify-cheat-sheet
- **Theme Development**: https://shopify.dev/themes

---

## 📝 NOTAS IMPORTANTES

1. **Imágenes:** Las 114 imágenes de productos están optimizadas y listas para usar

2. **Descripciones:** Todas las descripciones de productos son profesionales y orientadas a la venta

3. **SEO:** El tema incluye meta tags, Schema.org y estructura SEO-friendly

4. **Idioma:** Todo el contenido está en español

5. **Personalizable:** Todas las secciones son editables desde el personalizador

6. **Actualizaciones:** Este tema es compatible con las últimas versiones de Shopify

---

## 🎉 ¡LISTO PARA LANZAR!

Tu tema Shopify está completo y listo para usar. Sigue los pasos de este README y tendrás tu tienda online funcionando en poco tiempo.

**Próximos pasos:**
1. ✅ Instalar el tema
2. ✅ Personalizar colores y logo
3. ✅ Importar productos
4. ✅ Crear colecciones
5. ✅ Configurar páginas
6. ✅ Probar todo
7. ✅ ¡Lanzar tu tienda!

---

**Versión:** 2.0
**Última actualización:** 2025
**Desarrollado para:** Laarva / Charles Flames
**Plataforma:** Shopify

---

¡Mucho éxito con tu tienda online! 🚀
