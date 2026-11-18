import { isValidObjectId } from 'mongoose';
import z from 'zod';

// The controller can supply the author from the login and the tour from a nested URL.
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

// Only review text and rating are editable; either may be omitted on PATCH.
const ReviewPatchRequestSchema = z.object({
  review: z.string().optional(),
  rating: z.number().min(1).max(5).optional(),
});

export default { ReviewPostRequestSchema, ReviewPatchRequestSchema };
