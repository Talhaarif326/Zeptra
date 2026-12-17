import { afterAll, beforeAll, beforeEach, vi } from 'vitest';
import * as emailService from '../../src/utils/email.js';

import setupDb from './db.setup.js';

const setupTestDatabase = () => {
  beforeAll(async () => {
    vi.spyOn(emailService, 'default').mockResolvedValue(true);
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
