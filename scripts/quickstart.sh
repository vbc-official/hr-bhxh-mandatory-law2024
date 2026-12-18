#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="055"
SKILL_SLUG="hr-bhxh-mandatory-law2024"
REPO_URL="https://github.com/vbc-official/hr-bhxh-mandatory-law2024.git"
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
  printf '  - %s: %s\n' "Loại hợp đồng và thời hạn" "HĐLĐ không xác định thời hạn, xác định thời hạn từ đủ 01 tháng trở lên, hay thỏa thuận làm việc có trả lương và sự quản lý."
  printf '  - %s: %s\n' "Hình thức làm việc và thu nhập" "Toàn thời gian hay không trọn thời gian (part-time), mức tiền lương tính theo tháng."
  printf '  - %s: %s\n' "Chức danh và tư cách pháp lý" "Người quản lý doanh nghiệp, kiểm soát viên, chủ hộ kinh doanh có đăng ký kinh doanh, người đại diện phần vốn."
  printf '  - %s: %s\n' "Tình trạng cá nhân đặc biệt" "Quốc tịch (Việt Nam hay nước ngoài), đang hưởng lương hưu/trợ cấp BHXH hàng tháng hay không, đang đóng ở đơn vị khác hay không."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng phân loại đối tượng tham gia BHXH, BHYT, BHTN, TNLĐ-BNN cho từng nhân sự."
  printf '%s\n' "2. [ ] Danh mục hồ sơ chứng minh miễn đóng BHXH đối với các trường hợp ngoại lệ."
  printf '%s\n' "3. [ ] Kế hoạch báo tăng BHXH và điều chỉnh quỹ lương đóng BHXH theo Luật BHXH 2024."
  printf '%s\n' "4. [ ] Thông báo tỷ lệ khấu trừ bảo hiểm gửi cho từng nhóm nhân sự (nhất là Part-time, người nước ngoài)."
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
