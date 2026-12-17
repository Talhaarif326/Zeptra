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
      message: 'Passwords must match',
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
  // Reset credentials are excluded from normal queries unless explicitly selected.
  forgotPasswordhashedOtp: {
    select: false,
    type: String,
  },
  forgotPasswordExpires: {
    select: false,
    type: Date,
  },
  active: {
    type: Boolean,
    default: true,
    select: false,
  },
});

// Document middleware: both save hooks operate on the same user document.
// Hash a changed password and discard its confirmation before writing the user.
userSchema.pre('save', async function () {
  if (!this.isModified('password')) return;
  this.password = await bcrypt.hash(this.password, 12);
  this.confirmPassword = undefined;
});

// Backdate the password-change timestamp slightly for comparison with JWT issue times.
userSchema.pre('save', function () {
  if (!this.isModified('password') || this.isNew) return;
  this.passwordChangedAt = Date.now() - 2000;
});

// Query middleware: like the tour visibility hook, this adds a condition to find operations.
// Exclude inactive accounts, including when protect looks up the bearer of a token.
userSchema.pre(/^find/, function () {
  this.find({ active: { $ne: false } });
});

// Instance methods: callers invoke these on a user document, not on the User model.
userSchema.methods.correctPassword = async function (
  candidatePassword,
  userPassword,
) {
  // Compare a login candidate with the saved password hash.
  return await bcrypt.compare(candidatePassword, userPassword);
};

// Compare token issue time with the change timestamp when that field is loaded.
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

// Return the raw token for email; the caller must save the hash and expiry set here.
userSchema.methods.createForgotPasswordToken = function () {
  const otp = crypto.randomInt(100000, 1000000).toString();

  this.forgotPasswordhashedOtp = crypto
    .createHash('sha256')
    .update(otp)
    .digest('hex');
  // Limit how long the reset token can be used.
  this.forgotPasswordExpires = Date.now() + 10 * 60 * 1000;

  return otp;
};

const User = mongoose.model('User', userSchema);
export default User;
