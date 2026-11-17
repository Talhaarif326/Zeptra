import { isValidObjectId } from 'mongoose';
import z from 'zod';

const ReviewPostRequestSchema = z.object({
  review: z.string(),
  rating: z.number().min(1).max(5),
  user: z
    .string()
    .refine((value) => isValidObjectId(value))
    .optional(),
  tour: z
    .string()
    .refine((value) => isValidObjectId(value))
    .optional(),
});

export default { ReviewPostRequestSchema };
