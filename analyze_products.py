import os
import json
from pathlib import Path
from collections import defaultdict

base_dir = Path("/app/laarva_assets")
products_data = defaultdict(lambda: {"images": [], "variants": []})
categories = set()
brands = set()

print("=== ANÁLISIS COMPLETO DE PRODUCTOS ===\n")

# Recorrer todos los directorios
for root, dirs, files in os.walk(base_dir):
    # Ignorar carpetas __MACOSX
    dirs[:] = [d for d in dirs if d != "__MACOSX"]
    
    rel_path = os.path.relpath(root, base_dir)
    
    # Detectar categorías (carpetas en mayúsculas)
    for dir_name in dirs:
        if dir_name.isupper() and len(dir_name) > 3:
            categories.add(dir_name)
        
        # Detectar marcas
        if "Charles Flames" in dir_name or "charles" in dir_name.lower():
            brands.add("Charles Flames")
        if "Laarva" in dir_name or "laarva" in dir_name.lower():
            brands.add("Laarva")
    
    # Detectar productos por estructura de carpetas
    path_parts = rel_path.split(os.sep)
    
    # Buscar archivos de imagen
    for file in files:
        if file.lower().endswith(('.jpg', '.jpeg', '.png', '.svg', '.webp')):
            full_path = os.path.join(root, file)
            rel_file_path = os.path.relpath(full_path, base_dir)
            
            # Intentar identificar categoría y producto
            for part in path_parts:
                if part.isupper():
                    category = part
                    # Buscar el producto (siguiente nivel después de la categoría)
                    try:
                        cat_index = path_parts.index(part)
                        if cat_index + 1 < len(path_parts):
                            product_name = path_parts[cat_index + 1]
                            product_key = f"{category}_{product_name}"
                            products_data[product_key]["images"].append(rel_file_path)
                            products_data[product_key]["category"] = category
                            products_data[product_key]["name"] = product_name
                    except:
                        pass

print("CATEGORÍAS ENCONTRADAS:")
for cat in sorted(categories):
    print(f"  • {cat}")

print(f"\nMARCAS DETECTADAS:")
for brand in sorted(brands):
    print(f"  • {brand}")

print(f"\nTOTAL DE PRODUCTOS ÚNICOS: {len(products_data)}")

# Mostrar algunos productos de ejemplo
print("\n=== MUESTRA DE PRODUCTOS ===")
count = 0
for product_key, data in sorted(products_data.items()):
    if count < 10:
        print(f"\n{data.get('category', 'SIN CATEGORÍA')} - {data.get('name', 'Sin nombre')}")
        print(f"  Imágenes: {len(data['images'])}")
        if data['images']:
            print(f"  Primera imagen: {data['images'][0][:80]}...")
        count += 1

# Guardar análisis completo
output = {
    "categories": list(categories),
    "brands": list(brands),
    "total_products": len(products_data),
    "products": dict(products_data)
}

with open("/app/products_analysis.json", "w", encoding="utf-8") as f:
    json.dump(output, f, indent=2, ensure_ascii=False)

print(f"\n✓ Análisis guardado en /app/products_analysis.json")

# Contar imágenes por categoría
print("\n=== IMÁGENES POR CATEGORÍA ===")
images_per_category = defaultdict(int)
for product_key, data in products_data.items():
    cat = data.get('category', 'SIN CATEGORÍA')
    images_per_category[cat] += len(data['images'])

for cat in sorted(images_per_category.keys()):
    print(f"  {cat}: {images_per_category[cat]} imágenes")

print("\n=== ANÁLISIS COMPLETADO ===")
