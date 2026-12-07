// eslint-disable-next-line import/no-extraneous-dependencies
import nodemailer from 'nodemailer';

// Send a plain-text message using SMTP settings from the environment.
const sendEmail = async (options) => {
  // Configure the SMTP transport used for this email.
  const transport = nodemailer.createTransport({
    host: process.env.EMAIL_HOST,
    port: Number(process.env.EMAIL_PORT),
    secure: true,
    auth: {
      user: process.env.EMAIL_USERNAME,
      pass: process.env.EMAIL_PASSWORD,
    },
  });

  // Map the caller's email details to Nodemailer's message format.
  const mailOption = {
    from: process.env.EMAIL_USERNAME,
    to: options.email,
    subject: options.subject,
    text: options.message,
  };

  await transport.sendMail(mailOption);
};

export default sendEmail;
