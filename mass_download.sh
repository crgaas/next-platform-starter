#!/bin/bash
cd /app/laarva_assets

# Función para descargar y extraer
download_and_extract() {
    local url=$1
    local name=$2
    
    if [ ! -d "$name" ]; then
        echo "Descargando $name..."
        curl -sL "$url" -o "${name}.zip"
        if [ -f "${name}.zip" ]; then
            python3 -m zipfile -e "${name}.zip" "$name/" 2>/dev/null
            rm "${name}.zip"
            echo "✓ $name extraído"
        fi
    fi
}

# parte4b (los más numerosos)
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/90unwk6d_parte4b_parte11.zip" "parte4b_11"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/ng24295g_parte4b_parte12.zip" "parte4b_12"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/4ck7l9a6_parte4b_parte13.zip" "parte4b_13"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/6m0ms0ic_parte4b_parte14.zip" "parte4b_14"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/icgu46qy_parte4b_parte15.zip" "parte4b_15"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/zr1pr16y_parte4b_parte16.zip" "parte4b_16"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/blgrzb47_parte4b_parte17.zip" "parte4b_17"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/werkwxzy_parte4b_parte18.zip" "parte4b_18"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/bgjsbiup_parte4b_parte19.zip" "parte4b_19"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/3m7wllxn_parte4b_parte21.zip" "parte4b_21"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/t4fp11oc_parte4b_parte22.zip" "parte4b_22"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/zmkjvik5_parte4b_parte23.zip" "parte4b_23"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/co8c86vu_parte4b_parte24.zip" "parte4b_24"

# parte2a
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/mex17e4p_parte2a_parte6.zip" "parte2a_6"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/9k33za97_parte2a_parte7.zip" "parte2a_7"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/apaq95j7_parte2a_parte8.zip" "parte2a_8"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/um76hnbh_parte2a_parte9.zip" "parte2a_9"

# parte2b
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/e7tl2bwk_parte2b_parte3.zip" "parte2b_3"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/9bcmtiws_parte2b_parte4.zip" "parte2b_4"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/25bf45a0_parte2b_parte5.zip" "parte2b_5"

# parte3
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/qz74k7c0_parte3_parte3.zip" "parte3_3"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/z9dp47wh_parte3_parte4.zip" "parte3_4"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/45uf2pfy_parte3_parte5.zip" "parte3_5"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/scj76rux_parte3_parte6.zip" "parte3_6"

# parte4a
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/f3mojtpq_parte4a_parte2.zip" "parte4a_2"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/ramqb96s_parte4a_parte4.zip" "parte4a_4"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/emmf25ag_parte4a_parte5.zip" "parte4a_5"

echo "=== DESCARGA COMPLETADA ==="
