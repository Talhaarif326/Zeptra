import z from 'zod';

// Request schemas: validateBody uses a different schema for each public auth action.
// Validate registration fields before creating a user document.
const signupPostRequestSchema = z
  .object({
    name: z.string(),
    email: z.email('Please provide a valid email'),
    password: z.string('Password must be at least 8 characters long').min(8),
    confirmPassword: z.string('Please confirm your password').min(8),
    // Accepted by this schema, but the signup controller does not copy these optional fields.
    photo: z.string().optional(),
    passwordChangedAt: z.string().optional(),
    role: z.string().optional(),
  })
  .refine((data) => data.password === data.confirmPassword, {
    message: 'Passwords must match',
    path: ['confirmPassword'],
  });

// Validate the credential fields; the login handler checks them against the saved account.
const loginPostRequestSchema = z.object({
  email: z.email('Please provide a valid email'),
  password: z.string('Password is required'),
});

// Recovery starts with an email; the reset token comes later as a route parameter.
const forgotPasswordRequestSchema = z.object({
  email: z.email('Please provide a valid email'),
});

export default {
  signupPostRequestSchema,
  loginPostRequestSchema,
  forgotPasswordRequestSchema,
};
