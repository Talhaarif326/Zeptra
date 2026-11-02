import fs from 'fs';

const users = JSON.parse(
  fs.readFileSync(`./dev-data/data/users.json`, 'utf-8'),
);

const getAllUsers = (req, res) => {
  res.status(200).json({
    status: 'success',
    result: users.length,
    data: users,
  });
};

const getUserById = (req, res) => {
  const { id } = req.params;
  const user = users.find((u) => u._id === id);
  console.log(user);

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
  const { id } = req.params;

  const user = users.find((u) => u._id === id);

  if (!user) {
    return res.status(404).json({
      status: 'error',
      message: 'User not found',
    });
  }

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
  const { id } = req.params;

  const user = users.find((u) => u._id === id);

  if (!user) {
    return res.status(404).json({
      status: 'error',
      message: 'User not found',
    });
  }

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
