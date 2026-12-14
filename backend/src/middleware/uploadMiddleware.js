// eslint-disable-next-line import/no-extraneous-dependencies
import multer from 'multer';

// Express serves this directory at /img/tours. Tour documents store only filenames.
const multerStorage = multer.diskStorage({
  destination: (req, file, cb) => {
    cb(null, 'public/img/tours/');
  },
  filename: (req, file, cb) => {
    const ext = file.mimetype.split('/')[1];
    cb(null, `${file.fieldname}-${Date.now()}.${ext}`);
  },
});

const multerFilter = (req, file, cb) => {
  if (file.mimetype.startsWith('image/')) {
    cb(null, true);
  } else {
    cb(new Error('Only image files are allowed!'), false);
  }
};
const upload = multer({ storage: multerStorage, fileFilter: multerFilter });
// These field names must match the multipart keys in the Flutter tour mapper.
const uploadTourImages = upload.fields([
  { name: 'imageCover', maxCount: 1 },
  { name: 'images', maxCount: 5 },
]);

const prepareTourUploadData = (req, res, next) => {
  if (!req.files) return next();

  // Multer groups files by field, including the single cover in a one-element array.
  if (req.files.imageCover) {
    req.body.imageCover = req.files.imageCover[0].filename;
  }

  if (req.files.images) {
    req.body.images = req.files.images.map((file) => file.filename);
  }

  // Multipart text fields arrive as strings. Restore nested values before Mongoose validation.
  if (typeof req.body.startLocation === 'string') {
    req.body.startLocation = JSON.parse(req.body.startLocation);
  }

  if (typeof req.body.locations === 'string') {
    req.body.locations = JSON.parse(req.body.locations);
  }

  if (typeof req.body.startDates === 'string') {
    req.body.startDates = JSON.parse(req.body.startDates);
  }

  next();
};

export default {
  uploadTourImages,
  prepareTourUploadData,
};
