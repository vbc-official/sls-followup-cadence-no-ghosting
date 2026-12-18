#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="185"
SKILL_SLUG="sls-followup-cadence-no-ghosting"
REPO_URL="https://github.com/vbc-official/sls-followup-cadence-no-ghosting.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Ngữ cảnh cơ hội hiện tại" "Khách đang dừng ở bước nào (sau Discovery, sau Demo, hay sau khi nhận Báo giá/Hợp đồng)."
  printf '  - %s: %s\n' "Kho tài liệu giá trị bổ sung" "Case study cùng ngành, bài viết phân tích xu hướng, video hướng dẫn ngắn, chính sách ưu đãi theo đợt."
  printf '  - %s: %s\n' "Kênh liên hệ khách hàng ưu tiên" "Zalo, Email, Điện thoại hay Messenger."
  printf '  - %s: %s\n' "Mức độ ưu tiên của Deal" "Giá trị hợp đồng dự kiến (ACV) để quyết định đầu tư thời gian follow-up thủ công hay tự động."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Lịch trình Follow-up 30 ngày chi tiết theo từng ngày và kênh liên hệ."
  printf '%s\n' "2. [ ] Bộ 6 mẫu tin nhắn/email Follow-up theo nguyên tắc Value-Add (không thúc ép)."
  printf '%s\n' "3. [ ] Mẫu tin nhắn Break-up chuẩn giúp khách hàng thoải mái phản hồi lý do thật."
  printf '%s\n' "4. [ ] Quy trình chuyển đổi Deal im lặng sang danh sách Nuôi dưỡng dài hạn trên CRM."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
