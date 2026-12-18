#!/usr/bin/env python3
"""Python runner and input validator for vn-ky-so-dong-dau-van-ban-nd30."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "515",
  "slug": "vn-ky-so-dong-dau-van-ban-nd30",
  "title": "Quy chuẩn Ký số Tổ chức, Vị trí Hiển thị Chữ ký số và Con dấu trên Văn bản Điện tử NĐ 30/2020/NĐ-CP",
  "description": "Hướng dẫn chi tiết kỹ thuật ký số của người có thẩm quyền và ký số của cơ quan/tổ chức lên văn bản PDF theo đúng vị trí, kích thước, màu sắc quy định tại Phụ lục I Nghị định 30/2020/NĐ-CP.",
  "category": "Văn bản Hành chính NĐ 30/2020, Hợp đồng & Thủ tục Hành chính",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Tệp văn bản PDF gốc",
      "detail": "File PDF xuất từ bản Word chuẩn A4 NĐ 30/2020 (để trống vùng ký không chèn ảnh chữ ký giả)."
    },
    {
      "field": "Chứng thư số hợp lệ",
      "detail": "USB Token cá nhân người có thẩm quyền và USB Token của tổ chức còn hiệu lực."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra file PDF trước khi ký số",
      "actions": [
        "Đảm bảo file PDF đã căn lề A4 chuẩn, Times New Roman 13-14 chữ đen, ẩn số trang 1.",
        "Chừa khoảng trống thích hợp tại mục Quyền hạn, chức vụ người ký ở cuối văn bản."
      ]
    },
    {
      "stepTitle": "Thực hiện ký số theo đúng thứ tự 2 bước NĐ 30/2020",
      "actions": [
        "Bước 1 (Người có thẩm quyền ký): Hình ảnh chữ ký viết tay màu xanh, đặt ngay giữa khoảng trống dưới chức vụ người ký.",
        "Bước 2 (Văn thư/Tổ chức đóng dấu số): Hình ảnh con dấu màu đỏ kích thước bằng dấu thật, trùm lên khoảng 1/3 chữ ký về phía bên trái, kèm thông tin tên cơ quan và thời gian ký (Times New Roman màu đỏ hoặc đen theo cấu hình chuẩn)."
      ]
    }
  ],
  "rules": [
    "Thứ tự bắt buộc: Người có thẩm quyền ký số trước -> Cơ quan/tổ chức ký số phát hành sau.",
    "Con dấu số trùm lên khoảng 1/3 chữ ký về phía bên trái; tuyệt đối không sửa nội dung PDF sau khi ký."
  ],
  "pitfalls": [
    "Đóng dấu số tổ chức trước rồi mới ký số người đại diện, hoặc đặt dấu lệch hoàn toàn khỏi chữ ký.",
    "Nén hoặc chỉnh sửa file PDF sau khi ký làm mất hiệu lực xác thực chữ ký số."
  ],
  "checklist": [
    "File PDF giữ nguyên trạng thái chữ ký số hợp lệ (Valid Signature)",
    "Vị trí chữ ký xanh và dấu đỏ đúng chuẩn Phụ lục I Nghị định 30/2020/NĐ-CP"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
