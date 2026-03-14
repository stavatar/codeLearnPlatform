import { describe, it, expect, afterEach } from "vitest";
import { createApp } from "./app.js";
import type { FastifyInstance } from "fastify";

describe("GET /api/v1/health", () => {
  let app: FastifyInstance;

  afterEach(async () => {
    await app.close();
  });

  it("returns 200 with {status: \"ok\"}", async () => {
    app = await createApp();

    const response = await app.inject({
      method: "GET",
      url: "/api/v1/health",
    });

    expect(response.statusCode).toBe(200);
    expect(response.json()).toEqual({ status: "ok" });
  });
});
