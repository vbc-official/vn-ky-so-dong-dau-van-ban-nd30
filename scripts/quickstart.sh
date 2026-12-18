#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="515"
SKILL_SLUG="vn-ky-so-dong-dau-van-ban-nd30"
REPO_URL="https://github.com/vbc-official/vn-ky-so-dong-dau-van-ban-nd30.git"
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
  printf '  - %s: %s\n' "Tệp văn bản PDF gốc" "File PDF xuất từ bản Word chuẩn A4 NĐ 30/2020 (để trống vùng ký không chèn ảnh chữ ký giả)."
  printf '  - %s: %s\n' "Chứng thư số hợp lệ" "USB Token cá nhân người có thẩm quyền và USB Token của tổ chức còn hiệu lực."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] File PDF giữ nguyên trạng thái chữ ký số hợp lệ (Valid Signature)"
  printf '%s\n' "2. [ ] Vị trí chữ ký xanh và dấu đỏ đúng chuẩn Phụ lục I Nghị định 30/2020/NĐ-CP"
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
