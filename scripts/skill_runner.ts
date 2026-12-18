import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
