// eth-tomorrow entry writer: deterministic, no network, no timestamps.
// Copies line.txt byte-for-byte into $MAKEFUN_OUTPUT_DIR/entry.txt
// (default /output/entry.txt) so the judged text is exactly line.txt.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const dir = dirname(fileURLToPath(import.meta.url));
const text = readFileSync(join(dir, "line.txt"), "utf8");

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
const outFile = join(outDir, "entry.txt");
mkdirSync(outDir, { recursive: true });
writeFileSync(outFile, text, "utf8");
console.log(`Wrote ${outFile} (${Buffer.byteLength(text, "utf8")} bytes)`);
