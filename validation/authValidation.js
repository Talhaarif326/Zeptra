import z from 'zod';

// Request schemas: validateBody uses a different schema for each public auth action.
// Signup checks both password lengths; equality is checked on the user document.
const signupPostRequestSchema = z.object({
  name: z.string(),
  email: z.email(),
  password: z.string().min(8),
  confirmPassword: z.string().min(8),
  // Accepted by this schema, but the signup controller does not copy these optional fields.
  photo: z.string().optional(),
  passwordChangedAt: z.string().optional(),
  role: z.string().optional(),
});

// Validate the credential fields; the login handler checks them against the saved account.
const loginPostRequestSchema = z.object({
  email: z.email(),
  password: z.string(),
});

// Recovery starts with an email; the reset token comes later as a route parameter.
const forgotPasswordRequestSchema = z.object({
  email: z.email(),
});

export default {
  signupPostRequestSchema,
  loginPostRequestSchema,
  forgotPasswordRequestSchema,
};
