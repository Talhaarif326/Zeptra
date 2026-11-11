import mongoose from 'mongoose';
import bcrypt from 'bcryptjs';

// Define persisted user fields and their basic validation rules.
const userSchema = new mongoose.Schema({
  name: {
    type: String,
    required: [true, 'Please provide your name'],
  },
  email: {
    type: String,
    required: [true, 'Please provide your email'],
    unique: true,
  },
  password: {
    type: String,
    required: [true, 'Please provide your password'],
    select: false,
  },
  confirmPassword: {
    type: String,
    required: [true, 'Please confirm your password'],
    validate: {
      validator: function (val) {
        return val === this.password;
      },
    },
  },
  photo: {
    type: String,
  },
  passwordChangedAt: {
    type: Date,
  },
});

userSchema.pre('save', async function () {
  // Hash only modified passwords; never store the submitted plaintext password.
  if (!this.isModified('password')) return;
  this.password = await bcrypt.hash(this.password, 12);
  this.confirmPassword = undefined;
});

userSchema.methods.correctPassword = async function (
  candidatePassword,
  userPassword,
) {
  // Compare a login candidate with the saved password hash.
  return await bcrypt.compare(candidatePassword, userPassword);
};

userSchema.methods.passwordChangedAfter = function (timeStamp) {
  if (this.passwordChangedAt) {
    // JWT iat values are Unix seconds, while the database date is milliseconds.
    const passwordChanged = parseInt(
      this.passwordChangedAt.getTime() / 1000,
      10,
    );

    return timeStamp < passwordChanged;
  }
  return false;
};

const User = mongoose.model('User', userSchema);
export default User;
