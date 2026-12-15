import { expect, test } from "vite-plus/test";
import { readFileSync } from "node:fs";

test("vp install installed the pinned local CLI", () => {
  const project = JSON.parse(readFileSync("package.json", "utf8"));
  const cli = JSON.parse(readFileSync("node_modules/vite-plus/package.json", "utf8"));
  expect(cli.version).toBe(project.devDependencies["vite-plus"]);
});
