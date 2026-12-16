import { afterAll, beforeAll, beforeEach } from 'vitest';
import setupDb from './db.setup.js';

const setupTestDatabase = () => {
  beforeAll(async () => {
    process.env.JWT_SECRET = 'this-is-a-test-secret';
    process.env.JWT_EXPIRES_IN = '1h';
    await setupDb.connectTestDb();
  });

  beforeEach(async () => {
    await setupDb.clearTestDb();
  });

  afterAll(async () => {
    await setupDb.stopTestDb();
  });
};

export default setupTestDatabase;
