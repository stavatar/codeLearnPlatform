import Fastify, { type FastifyInstance } from "fastify";
import sensible from "@fastify/sensible";
import cors from "@fastify/cors";

export async function createApp(): Promise<FastifyInstance> {
  const corsOrigin = process.env.CORS_ORIGIN ?? "http://localhost:5173";
  if (corsOrigin === "*") {
    throw new Error("CORS_ORIGIN must not be wildcard '*'");
  }

  const app = Fastify({ logger: true });

  await app.register(sensible);
  await app.register(cors, { origin: corsOrigin });

  app.get("/api/v1/health", async () => {
    return { status: "ok" };
  });

  return app;
}
