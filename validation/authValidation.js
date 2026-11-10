import z from 'zod';

const signupPostRequestSchema = z.object({
  name: z.string(),
  email: z.email(),
  password: z.string().min(8),
  confirmPassword: z.string().min(8),
  photo: z.string().optional(),
});

const loginPostRequestSchema = z.object({
  email: z.email(),
  password: z.string(),
});

export default { signupPostRequestSchema, loginPostRequestSchema };
