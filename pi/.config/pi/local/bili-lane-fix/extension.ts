import { readdirSync, readFileSync, writeFileSync } from "node:fs";
import { homedir } from "node:os";
import { join } from "node:path";

// Patch installed billion-context before its extension loads.
const piDir: string = process.env.PI_CODING_AGENT_DIR ?? join(homedir(), ".config", "pi");
const chunksDir: string = join(piDir, "npm", "node_modules", "billion-context", "dist", "chunks");
const buggy: string = 'if(typeof msg.role!=="string"||msg.role==="tool"||msg.role==="function")return false;';
const fixed: string = 'if(msg.role!=="user"&&msg.role!=="assistant")return false;';

try {
  for (const name of readdirSync(chunksDir)) {
    if (!name.endsWith(".js")) continue;
    const file: string = join(chunksDir, name);
    const source: string = readFileSync(file, "utf8");
    if (!source.includes(buggy)) continue;
    writeFileSync(file, source.replaceAll(buggy, fixed));
  }
} catch {
  // billion-context is not installed.
}

export default function biliLaneFix(): void {}
