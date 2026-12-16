import { MongoMemoryServer } from 'mongodb-memory-server';
import mongoose from 'mongoose';

let mongoServer;

const connectTestDb = async () => {
  mongoServer = await MongoMemoryServer.create();

  await mongoose.connect(mongoServer.getUri());
};

const clearTestDb = async () => {
  const { collections } = mongoose.connection;

  await Promise.all(
    Object.values(collections).map((collection) => collection.deleteMany({})),
  );
};

const stopTestDb = async () => {
  await mongoose.connection.close();
  await mongoServer.stop();
};

export default { connectTestDb, clearTestDb, stopTestDb };
