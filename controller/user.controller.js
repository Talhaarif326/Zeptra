import fs from 'fs';

// This controller currently uses a JSON file as a simple user data store.
const users = JSON.parse(
  fs.readFileSync(`./dev-data/data/users.json`, 'utf-8'),
);

const getAllUsers = (req, res) => {
  // Return the complete user collection with a count for the client.
  res.status(200).json({
    status: 'success',
    result: users.length,
    data: users,
  });
};

const getUserById = (req, res) => {
  // Match the route parameter against the ID stored in the in-memory data.
  const { id } = req.params;
  const user = users.find((u) => u._id === id);

  if (!user) {
    return res.status(404).json({
      status: 'error',
      message: 'User not found',
    });
  }

  res.status(200).json({
    status: 'success',
    data: user,
  });
};

const createUser = (req, res) => {
  // Append the submitted user and persist the updated collection to disk.
  const newuser = req.body;

  users.push(newuser);
  fs.writeFile(`./dev-data/data/users.json`, JSON.stringify(users), (err) => {
    if (err) {
      res.status(500).json({
        status: 'error',
        message: 'Failed to write file',
      });
    }
  });
  res.status(201).json({
    status: 'success',
    data: newuser,
  });
};

const updateUser = (req, res) => {
  // Find the requested user and merge the submitted fields into it.
  const { id } = req.params;

  const user = users.find((u) => u._id === id);

  if (!user) {
    return res.status(404).json({
      status: 'error',
      message: 'User not found',
    });
  }

  // Copy submitted fields onto the existing record before saving it.
  Object.assign(user, req.body);
  fs.writeFile(`./dev-data/data/users.json`, JSON.stringify(users), (err) => {
    if (err) {
      res.status(500).json({
        status: 'error',
        message: 'Failed to write file',
      });
    }
  });
  res.status(200).json({
    status: 'success',
    data: user,
  });
};

const deleteUser = (req, res) => {
  // Find the requested user, remove it from the collection, then save the file.
  const { id } = req.params;

  const user = users.find((u) => u._id === id);

  if (!user) {
    return res.status(404).json({
      status: 'error',
      message: 'User not found',
    });
  }

  // Remove the matched record from memory, then persist the remaining users.
  users.splice(users.indexOf(user), 1);
  fs.writeFile(`./dev-data/data/users.json`, JSON.stringify(users), (err) => {
    if (err) {
      res.status(500).json({
        status: 'error',
        message: 'Failed to write file',
      });
    }
  });
  res.status(200).json({
    status: 'success',
    data: user,
  });
};

export default {
  getAllUsers,
  getUserById,
  createUser,
  updateUser,
  deleteUser,
};
