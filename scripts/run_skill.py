#!/usr/bin/env python3
"""Python runner and input validator for hr-bhxh-mandatory-law2024."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "055",
  "slug": "hr-bhxh-mandatory-law2024",
  "title": "Xác định đối tượng đóng BHXH bắt buộc theo Luật BHXH 2024",
  "description": "Rà soát, phân loại chính xác các nhóm đối tượng thuộc diện tham gia BHXH bắt buộc (bao gồm chủ hộ kinh doanh, người quản lý không hưởng lương, làm việc không trọn thời gian) theo Luật BHXH số 41/2024/QH15 có hiệu lực từ 01/07/2025.",
  "category": "Nhân sự, Lao động, Lương & BHXH 2026",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Loại hợp đồng và thời hạn",
      "detail": "HĐLĐ không xác định thời hạn, xác định thời hạn từ đủ 01 tháng trở lên, hay thỏa thuận làm việc có trả lương và sự quản lý."
    },
    {
      "field": "Hình thức làm việc và thu nhập",
      "detail": "Toàn thời gian hay không trọn thời gian (part-time), mức tiền lương tính theo tháng."
    },
    {
      "field": "Chức danh và tư cách pháp lý",
      "detail": "Người quản lý doanh nghiệp, kiểm soát viên, chủ hộ kinh doanh có đăng ký kinh doanh, người đại diện phần vốn."
    },
    {
      "field": "Tình trạng cá nhân đặc biệt",
      "detail": "Quốc tịch (Việt Nam hay nước ngoài), đang hưởng lương hưu/trợ cấp BHXH hàng tháng hay không, đang đóng ở đơn vị khác hay không."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện cơ bản của người lao động theo HĐLĐ",
      "actions": [
        "Xác định có làm việc theo HĐLĐ xác định thời hạn từ đủ 01 tháng trở lên (hoặc thỏa thuận có nội dung việc làm, tiền lương, quản lý điều hành theo Điều 2 Luật BHXH 2024).",
        "Lưu ý: Người làm việc không trọn thời gian có tiền lương trong tháng bằng hoặc cao hơn mức tiền lương làm căn cứ đóng BHXH bắt buộc thấp nhất (bằng mức tham chiếu) thuộc diện đóng BHXH bắt buộc."
      ]
    },
    {
      "stepTitle": "Rà soát nhóm người quản lý và chủ hộ kinh doanh",
      "actions": [
        "Kiểm tra người quản lý doanh nghiệp, kiểm soát viên, người đại diện phần vốn nhà nước/doanh nghiệp không hưởng tiền lương: thuộc diện tham gia BHXH bắt buộc theo Luật BHXH 2024.",
        "Kiểm tra chủ hộ kinh doanh của hộ kinh doanh có đăng ký kinh doanh: thuộc diện tham gia BHXH bắt buộc theo lộ trình quy định của Chính phủ."
      ]
    },
    {
      "stepTitle": "Xác định các trường hợp ngoại lệ không phải đóng",
      "actions": [
        "Người đang hưởng lương hưu, trợ cấp BHXH hàng tháng (từ nguồn quỹ BHXH), trợ cấp hàng tháng theo quy định.",
        "Người lao động nước ngoài di chuyển trong nội bộ doanh nghiệp, đã đủ tuổi nghỉ hưu theo BLLĐ, hoặc thuộc diện điều ước quốc tế có quy định khác.",
        "Người giúp việc gia đình (trừ trường hợp pháp luật có quy định mở rộng riêng) hoặc người đang thử việc theo Hợp đồng thử việc riêng."
      ]
    },
    {
      "stepTitle": "Xử lý trường hợp giao kết nhiều HĐLĐ",
      "actions": [
        "Xác định HĐLĐ giao kết đầu tiên để đóng BHXH, BHTN và HĐLĐ có mức lương cao nhất để đóng BHYT.",
        "Đảm bảo các HĐLĐ còn lại đều phải đóng bảo hiểm TNLĐ-BNN (0.5%) theo quy định của Luật ATVSLĐ."
      ]
    },
    {
      "stepTitle": "Lập hồ sơ báo tăng và lưu trữ căn cứ miễn đóng",
      "actions": [
        "Thực hiện báo tăng BHXH trong thời hạn quy định kể từ ngày HĐLĐ có hiệu lực.",
        "Thu thập bản sao quyết định hưởng lương hưu hoặc sổ BHXH/xác nhận đang đóng ở công ty thứ nhất để làm căn cứ giải trình khi thanh tra."
      ]
    }
  ],
  "rules": [
    "Mức tiền lương làm căn cứ đóng BHXH bắt buộc thấp nhất = Mức tham chiếu (theo Luật BHXH 2024); cao nhất = 20 x Mức tham chiếu.",
    "Lao động không trọn thời gian (Part-time): Nếu Lương tháng >= Mức tham chiếu thì BẮT BUỘC đóng BHXH.",
    "NLĐ ký nhiều HĐLĐ: Đóng BHXH, BHTN theo HĐLĐ đầu tiên; đóng BHYT theo HĐLĐ cao nhất; đóng TNLĐ-BNN (0.5%) tại tất cả các HĐLĐ."
  ],
  "pitfalls": [
    "Bỏ sót không đóng BHXH cho nhân sự Part-time có thu nhập tháng đạt ngưỡng mức tham chiếu theo Luật BHXH 2024.",
    "Không đóng BHXH cho Giám đốc/Thành viên HĐQT chuyên trách hoặc người quản lý không hưởng lương thuộc diện bắt buộc.",
    "Không lưu giấy tờ chứng minh NLĐ đang đóng BHXH tại công ty khác khi ký HĐLĐ thứ hai, dẫn đến bị truy thu khi cơ quan BHXH kiểm tra."
  ],
  "checklist": [
    "Bảng phân loại đối tượng tham gia BHXH, BHYT, BHTN, TNLĐ-BNN cho từng nhân sự.",
    "Danh mục hồ sơ chứng minh miễn đóng BHXH đối với các trường hợp ngoại lệ.",
    "Kế hoạch báo tăng BHXH và điều chỉnh quỹ lương đóng BHXH theo Luật BHXH 2024.",
    "Thông báo tỷ lệ khấu trừ bảo hiểm gửi cho từng nhóm nhân sự (nhất là Part-time, người nước ngoài)."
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
