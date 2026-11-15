import z from 'zod';

// Validate incoming authentication request bodies before controller logic runs.
const signupPostRequestSchema = z.object({
  name: z.string(),
  email: z.email(),
  password: z.string().min(8),
  confirmPassword: z.string().min(8),
  photo: z.string().optional(),
  passwordChangedAt: z.string().optional(),
  role: z.string().optional(),
});

const loginPostRequestSchema = z.object({
  email: z.email(),
  password: z.string(),
});

const forgotPasswordRequestSchema = z.object({
  email: z.email(),
});

export default {
  signupPostRequestSchema,
  loginPostRequestSchema,
  forgotPasswordRequestSchema,
};
