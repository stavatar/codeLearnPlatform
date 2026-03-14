import { createApp } from "./app.js";

function parsePort(raw: string | undefined): number {
  const fallback = 3000;
  if (raw === undefined || raw === "") return fallback;
  const parsed = Number(raw);
  if (!Number.isInteger(parsed) || parsed < 0 || parsed > 65535) {
    throw new Error(`Invalid PORT value: "${raw}"`);
  }
  return parsed;
}

async function start(): Promise<void> {
  const port = parsePort(process.env.PORT);
  const app = await createApp();

  for (const signal of ["SIGTERM", "SIGINT"] as const) {
    process.on(signal, () => {
      app.log.info(`Received ${signal}, shutting down...`);
      app.close().then(() => {
        process.exit(0);
      }).catch((err) => {
        app.log.error(err, "Error during shutdown");
        process.exit(1);
      });
    });
  }

  try {
    await app.listen({ port, host: "0.0.0.0" });
  } catch (err) {
    app.log.error(err);
    process.exit(1);
  }
}

start();
