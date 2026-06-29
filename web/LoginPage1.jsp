<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Loan Offers</title>
  <style>
    body {
      margin: 0;
      font-family: "Poppins", sans-serif;
      background: #f5f7fa;
      color: #333;
    }

    header {
      background: #004080;
      color: white;
      padding: 18px 30px;
      font-size: 22px;
      font-weight: bold;
      text-align: center;
      box-shadow: 0 2px 6px rgba(0,0,0,0.2);
      position: relative;
    }

    .back-btn {
      position: absolute;
      left: 20px;
      top: 50%;
      transform: translateY(-50%);
      background: white;
      color: #004080;
      padding: 8px 14px;
      border-radius: 8px;
      font-size: 14px;
      font-weight: bold;
      text-decoration: none;
      transition: background 0.3s ease;
    }

    .back-btn:hover {
      background: #e6e6e6;
    }

    .container {
      max-width: 1200px;
      margin: 30px auto;
      padding: 0 20px;
    }

    h2 {
      margin-bottom: 20px;
      color: #004080;
      border-left: 5px solid #004080;
      padding-left: 10px;
    }

    .card-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 20px;
      margin-bottom: 40px;
    }

    .card {
      background: white;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      padding: 20px;
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .card:hover {
      transform: translateY(-6px);
      box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }

    .card h3 {
      color: #004080;
      margin-bottom: 15px;
      font-size: 20px;
    }

    .card p {
      margin: 6px 0;
      font-size: 15px;
    }

    .btn {
      display: inline-block;
      margin-top: 15px;
      padding: 10px 16px;
      background: #004080;
      color: white;
      border: none;
      border-radius: 8px;
      text-decoration: none;
      font-size: 14px;
      font-weight: bold;
      cursor: pointer;
      transition: background 0.3s ease;
    }

    .btn:hover {
      background: #0066cc;
    }

    /* Loan Calculator */
    .calculator {
      background: white;
      border-radius: 12px;
      padding: 25px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      max-width: 600px;
      margin: 0 auto 50px auto;
    }

    .calculator h3 {
      margin-bottom: 15px;
      color: #004080;
    }

    .calculator input {
      width: 100%;
      padding: 10px;
      margin: 8px 0;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 14px;
    }

    .calculator button {
      width: 100%;
      margin-top: 15px;
    }

    .result {
      margin-top: 15px;
      font-weight: bold;
      color: #004080;
    }
  </style>
</head>
<body>

  <header>
    <a href="ProfilePage.jsp" class="back-btn"> Back</a>
     Loan Offers
  </header>

  <div class="container">

    <!-- Car Loans -->
    <h2> Car Loans</h2>
    <div class="card-grid">
      <div class="card">
        <h3>Car Loan - Basic</h3>
        <p>Interest Rate: 8.5% p.a.</p>
        <p>Tenure: Up to 5 years</p>
        <p>EMI: 2,050 - 25,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
      <div class="card">
        <h3>Car Loan - Premium</h3>
        <p>Interest Rate: 7.9% p.a.</p>
        <p>Tenure: Up to 7 years</p>
        <p>EMI: 1,800 - 20,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
    </div>

    <!-- Home Loans -->
    <h2> Home Loans</h2>
    <div class="card-grid">
      <div class="card">
        <h3>Home Loan - Standard</h3>
        <p>Interest Rate: 6.9% p.a.</p>
        <p>Tenure: Up to 20 years</p>
        <p>EMI: 15,000 - 80,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
      <div class="card">
        <h3>Home Loan - Premium</h3>
        <p>Interest Rate: 6.5% p.a.</p>
        <p>Tenure: Up to 25 years</p>
        <p>EMI: 12,000 - 70,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
    </div>

    <!-- Education Loans -->
    <h2> Education Loans</h2>
    <div class="card-grid">
      <div class="card">
        <h3>Education Loan - India</h3>
        <p>Interest Rate: 9.0% p.a.</p>
        <p>Tenure: Up to 7 years</p>
        <p>EMI: 2,500 - 15,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
      <div class="card">
        <h3>Education Loan - Abroad</h3>
        <p>Interest Rate: 10.2% p.a.</p>
        <p>Tenure: Up to 10 years</p>
        <p>EMI: 3,000 - 20,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
    </div>

    <!-- Personal Loans -->
    <h2> Personal Loans</h2>
    <div class="card-grid">
      <div class="card">
        <h3>Personal Loan - Quick</h3>
        <p>Interest Rate: 11.5% p.a.</p>
        <p>Tenure: Up to 5 years</p>
        <p>EMI: 4,000 - 25,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
      <div class="card">
        <h3>Personal Loan - Premium</h3>
        <p>Interest Rate: 10.9% p.a.</p>
        <p>Tenure: Up to 6 years</p>
        <p>EMI: 3,800 - 22,000</p>
        <a href="#" class="btn">Apply Now</a>
      </div>
    </div>

    <!-- Loan Calculator -->
    <div class="calculator">
      <h3> Loan EMI Calculator</h3>
      <input type="number" id="amount" placeholder="Loan Amount ()">
      <input type="number" id="rate" placeholder="Interest Rate (%)">
      <input type="number" id="tenure" placeholder="Tenure (in years)">
      <button class="btn" onclick="calculateEMI()">Calculate EMI</button>
      <div class="result" id="result"></div>
    </div>

  </div>

  <script>
    function calculateEMI() {
      const amount = document.getElementById('amount').value;
      const rate = document.getElementById('rate').value / 100 / 12;
      const tenure = document.getElementById('tenure').value * 12;

      if (!amount || !rate || !tenure) {
        document.getElementById('result').innerText = "? Please enter all details.";
        return;
      }

      const emi = (amount * rate * Math.pow(1 + rate, tenure)) / (Math.pow(1 + rate, tenure) - 1);
      document.getElementById('result').innerText = "Your Monthly EMI: " + emi.toFixed(2);
    }
  </script>

</body>
</html>
