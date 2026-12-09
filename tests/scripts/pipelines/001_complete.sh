#!/bin/bash

# Exit on any error
set -euo pipefail

SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROCESSOR_SCRIPTS_DIR="$SELF_DIR/../processors"
CASES_DIR="$SELF_DIR/../cases"
LOG_FILE="$SELF_DIR/../../../.logs/$(basename $0).log"

bash "$PROCESSOR_SCRIPTS_DIR/mirror/mirror_download-index.sh" -c "$CASES_DIR/mirror/mirror_download-index-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/util/util_execute-kotlin-script.sh" -c "$CASES_DIR/util/util_execute-kotlin-script-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_execute-kotlin-script.sh" -c "$CASES_DIR/util/util_execute-kotlin-script-02.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_copy-inventories.sh" -c "$CASES_DIR/util/util_copy-inventories-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_create-diff.sh" -c "$CASES_DIR/util/util_create-diff-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_merge-inventories.sh" -c "$CASES_DIR/util/util_merge-inventories-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_enrich-with-reference.sh" -c "$CASES_DIR/util/util_enrich-with-reference-01.sh" -f "$LOG_FILE"

#Disabled due to fail on first run
#bash "$PROCESSOR_SCRIPTS_DIR/util/util_portfolio-transfer.sh" -c "$CASES_DIR/util/util_portfolio-transfer-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_transform-inventories.sh" -c "$CASES_DIR/util/util_transform-inventories-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_validate-reference-inventory.sh" -c "$CASES_DIR/util/util_validate-reference-inventory-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/fetch/fetch_save-image.sh" -c "$CASES_DIR/fetch/fetch_save-image-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/extract/extract_copy-pom-dependencies.sh" -c "$CASES_DIR/extract/extract_copy-pom-dependencies-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/extract/extract_windows-inventory.sh" -c "$CASES_DIR/extract/extract_windows-inventory-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/extract/extract_windows-inventory.sh" -c "$CASES_DIR/extract/extract_windows-inventory-02.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/extract/extract_linux-arch-inventory.sh" -c "$CASES_DIR/extract/extract_linux-arch-inventory-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/extract/extract_linux-arch-inventory.sh" -c "$CASES_DIR/extract/extract_linux-arch-inventory-02.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/prepare/prepare_scan-directory.sh" -c "$CASES_DIR/prepare/prepare_scan-directory-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/resolve/resolve_resolve-inventory.sh" -c "$CASES_DIR/resolve/resolve_resolve-inventory-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/convert/convert_cyclonedx-to-inventory.sh" -c "$CASES_DIR/convert/convert_cyclonedx-to-inventory-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/convert/convert_spdx-to-inventory.sh" -c "$CASES_DIR/convert/convert_spdx-to-inventory-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/convert/convert_inventory-to-cyclonedx.sh" -c "$CASES_DIR/convert/convert_inventory-to-cyclonedx-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/convert/convert_inventory-to-spdx.sh" -c "$CASES_DIR/convert/convert_inventory-to-spdx-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/advise/advise_attach-metadata.sh" -c "$CASES_DIR/advise/advise_attach-metadata-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/advise/advise_enrich-inventory.sh" -c "$CASES_DIR/advise/advise_enrich-inventory-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/advise/advise_create-dashboard.sh" -c "$CASES_DIR/advise/advise_create-dashboard-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/scan/scan_scan-inventory.sh" -c "$CASES_DIR/scan/scan_scan-inventory-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/portfolio/portfolio_copy-resources.sh" -c "$CASES_DIR/portfolio/portfolio_copy-resources-01.sh" -f "$LOG_FILE"
# Currently disabled because of unknown NullPointerException
# bash "$PROCESSOR_SCRIPTS_DIR/portfolio/portfolio_create-overview.sh" -c "$CASES_DIR/portfolio/portfolio_create-overview-01.sh" -f "$LOG_FILE"

bash "$PROCESSOR_SCRIPTS_DIR/util/util_aggregate-reference-licenses.sh" -c "$CASES_DIR/util/util_aggregate-reference-licenses-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_aggregate-licenses.sh" -c "$CASES_DIR/util/util_aggregate-licenses-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/util/util_aggregate-sources.sh" -c "$CASES_DIR/util/util_aggregate-sources-01.sh" -f "$LOG_FILE"

# report test cases
bash "$PROCESSOR_SCRIPTS_DIR/report/report_create-annex-archive.sh" -c "$CASES_DIR/report/report_create-annex-archive-01.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/report/report_create-document.sh" -c "$CASES_DIR/report/report_create-document-01.sh" -f "$LOG_FILE"
#bash "$PROCESSOR_SCRIPTS_DIR/report/report_create-document.sh" -c "$CASES_DIR/report/report_create-document-02.sh" -f "$LOG_FILE"
bash "$PROCESSOR_SCRIPTS_DIR/report/report_create-document.sh" -c "$CASES_DIR/report/report_create-document-03.sh" -f "$LOG_FILE"
