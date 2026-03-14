import { createApp } from "./app.js";

function parsePort(raw: string | undefined): number {
  if (raw === undefined || raw === "") return 3000;
  const parsed = Number(raw);
  if (!Number.isInteger(parsed) || parsed < 0 || parsed > 65535) {
    throw new Error(`Invalid PORT value: "${raw}"`);
  }
  return parsed;
}

async function start(): Promise<void> {
  const port = parsePort(process.env.PORT);
  const app = await createApp();

  let closing = false;
  for (const signal of ["SIGTERM", "SIGINT"] as const) {
    process.on(signal, async () => {
      if (closing) return;
      closing = true;
      app.log.info(`Received ${signal}, shutting down...`);
      try {
        await app.close();
        process.exit(0);
      } catch (err) {
        app.log.error(err, "Error during shutdown");
        process.exit(1);
      }
    });
  }

  await app.listen({ port, host: "0.0.0.0" });
}

start().catch((err) => {
  console.error("Failed to start server:", err);
  process.exit(1);
});
