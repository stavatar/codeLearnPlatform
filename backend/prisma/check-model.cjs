#!/usr/bin/env node
'use strict';
const fs = require('fs');

const [schemaPath, modelName, ...pairs] = process.argv.slice(2);

if (!schemaPath || !modelName) {
  console.error('Usage: check-model.js <schema-path> <model-name> [regex label ...]');
  process.exit(2);
}

if (!fs.existsSync(schemaPath)) {
  console.log(`FAIL:${modelName}: schema file not found at ${schemaPath}`);
  console.log('RESULT:0:1');
  process.exit(1);
}

const content = fs.readFileSync(schemaPath, 'utf8');
const re = new RegExp(`model ${modelName}\\s*\\{([\\s\\S]*?)\\n\\}`);
const match = content.match(re);

if (!match) {
  console.log(`FAIL:${modelName}: model block extraction`);
  console.log('RESULT:0:1');
  process.exit(1);
}

const block = match[1];
let pass = 0;
let fail = 0;

for (let i = 0; i < pairs.length; i += 2) {
  const regex = new RegExp(pairs[i]);
  const label = pairs[i + 1];
  if (regex.test(block)) {
    console.log(`PASS:${label}`);
    pass++;
  } else {
    console.log(`FAIL:${label}`);
    fail++;
  }
}

console.log(`RESULT:${pass}:${fail}`);
process.exit(fail > 0 ? 1 : 0);
