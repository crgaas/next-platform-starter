import json

# Catálogo base del proyecto anterior
with open('/app/shopify_theme/products_catalog.json', 'r', encoding='utf-8') as f:
    old_catalog = json.load(f)

# Descripciones profesionales por categoría
DESCRIPTIONS = {
    "CORBATAS": {
        "base": "Corbata de diseño elegante, confeccionada con materiales de primera calidad. Perfecta para el hombre moderno que busca distinción en cada detalle. Su acabado impecable y diseño atemporal la convierten en un complemento indispensable para cualquier ocasión formal o profesional.",
        "care": "Limpieza en seco profesional recomendada. Conservar colgada para mantener su forma.",
        "features": ["100% seda de alta calidad", "Diseño exclusivo", "Ancho estándar 8cm", "Largo 145cm"]
    },
    "RELOJES": {
        "base": "Reloj artesanal de madera natural, donde la elegancia se encuentra con la sostenibilidad. Cada pieza es única, con vetas y tonos naturales que hacen de este reloj una joya distintiva. Mecanismo de cuarzo japonés de alta precisión. Perfecto para el hombre consciente que valora el diseño único y la artesanía de calidad.",
        "care": "Evitar contacto prolongado con agua. Limpiar con paño suave. No exponer a temperaturas extremas.",
        "features": ["Madera natural 100%", "Mecanismo cuarzo japonés", "Resistente a salpicaduras", "Correa ajustable", "Garantía 2 años"]
    },
    "POLOS": {
        "base": "Polo premium de corte moderno y tejido de alta calidad. Diseñado para ofrecer comodidad y estilo en cualquier situación. Su confección cuidada y acabados perfectos lo convierten en una pieza versátil para tu armario, ideal tanto para looks casuales elegantes como para ocasiones más formales.",
        "care": "Lavado a máquina 30°C. No usar lejía. Planchar a temperatura media.",
        "features": ["100% algodón peinado", "Cuello reforzado", "Costuras dobles", "Diseño slim fit"]
    },
    "GEMELOS": {
        "base": "Gemelos de diseño sofisticado que añaden el toque final perfecto a tu look formal. Elaborados con materiales de primera calidad y acabado impecable. Un accesorio esencial para el hombre que atiende a cada detalle de su imagen.",
        "care": "Limpiar con paño suave. Guardar en su estuche original.",
        "features": ["Acabado premium", "Sistema de cierre robusto", "Presentación en estuche", "Resistente al desgaste"]
    },
    "CINTURONES": {
        "base": "Cinturón de cuero genuino con hebilla de diseño elegante. Confeccionado artesanalmente con piel de primera calidad que mejora con el tiempo. Un complemento versátil e imprescindible que combina funcionalidad y estilo refinado.",
        "care": "Limpiar con productos específicos para cuero. Evitar humedad excesiva.",
        "features": ["Cuero genuino 100%", "Hebilla metálica resistente", "Ancho 3.5cm", "Ajustable"]
    },
    "PACKS CORBATAS": {
        "base": "Pack exclusivo de corbatas seleccionadas especialmente para combinar entre sí. Perfectas para renovar tu armario con estilo y versatilidad. Cada corbata mantiene la máxima calidad en materiales y confección que caracteriza a la marca.",
        "care": "Limpieza en seco profesional recomendada para cada corbata.",
        "features": ["Múltiples diseños coordinados", "100% seda de alta calidad", "Estuche de presentación", "Ahorro vs compra individual"]
    }
}

# Función para generar descripción según producto
def generate_description(product_name, category, brand):
    base_template = DESCRIPTIONS.get(category, DESCRIPTIONS["CORBATAS"])
    
    description = f"{base_template['base']}\n\n"
    description += f"**Características:**\n"
    for feature in base_template['features']:
        description += f"• {feature}\n"
    description += f"\n**Cuidados:**\n{base_template['care']}\n\n"
    description += f"**Marca:** {brand}\n"
    description += f"**Envío gratuito** en pedidos superiores a 50€.\n"
    description += f"**Garantía de satisfacción:** Devolución fácil en 30 días.\n"
    
    return description

# Procesar productos
products_enhanced = {}

for prod_key, prod_data in old_catalog['products'].items():
    category = prod_data['category']
    # Normalizar categoría
    if 'CORBATA' in category.upper() and 'PACK' not in category.upper():
        cat_normalized = "CORBATAS"
    elif 'RELOJ' in category.upper():
        cat_normalized = "RELOJES"
    elif 'POLO' in category.upper():
        cat_normalized = "POLOS"
    elif 'GEMELO' in category.upper():
        cat_normalized = "GEMELOS"
    elif 'CINTURON' in category.upper():
        cat_normalized = "CINTURONES"
    elif 'PACK' in category.upper():
        cat_normalized = "PACKS CORBATAS"
    else:
        cat_normalized = category
    
    # Generar descripción profesional
    description = generate_description(prod_data['name'], cat_normalized, prod_data['brand'])
    
    # Crear producto mejorado
    products_enhanced[prod_key] = {
        "title": prod_data['name'],
        "vendor": prod_data['brand'],
        "product_type": cat_normalized,
        "price": prod_data['price'],
        "compare_at_price": None,
        "sku": f"{cat_normalized[:3].upper()}-{len(products_enhanced) + 1:03d}",
        "barcode": "",
        "inventory_quantity": 50,
        "inventory_policy": "deny",
        "fulfillment_service": "manual",
        "requires_shipping": True,
        "taxable": True,
        "weight": 0.2 if cat_normalized == "CORBATAS" else (0.15 if cat_normalized == "GEMELOS" else 0.3),
        "weight_unit": "kg",
        "images": prod_data['images'],
        "description": description,
        "tags": [cat_normalized, prod_data['brand'], "premium", "elegante"],
        "published": True,
        "variants": [
            {
                "title": "Default",
                "price": prod_data['price'],
                "sku": f"{cat_normalized[:3].upper()}-{len(products_enhanced) + 1:03d}",
                "inventory_quantity": 50,
                "inventory_management": "shopify",
                "requires_shipping": True,
                "taxable": True,
                "weight": 0.2 if cat_normalized == "CORBATAS" else 0.3,
                "weight_unit": "kg"
            }
        ]
    }

# Guardar catálogo mejorado
enhanced_catalog = {
    "products": products_enhanced,
    "total_products": len(products_enhanced),
    "total_images": old_catalog['total_images']
}

with open('/app/laarva-theme-shopify/products_shopify_ready.json', 'w', encoding='utf-8') as f:
    json.dump(enhanced_catalog, f, indent=2, ensure_ascii=False)

print(f"✓ {len(products_enhanced)} productos con descripciones profesionales")
print("\nCategorías:")
cats = {}
for p in products_enhanced.values():
    cats[p['product_type']] = cats.get(p['product_type'], 0) + 1
for c, n in sorted(cats.items()):
    print(f"  {c}: {n} productos")
