import os
import urllib.request
import zipfile
from pathlib import Path

# Todos los ZIPs a descargar
zips_to_download = {
    "parte2a": [
        ("l33h6fb8_parte2a_parte4.zip", 4),
        ("mex17e4p_parte2a_parte6.zip", 6),
        ("9k33za97_parte2a_parte7.zip", 7),
        ("apaq95j7_parte2a_parte8.zip", 8),
        ("um76hnbh_parte2a_parte9.zip", 9),
        ("bwxvp66u_parte2a_parte13.zip", 13),
        ("r51qk12g_parte2a_parte14.zip", 14),
        ("v8vxjotp_parte2a_parte15.zip", 15),
        ("rrhr1hkw_parte2a_parte16.zip", 16),
        ("ry5tdy2k_parte2a_parte17.zip", 17),
        ("oovn4sx4_parte2a_parte23.zip", 23),
        ("ndr066b4_parte2a_parte24.zip", 24),
        ("5fe7yfq8_parte2a_parte25.zip", 25),
        ("sgpag5jl_parte2a_parte26.zip", 26),
        ("uersdrzo_parte2a_parte27.zip", 27),
        ("322vdxh2_parte2a_parte37.zip", 37),
        ("yq4dyogj_parte2a_parte38.zip", 38),
        ("kjowp665_parte2a_parte39.zip", 39),
        ("snizrgfr_parte2a_parte40.zip", 40),
        ("uwpooa75_parte2a_parte43.zip", 43),
        ("he5xk555_parte2a_parte44.zip", 44),
        ("vpj6zujh_parte2a_parte45.zip", 45),
        ("0iewzvtl_parte2a_parte46.zip", 46),
        ("auyx6e4y_parte2a_parte47.zip", 47),
        ("rpp054um_parte2a_parte52.zip", 52),
        ("9wgf7dn4_parte2a_parte53.zip", 53),
        ("7sarewem_parte2a_parte54.zip", 54),
        ("g2uvd846_parte2a_parte55.zip", 55),
        ("szzkzkzx_parte2a_parte56.zip", 56),
        ("kbg26zh6_parte2a_parte58.zip", 58),
    ],
    "parte2b": [
        ("6ld9zbfi_parte2b_parte2.zip", 2),
        ("e7tl2bwk_parte2b_parte3.zip", 3),
        ("9bcmtiws_parte2b_parte4.zip", 4),
        ("25bf45a0_parte2b_parte5.zip", 5),
        ("vzj1fuwn_parte2b_parte6.zip", 6),
        ("u234bot3_parte2b_parte7.zip", 7),
        ("tfpuknlc_parte2b_parte8.zip", 8),
        ("w4932tu1_parte2b_parte9.zip", 9),
        ("8ohiyzyd_parte2b_parte10.zip", 10),
        ("6za1r35q_parte2b_parte11.zip", 11),
        ("vn8nz3lb_parte2b_parte12.zip", 12),
        ("0wra1sr8_parte2b_parte13.zip", 13),
        ("1ohxdoxr_parte2b_parte14.zip", 14),
    ],
    "parte3": [
        ("p4760w4l_parte3_parte2.zip", 2),
        ("qz74k7c0_parte3_parte3.zip", 3),
        ("z9dp47wh_parte3_parte4.zip", 4),
        ("45uf2pfy_parte3_parte5.zip", 5),
        ("scj76rux_parte3_parte6.zip", 6),
        ("4kbdmhed_parte3_parte7.zip", 7),
    ],
    "parte4a": [
        ("0f2pd7gz_parte4a_parte1.zip", 1),
        ("f3mojtpq_parte4a_parte2.zip", 2),
        ("hv0nxehj_parte4a_parte3.zip", 3),
        ("ramqb96s_parte4a_parte4.zip", 4),
        ("emmf25ag_parte4a_parte5.zip", 5),
    ],
    "parte4b": list(range(1, 75))  # parte4b tiene muchos archivos
}

# Lista específica de parte4b con sus URLs (algunos ejemplos, necesitamos completar)
parte4b_urls = {
    1: "gx1nq5ay_parte4b_parte1.zip",
    2: "z092j8vl_parte4b_parte2.zip",
    3: "8ewhxwdn_parte4b_parte3.zip",
    4: "cp4dse1h_parte4b_parte4.zip",
    5: "jk8uzear_parte4b_parte5.zip",
    7: "spmx60kz_parte4b_parte7.zip",
    8: "hdyeflyj_parte4b_parte8.zip",
    9: "56m2kc44_parte4b_parte9.zip",
    10: "2bnsv5hj_parte4b_parte10.zip",
    11: "90unwk6d_parte4b_parte11.zip",
    12: "ng24295g_parte4b_parte12.zip",
    13: "4ck7l9a6_parte4b_parte13.zip",
    14: "6m0ms0ic_parte4b_parte14.zip",
    15: "icgu46qy_parte4b_parte15.zip",
    16: "zr1pr16y_parte4b_parte16.zip",
    17: "blgrzb47_parte4b_parte17.zip",
    18: "werkwxzy_parte4b_parte18.zip",
    19: "bgjsbiup_parte4b_parte19.zip",
    20: "tik03jhe_parte4b_parte20.zip",
    21: "tt3qd7dv_parte4b_parte21.zip",
    22: "iq7a93ii_parte4b_parte22.zip",
    23: "v57r9i1o_parte4b_parte23.zip",
    24: "d625dkv9_parte4b_parte24.zip",
}

base_url = "https://customer-assets.emergentagent.com/job_templates-2/artifacts/"
output_dir = Path("/app/laarva_assets")
output_dir.mkdir(exist_ok=True)

# Analizar estructura existente
print("=== ANALIZANDO ESTRUCTURA EXISTENTE ===")
for root, dirs, files in os.walk(output_dir):
    # Ignorar carpetas __MACOSX
    dirs[:] = [d for d in dirs if d != "__MACOSX"]
    for file in files:
        if file.lower().endswith(('.jpg', '.jpeg', '.png', '.svg')):
            rel_path = os.path.relpath(os.path.join(root, file), output_dir)
            print(f"Imagen: {rel_path}")

print("\n=== CATEGORÍAS DETECTADAS ===")
categories = set()
for root, dirs, files in os.walk(output_dir):
    dirs[:] = [d for d in dirs if d != "__MACOSX"]
    for dir_name in dirs:
        if dir_name.isupper() and len(dir_name) > 3:
            categories.add(dir_name)
            
for cat in sorted(categories):
    print(f"- {cat}")

print("\n=== ANÁLISIS COMPLETADO ===")
print(f"Total de categorías detectadas: {len(categories)}")
