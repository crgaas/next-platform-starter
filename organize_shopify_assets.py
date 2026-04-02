import os
import shutil
import json
from pathlib import Path
from collections import defaultdict
import re

base_dir = Path("/app/laarva_assets")
output_dir = Path("/app/shopify_theme")
assets_dir = output_dir / "assets" / "products"
assets_dir.mkdir(parents=True, exist_ok=True)

products = defaultdict(lambda: {
    "name": "",
    "category": "",
    "images": [],
    "brand": "Laarva"
})

# Precios base
PRICES = {
    "POLOS": 37.50,
    "CAMISETAS": 14.75,
    "RELOJES": 80.00,
    "CINTURONES": 22.00,
    "GEMELOS": 25.00,
    "CORBATAS": 32.50,
    "PACKS CORBATAS": 39.50,
    "LLAVEROS": 20.00
}

print("=== ORGANIZANDO PRODUCTOS PARA SHOPIFY ===\n")

# Recorrer y organizar
image_counter = 0
product_id = 1

for root, dirs, files in os.walk(base_dir):
    dirs[:] = [d for d in dirs if d != "__MACOSX"]
    
    path_parts = os.path.relpath(root, base_dir).split(os.sep)
    
    # Detectar categoría
    category = None
    product_name = None
    
    for i, part in enumerate(path_parts):
        # Buscar categorías conocidas
        part_upper = part.upper()
        if any(cat in part_upper for cat in ["CORBATA", "POLO", "GEMELO", "CINTURON", "CINTURÓN", "RELOJ"]):
            category = part
            # El siguiente nivel es el producto
            if i + 1 < len(path_parts):
                product_name = path_parts[i + 1]
                if product_name not in ["web", "WEB", "MARKETING"]:
                    break
    
    if not category or not product_name:
        continue
    
    # Procesar imágenes
    for file in files:
        if file.lower().endswith(('.jpg', '.jpeg', '.png')) and not file.startswith('.'):
            src_path = Path(root) / file
            
            # Crear nombre único para la imagen
            clean_category = re.sub(r'[^a-zA-Z0-9]', '_', category).lower()
            clean_product = re.sub(r'[^a-zA-Z0-9]', '_', product_name).lower()
            ext = file.split('.')[-1]
            
            dest_filename = f"{clean_category}_{clean_product}_{image_counter}.{ext}"
            dest_path = assets_dir / dest_filename
            
            try:
                shutil.copy2(src_path, dest_path)
                product_key = f"{category}_{product_name}"
                
                products[product_key]["name"] = product_name
                products[product_key]["category"] = category
                products[product_key]["images"].append(dest_filename)
                products[product_key]["id"] = product_id
                
                # Detectar marca
                if "Charles Flames" in str(src_path) or "charles" in str(src_path).lower():
                    products[product_key]["brand"] = "Charles Flames"
                
                image_counter += 1
            except Exception as e:
                print(f"Error copiando {file}: {e}")
    
    if category and product_name and products.get(f"{category}_{product_name}"):
        product_id += 1

# Asignar precios
for prod_key, prod_data in products.items():
    category = prod_data["category"].upper()
    
    price = 30.00  # Precio por defecto
    for key_cat, cat_price in PRICES.items():
        if key_cat in category:
            price = cat_price
            break
    
    prod_data["price"] = price

# Guardar catálogo
catalog = {
    "products": dict(products),
    "total_products": len(products),
    "total_images": image_counter
}

with open(output_dir / "products_catalog.json", "w", encoding="utf-8") as f:
    json.dump(catalog, f, indent=2, ensure_ascii=False)

print(f"✓ {len(products)} productos organizados")
print(f"✓ {image_counter} imágenes copiadas")
print(f"✓ Catálogo guardado en /app/shopify_theme/products_catalog.json")

# Resumen por categoría
print("\n=== RESUMEN POR CATEGORÍA ===")
cat_summary = defaultdict(int)
for prod_data in products.values():
    cat_summary[prod_data["category"]] += 1

for cat in sorted(cat_summary.keys()):
    print(f"  {cat}: {cat_summary[cat]} productos")

# Resumen por marca
print("\n=== RESUMEN POR MARCA ===")
brand_summary = defaultdict(int)
for prod_data in products.values():
    brand_summary[prod_data["brand"]] += 1

for brand in sorted(brand_summary.keys()):
    print(f"  {brand}: {brand_summary[brand]} productos")

print("\n=== ORGANIZACIÓN COMPLETADA ===")
