import { PrismaClient } from '../../generated/prisma/client.js';

const logOptions: Array<'query' | 'warn' | 'error'> =
  process.env.NODE_ENV === 'development'
    ? ['query', 'warn', 'error']
    : ['warn', 'error'];

declare const globalThis: {
  __prisma?: PrismaClient;
} & typeof global;

const prisma: PrismaClient = (globalThis.__prisma ??= new PrismaClient({
  log: logOptions,
}));

export default prisma;
