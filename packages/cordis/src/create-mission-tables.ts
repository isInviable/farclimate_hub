import { close, runSqlFiles } from "./run-sql.js";
import { confirmWriteTarget } from "./target.js";

// All three files are idempotent and, unlike 02_rls.sql, safe against the hosted project:
// the mission_* tables and data_sources have no hand-made policies to collide with.

async function main() {
  confirmWriteTarget("mission:create");
  const files = ["03_mission_tables.sql", "04_mission_rls.sql", "05_mission_views.sql"];
  console.log(`Applying ${files.join(", ")}...\n`);
  await runSqlFiles(files);
  console.log("\nMission schema statements applied.");
  await close();
}

main().catch(async (err) => {
  console.error("Failed to apply the Mission schema:", err);
  await close().catch(() => undefined);
  process.exit(1);
});
