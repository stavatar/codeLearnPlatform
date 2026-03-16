import { describe, it, expect } from 'vitest';

describe('Prisma client singleton', () => {
  it('exports an object with $connect method (PrismaClient duck-type)', async () => {
    const { default: prisma } = await import('./index.js');
    expect(prisma).toBeDefined();
    expect(typeof prisma).toBe('object');
    expect(typeof prisma.$connect).toBe('function');
  });

  it('returns the same instance on repeated imports (singleton)', async () => {
    const mod1 = await import('./index.js');
    const mod2 = await import('./index.js');
    expect(mod1.default).toBe(mod2.default);
  });
});
