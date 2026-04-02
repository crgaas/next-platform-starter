import os
import shutil
import json
from pathlib import Path
import re

base_dir = Path("/app/laarva_assets")
output_dir = Path("/app/shopify_theme")
assets_dir = output_dir / "assets" / "products"
assets_dir.mkdir(parents=True, exist_ok=True)

# Limpiar directorio de assets
for f in assets_dir.glob("*"):
    f.unlink()

products = {}
image_counter = 0

# Precios
PRICES = {
    "CORBATAS": 32.50,
    "PACKS CORBATAS": 39.50,
    "RELOJES": 80.00,
    "POLOS": 37.50,
    "CINTURONES": 22.00,
    "GEMELOS": 25.00,
    "CAMISETAS": 14.75,
    "LLAVEROS": 20.00
}

print("=== ORGANIZANDO TODOS LOS PRODUCTOS ===\n")

# Recorrer TODO
for root, dirs, files in os.walk(base_dir):
    dirs[:] = [d for d in dirs if d != "__MACOSX"]
    
    # Buscar imágenes
    images = [f for f in files if f.lower().endswith(('.jpg', '.jpeg', '.png')) and not f.startswith('.')]
    
    if not images:
        continue
    
    # Detectar categoría y producto del path
    path_str = str(root)
    category = None
    product_name = None
    brand = "Laarva"
    
    # Detectar marca
    if "Charles Flames" in path_str or "charles" in path_str.lower():
        brand = "Charles Flames"
    
    # Buscar categorías específicas
    if "CORBATA" in path_str.upper() and "PACK" not in path_str.upper():
        category = "CORBATAS"
    elif "PACK" in path_str.upper() and "CORBATA" in path_str.upper():
        category = "PACKS CORBATAS"
    elif "RELOJ" in path_str.upper() or "MADERA" in path_str.upper():
        category = "RELOJES"
    elif "POLO" in path_str.upper():
        category = "POLOS"
    elif "CINTURON" in path_str.upper() or "CINTURÓN" in path_str.upper():
        category = "CINTURONES"
    elif "GEMELO" in path_str.upper():
        category = "GEMELOS"
    elif "CAMISETA" in path_str.upper():
        category = "CAMISETAS"
    elif "LLAVERO" in path_str.upper():
        category = "LLAVEROS"
    
    if not category:
        continue
    
    # Extraer nombre de producto
    path_parts = Path(root).parts
    for i, part in enumerate(path_parts):
        if any(cat.lower() in part.lower() for cat in ["corbata", "polo", "reloj", "cinturon", "cinturón", "gemelo", "pack"]):
            if i + 1 < len(path_parts):
                product_name = path_parts[i + 1]
                if product_name.lower() in ["web", "reales", "marketing"]:
                    if i + 2 < len(path_parts):
                        product_name = path_parts[i + 2]
                break
    
    if not product_name or product_name.lower() in ["web", "lote", "reales"]:
        product_name = f"{category} Modelo {len([p for p in products if p.startswith(category)]) + 1}"
    
    # Crear clave única
    product_key = f"{category}_{product_name}_{brand}"
    
    if product_key not in products:
        products[product_key] = {
            "name": product_name,
            "category": category,
            "brand": brand,
            "images": [],
            "price": PRICES.get(category, 30.00)
        }
    
    # Copiar imágenes
    for img_file in images[:8]:  # Max 8 imágenes por producto
        src_path = Path(root) / img_file
        ext = img_file.split('.')[-1]
        clean_category = re.sub(r'[^a-z0-9]', '_', category.lower())
        clean_product = re.sub(r'[^a-z0-9]', '_', product_name.lower()[:30])
        
        dest_filename = f"{clean_category}_{clean_product}_{image_counter}.{ext}"
        dest_path = assets_dir / dest_filename
        
        try:
            shutil.copy2(src_path, dest_path)
            products[product_key]["images"].append(dest_filename)
            image_counter += 1
        except Exception as e:
            print(f"Error: {e}")

# Guardar catálogo
catalog = {
    "products": products,
    "total_products": len(products),
    "total_images": image_counter
}

with open(output_dir / "products_catalog.json", "w", encoding="utf-8") as f:
    json.dump(catalog, f, indent=2, ensure_ascii=False)

print(f"✓ {len(products)} productos organizados")
print(f"✓ {image_counter} imágenes copiadas")

# Resumen
print("\n=== RESUMEN POR CATEGORÍA ===")
cat_summary = {}
for prod_data in products.values():
    cat = prod_data["category"]
    cat_summary[cat] = cat_summary.get(cat, 0) + 1

for cat in sorted(cat_summary.keys()):
    print(f"  {cat}: {cat_summary[cat]} productos")

print("\n=== RESUMEN POR MARCA ===")
brand_summary = {}
for prod_data in products.values():
    brand = prod_data["brand"]
    brand_summary[brand] = brand_summary.get(brand, 0) + 1

for brand in sorted(brand_summary.keys()):
    print(f"  {brand}: {brand_summary[brand]} productos")

print("\n✓ Organización completada")
