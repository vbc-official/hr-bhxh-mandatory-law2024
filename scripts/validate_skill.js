#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
