// eslint-disable-next-line import/no-extraneous-dependencies
import multer from 'multer';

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
const uploadTourImages = upload.fields([
  { name: 'imageCover', maxCount: 1 },
  { name: 'image', maxCount: 5 },
]);

const setTourImagesFileName = (req, res, next) => {
  if (!req.files) return next();

  if (req.file.imageCover) {
    req.body.imageCover = req.file.imageCover[0].filename;
  }

  if (req.files.image) {
    req.body.image = req.files.image.map((file) => file.filename);
  }

  if (typeof req.body.startLocations === 'string') {
    req.body.image = JSON.parse(req.body.startLocations);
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
  setTourImagesFileName,
};
