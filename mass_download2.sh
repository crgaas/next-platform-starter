#!/bin/bash
cd /app/laarva_assets

download_and_extract() {
    local url=$1
    local name=$2
    if [ ! -d "$name" ]; then
        curl -sL "$url" -o "${name}.zip" && python3 -m zipfile -e "${name}.zip" "$name/" 2>/dev/null && rm "${name}.zip" && echo "✓ $name"
    fi
}

# Más parte4b (contienen productos Charles Flames)
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/3r2wuhfn_parte4b_parte25.zip" "parte4b_25"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/vr56f3ey_parte4b_parte26.zip" "parte4b_26"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/syi6nxek_parte4b_parte27.zip" "parte4b_27"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/08cv9qsu_parte4b_parte28.zip" "parte4b_28"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/1egell5t_parte4b_parte29.zip" "parte4b_29"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/u7dg5z3b_parte4b_parte30.zip" "parte4b_30"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/klwl8q8d_parte4b_parte31.zip" "parte4b_31"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/oci2628o_parte4b_parte32.zip" "parte4b_32"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/aygw1by6_parte4b_parte33.zip" "parte4b_33"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/9g22an0k_parte4b_parte34.zip" "parte4b_34"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/8yx927eg_parte4b_parte35.zip" "parte4b_35"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/pclcj8h3_parte4b_parte36.zip" "parte4b_36"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/dlqokmj6_parte4b_parte37.zip" "parte4b_37"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/1cd1zljo_parte4b_parte38.zip" "parte4b_38"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/u3fpkjuw_parte4b_parte39.zip" "parte4b_39"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/khb843r6_parte4b_parte40.zip" "parte4b_40"

# Más parte2a (contienen más productos)
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/bwxvp66u_parte2a_parte13.zip" "parte2a_13"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/r51qk12g_parte2a_parte14.zip" "parte2a_14"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/v8vxjotp_parte2a_parte15.zip" "parte2a_15"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/rrhr1hkw_parte2a_parte16.zip" "parte2a_16"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/ry5tdy2k_parte2a_parte17.zip" "parte2a_17"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/oovn4sx4_parte2a_parte23.zip" "parte2a_23"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/ndr066b4_parte2a_parte24.zip" "parte2a_24"
download_and_extract "https://customer-assets.emergentagent.com/job_templates-2/artifacts/5fe7yfq8_parte2a_parte25.zip" "parte2a_25"

echo "=== Lote 2 completado ==="
