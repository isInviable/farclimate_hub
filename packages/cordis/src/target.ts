import { hasFlag } from "./paths.js";

const LOCAL_HOSTS = new Set(["127.0.0.1", "localhost", "::1", "[::1]"]);

/**
 * Prints which database a writing command is about to touch and refuses a non-local one
 * unless `--remote` is passed. `scripts/with-local-db.sh` (the `*:local` scripts) points
 * DATABASE_URL at the local Supabase stack; the repo-root .env points at production.
 */
export function confirmWriteTarget(command: string): void {
  const raw = process.env.DATABASE_URL ?? "";
  let host = "(unparseable DATABASE_URL)";
  try {
    host = new URL(raw).hostname;
  } catch {
    // keep the placeholder: treated as remote below
  }
  const local = LOCAL_HOSTS.has(host);
  console.log(`${command}: target database host ${host} (${local ? "local" : "REMOTE"})`);

  if (!local && !hasFlag("--remote")) {
    console.error(
      [
        "",
        `Refusing to write to a non-local database without --remote.`,
        `  Test first:  pnpm ${command}:local`,
        `  Then:        pnpm ${command} --remote`,
      ].join("\n"),
    );
    process.exit(1);
  }
}
