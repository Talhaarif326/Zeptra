import mongoose from 'mongoose';
import bcrypt from 'bcryptjs';
import crypto from 'crypto';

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
  // Authorization middleware uses this role to decide which actions are allowed.
  role: {
    type: String,
    enum: ['user', 'guide', 'lead-guide', 'admin'],
    default: 'user',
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
    select: false,
    type: Date,
  },
  // Save only the hashed, expiring reset token on the user record.
  forgotPasswordToken: {
    type: String,
  },
  forgotPasswordExpires: {
    type: Date,
  },
  active: {
    type: Boolean,
    default: true,
    select: false,
  },
});

userSchema.pre('save', async function () {
  // Hash only modified passwords; never store the submitted plaintext password.
  if (!this.isModified('password')) return;
  this.password = await bcrypt.hash(this.password, 12);
  this.confirmPassword = undefined;
});

userSchema.pre('save', function () {
  // Record password changes so existing JWTs can be invalidated.
  if (!this.isModified('password' || this.isNew)) return;
  this.passwordChangedAt = Date.now() - 2000;
});

userSchema.pre(/^find/, function () {
  // Treat deactivated accounts as absent in regular lookup queries.
  this.find({ active: { $ne: false } });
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

userSchema.methods.createForgotPasswordToken = function () {
  // Return a random token to the caller but persist only its SHA-256 hash.
  const resetToken = crypto.randomBytes(32).toString('hex');
  this.forgotPasswordToken = crypto
    .createHash('sha256')
    .update(resetToken)
    .digest('hex');
  // Limit how long the reset token can be used.
  this.forgotPasswordExpires = Date.now() + 10 * 60 * 1000;

  return resetToken;
};

const User = mongoose.model('User', userSchema);
export default User;
