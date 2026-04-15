const express = require("express");
const dotenv = require("dotenv");
const path = require("path");
const bodyParser = require("body-parser");
const cookieParser = require("cookie-parser");
const cors = require("cors");
const cron = require('node-cron');
const bcrypt = require('bcrypt');

dotenv.config();

const app = express();
const PORT = process.env.PORT;

// ✅ Import webhook route and controller
const { stripeWebhook } = require("./src/controller/user/paymentController");

// ✅ Register Stripe webhook FIRST and use raw parser here only
app.post("/api/user/stripe/webhook", express.raw({ type: 'application/json' }), stripeWebhook);

// ✅ Now you can use other middlewares safely
app.use(bodyParser.json()); // after webhook
app.use(cookieParser());
app.use(cors());

// Static folders
app.use('/uploads', express.static(path.join(__dirname, 'src/uploads')));
app.use('/downloads', express.static(path.join(__dirname, 'src/downloads')));

// Import routes
const userRoutes = require("./src/routes/user/userProfileRoutes");
const accountsRoutes = require("./src/routes/user/accountsRoutes");
const userOpratationRoutes = require("./src/routes/user/userOpratationRoutes");
const adminRoutes = require("./src/routes/admin/userManagementRoutes");
const superAdminRoutes = require("./src/routes/superAdmin/manageFirmRoutes");

const { INIT_DEFAULT_MENU } = require("./src/config/menuConfig");
const { INIT_SUBSCRIPTION_PLAN } = require("./src/config/subscriptionConfig");
const { runMonthlyTask } = require("./src/jobs/cronJobs");
const { INIT_DEFAULT_ROLE } = require("./src/config/roleConfig");



// Register other routes
app.use("/api", userRoutes);
app.use("/api", accountsRoutes);
app.use("/api/user", userOpratationRoutes);
app.use("/api/admin", adminRoutes);
app.use("/api/superadmin", superAdminRoutes);

app.listen(PORT, async (err) => {
    if (err) {
        console.log("Server failed to start");
    } else {
        console.log(`Server is running on ${PORT}`);
        console.log("Initializing default data...");
        await INIT_DEFAULT_MENU();
        await INIT_SUBSCRIPTION_PLAN();
        await INIT_DEFAULT_ROLE();
    }
});
