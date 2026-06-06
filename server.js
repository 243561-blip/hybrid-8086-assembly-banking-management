const express = require('express');
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json());

// In-memory Database to store multiple user accounts
const bankDatabase = {};
// Global tracking variable for who is currently logged into the browser session
let loggedInUser = null; 

app.post('/api/bank/register', (req, res) => {
    const { name, email, password, pin } = req.body;

    if (!name || !email || !password || !pin) {
        return res.status(400).json({ status: "Registration Failed: Missing information!" });
    }

    // Check if user email already exists
    const emailExists = Object.values(bankDatabase).some(user => user.email === email);
    if (emailExists) {
        return res.status(400).json({ status: "Registration Failed: Email already registered!" });
    }

    // Generate a real unique 8-digit Bank Transaction/Account Number
    const accountNumber = Math.floor(10000000 + Math.random() * 90000000).toString();

    // Save the complete user profile
    bankDatabase[accountNumber] = {
        name,
        email,
        password,
        pin: pin.toString(),
        balance: 0,
        accountNumber
    };

    res.json({ 
        status: "Account Created Successfully!", 
        accountNumber: accountNumber 
    });
});

app.post('/api/bank/login', (req, res) => {
    const { accountNumber, pin } = req.body;

    const user = bankDatabase[accountNumber];

    if (!user || user.pin !== pin.toString()) {
        return res.status(401).json({ status: "Authentication Failed: Invalid Account Number or PIN!" });
    }

    loggedInUser = user; // Set active session
    res.json({ 
        status: "Login Successful!", 
        user: { name: user.name, email: user.email, accountNumber: user.accountNumber, balance: user.balance } 
    });
});

app.post('/api/bank/logout', (req, res) => {
    loggedInUser = null;
    res.json({ status: "Logged out successfully." });
});

app.post('/api/bank/transaction', (req, res) => {
    const { choice, amount, pin } = req.body;

    if (!loggedInUser) {
        return res.status(403).json({ status: "Security Error: No active session. Please log in!" });
    }

    // Verify security PIN before processing ANY monetary action
    if (loggedInUser.pin !== pin.toString()) {
        return res.status(401).json({ status: "Security Error: Transaction Denied! Incorrect PIN number." });
    }

    const txAmount = parseInt(amount, 10);
    let status = "Transaction Complete";

    if (choice === 'deposit') {
        if (!txAmount || txAmount <= 0) return res.status(400).json({ status: "Failed: Invalid amount" });
        loggedInUser.balance += txAmount;
        status = `Successfully deposited $${txAmount}!`;
    } 
    else if (choice === 'withdraw') {
        if (!txAmount || txAmount <= 0) return res.status(400).json({ status: "Failed: Invalid amount" });
        if (loggedInUser.balance >= txAmount) {
            loggedInUser.balance -= txAmount;
            status = `Successfully withdrew $${txAmount}!`;
        } else {
            return res.status(400).json({ status: "Transaction Failed: Insufficient Account Balance!" });
        }
    }
    else if (choice === 'balance') {
        status = "Account Balance Refreshed.";
    }

    res.json({ balance: loggedInUser.balance, status: status });
});

app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});

app.listen(3000, () => {
    console.log("=========================================================");
    console.log(" REAL BANK MANAGEMENT BACKEND SYSTEM RUNNING             ");
    console.log(" Active Web Portal URL link: http://localhost:3000       ");
    console.log("=========================================================");
});