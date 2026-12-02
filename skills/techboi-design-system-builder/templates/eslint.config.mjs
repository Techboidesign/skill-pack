// @shadcn/lint: https://github.com/shadcn-ui/lint
// pnpm add -D @shadcn/lint eslint @typescript-eslint/parser
import { defineConfig } from "eslint/config";
import tsParser from "@typescript-eslint/parser";
import { plugin as shadcn } from "@shadcn/lint";

export default defineConfig([
  {
    files: ["**/*.{ts,tsx,js,jsx}"],
    ignores: ["components/ui/**"], // primitives own their styles; everything else uses tokens and variants
    languageOptions: { parser: tsParser, parserOptions: { ecmaFeatures: { jsx: true } } },
    plugins: { shadcn },
    rules: {
      "shadcn/no-restyle": "error",
      "shadcn/no-raw-colors": "error",
      "shadcn/no-arbitrary-values": "error",
      "shadcn/no-inline-styles": "error",
      "shadcn/no-unknown-classes": "error",
      "shadcn/require-static-classes": "error",
    },
    // settings: { shadcn: { ui: "@/components/ui", note: "Use semantic tokens. See AI_GUIDE.md." } },
  },
]);
