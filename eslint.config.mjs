import { dirname } from "path";
import { fileURLToPath } from "url";
import { globalIgnores } from "eslint/config";
import { FlatCompat } from "@eslint/eslintrc";

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);
const compat = new FlatCompat({ baseDirectory: __dirname });

export default [
  globalIgnores([".next/**", "out/**", "build/**", "coverage/**", "node_modules/**"]),
  ...compat.extends("next/core-web-vitals", "next/typescript"),
];
