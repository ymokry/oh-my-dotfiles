import { existsSync, readdirSync, readFileSync, renameSync, writeFileSync } from "node:fs";
import { homedir } from "node:os";
import { join } from "node:path";

// Patch installed billion-context before its extension loads.
const piDir: string = process.env.PI_CODING_AGENT_DIR ?? join(homedir(), ".config", "pi");
const chunksDir: string = join(piDir, "npm", "node_modules", "billion-context", "dist", "chunks");
const patches: Array<[string, string]> = [
  [
    'if(typeof msg.role!=="string"||msg.role==="tool"||msg.role==="function")return false;',
    'if(msg.role!=="user"&&msg.role!=="assistant")return false;',
  ],
  ["console.error(`bili-plugin: legacy id lane bail", "void(`bili-plugin: legacy id lane bail"],
];

if (existsSync(chunksDir)) {
  try {
    for (const name of readdirSync(chunksDir)) {
      if (!name.endsWith(".js")) continue;
      const file: string = join(chunksDir, name);
      let source: string = readFileSync(file, "utf8");
      let changed = false;
      for (const [from, to] of patches) {
        if (!source.includes(from)) continue;
        source = source.replaceAll(from, to);
        changed = true;
      }
      if (!changed) continue;
      const tmp: string = `${file}.${process.pid}.tmp`;
      writeFileSync(tmp, source);
      renameSync(tmp, file);
    }
  } catch (error) {
    console.warn("bili-lane-fix: failed to patch billion-context", error);
  }
}

export default function biliLaneFix(): void {}
