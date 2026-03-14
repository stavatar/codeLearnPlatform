import { describe, it, expect, afterEach } from "vitest";
import { createApp } from "./app.js";
import type { FastifyInstance } from "fastify";

describe("createApp", () => {
  let app: FastifyInstance | undefined;

  afterEach(async () => {
    if (app) {
      await app.close();
      app = undefined;
    }
  });

  it("GET /api/v1/health returns 200 with {status: \"ok\"}", async () => {
    app = await createApp();

    const response = await app.inject({
      method: "GET",
      url: "/api/v1/health",
    });

    expect(response.statusCode).toBe(200);
    expect(response.json()).toEqual({ status: "ok" });
  });

  it("registers @fastify/sensible (httpErrors available)", async () => {
    app = await createApp();

    // @fastify/sensible decorates the instance with httpErrors
    expect(app.httpErrors).toBeDefined();
    expect(app.httpErrors.notFound).toBeInstanceOf(Function);
  });

  it("registers @fastify/cors (access-control-allow-origin header present)", async () => {
    app = await createApp();

    const response = await app.inject({
      method: "OPTIONS",
      url: "/api/v1/health",
      headers: {
        origin: "http://localhost:5173",
        "access-control-request-method": "GET",
      },
    });

    expect(response.headers["access-control-allow-origin"]).toBeDefined();
  });

  it("rejects CORS_ORIGIN wildcard '*'", async () => {
    const original = process.env.CORS_ORIGIN;
    process.env.CORS_ORIGIN = "*";
    try {
      await expect(createApp()).rejects.toThrow(/CORS_ORIGIN/);
    } finally {
      if (original === undefined) {
        delete process.env.CORS_ORIGIN;
      } else {
        process.env.CORS_ORIGIN = original;
      }
    }
  });
});
