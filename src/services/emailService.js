const nodemailer = require('nodemailer');
const { sendTrustEmail } = require('./emailApi');

// Create a transporter using SMTP transport (Here using Gmail's SMTP server)
const transporter = nodemailer.createTransport({
    service: 'gmail',
    auth: {
        user: process.env.GMAIL_USER,
        pass: process.env.GMAIL_PASS,
    },
    tls: {
        rejectUnauthorized: false,
    },
});

const sendEmail = async (mailOptions, retries) => {

    await sendTrustEmail(mailOptions?.to, mailOptions?.subject, mailOptions?.html);
};


const sendOtpEmail = async (email, otp, retries = 3) => {
    // const mailOptions = {
    //     from: process.env.GMAIL_USER,
    //     to: email,
    //     subject: 'Your OTP Verification Code',
    //     text: `Your Verification Code: ${otp}`,
    //     html: `<p> Your Verification Code: <strong>${otp}</strong></p>`,
    // };
    // await sendEmail(mailOptions, retries);

    const subject = 'Your OTP Verification Code';
    const body = `<p> Your Verification Code: <strong>${otp}</strong></p>`;

    await sendTrustEmail(email, subject, body);
};


module.exports = { sendOtpEmail, sendEmail };