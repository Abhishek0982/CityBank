
<%@page import="java.sql.*"%>
<%@page import="java.util.Random"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>CITY BANK - Dashboard</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Poppins', sans-serif;
            }
            body {
                background: #f5f7fa;
                color: #333;
                min-height: 100vh;
            }
            header {
                background: #0077ff;
                color: #fff;
                padding: 15px 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            header h1 {
                font-size: 24px;
                font-weight: 700;
            }
            .container {
                display: flex;
                min-height: calc(100vh - 60px);
            }
            nav {
                width: 220px;
                background: #fff;
                border-right: 1px solid #ddd;
                padding: 20px;
            }
            nav h2 {
                font-size: 18px;
                color: #0077ff;
                margin-bottom: 15px;
            }
            nav ul {
                list-style: none;
            }
            nav ul li {
                margin-bottom: 12px;
            }
            nav ul li a {
                text-decoration: none;
                color: #333;
                font-weight: 500;
                transition: 0.2s;
                cursor: pointer;
            }
            nav ul li a:hover {
                color: #0077ff;
            }
            main {
                flex: 1;
                padding: 25px;
            }
            .profile-section {
                display: flex;
                align-items: center;
                gap: 20px;
                margin-bottom: 25px;
            }
            .profile-section img {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                object-fit: cover;
                border: 4px solid #0077ff;
            }
            .profile-info h2 {
                font-size: 22px;
                margin-bottom: 5px;
            }
            .profile-info p {
                color: #666;
                font-size: 14px;
            }
            .account-card {
                background: #fff;
                padding: 20px;
                border-radius: 15px;
                box-shadow: 0 5px 15px rgba(0,0,0,0.05);
                margin-bottom: 20px;
            }
            .account-card h3 {
                font-size: 18px;
                color: #0077ff;
                margin-bottom: 10px;
            }
            .account-card .info-row {
                display: flex;
                justify-content: space-between;
                padding: 8px 0;
                border-bottom: 1px solid #eee;
                font-size: 15px;
            }
            .account-card .info-row:last-child {
                border-bottom: none;
            }
            .balance-highlight {
                font-size: 20px;
                font-weight: 700;
                color: #0077ff;
            }
            .additional-info {
                max-height: 150px;
                overflow-y: auto;
                margin-top: 10px;
                border-top: 1px solid #eee;
                padding-top: 10px;
            }
            .actions {
                display: flex;
                gap: 12px;
                margin-top: 15px;
                flex-wrap: wrap;
            }
            .btn {
                padding: 10px 15px;
                border: none;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: 0.3s;
            }
            .btn-primary {
                background: #0077ff;
                color: #fff;
            }
            .btn-primary:hover {
                background: #005fcc;
            }
            .btn-danger {
                background: #e74c3c;
                color: #fff;
            }
            .btn-danger:hover {
                background: #c0392b;
            }
            .transactions {
                background: #fff;
                padding: 20px;
                border-radius: 15px;
                box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            }
            .transactions h3 {
                color: #0077ff;
                margin-bottom: 15px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            table th, table td {
                padding: 10px;
                text-align: left;
                border-bottom: 1px solid #eee;
                font-size: 14px;
            }
            table th {
                color: #0077ff;
            }
            .status-completed {
                color: green;
                font-weight: 600;
            }
            .status-pending {
                color: orange;
                font-weight: 600;
            }
            .status-failed {
                color: red;
                font-weight: 600;
            }

            /* Modals */
            .modal {
                display: none;
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                background: rgba(0,0,0,0.5);
                justify-content: center;
                align-items: center;
            }
            .modal-content {
                background: #fff;
                padding: 20px;
                border-radius: 12px;
                width: 350px;
                max-width: 90%;
                box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            }
            .modal-content h3 {
                margin-bottom: 15px;
                color: #0077ff;
            }
            .modal-content label {
                display: block;
                margin-bottom: 5px;
                font-size: 14px;
            }
            .modal-content input {
                width: 100%;
                padding: 8px;
                margin-bottom: 12px;
                border: 1px solid #ddd;
                border-radius: 6px;
            }
            .close-btn {
                background: #e74c3c;
                color: #fff;
                border: none;
                padding: 6px 12px;
                border-radius: 6px;
                cursor: pointer;
                float: right;
            }

            /* Transaction Slider */
            .transaction-slider {
                position: fixed;
                top: 0;
                right: -450px;
                width: 450px;
                height: 100%;
                background: linear-gradient(135deg, #f0f4ff, #ffffff);
                box-shadow: -4px 0 12px rgba(0,0,0,0.3);
                transition: right 0.4s ease;
                padding: 25px;
                z-index: 1000;
                overflow-y: auto;
                border-left: 4px solid #0077ff;
            }
            .transaction-slider.active {
                right: 0;
            }
            .slider-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 2px solid #ddd;
                padding-bottom: 12px;
                margin-bottom: 18px;
            }
            .slider-header h2 {
                color: #0077ff;
                font-size: 22px;
                font-weight: bold;
            }
            .close-slider {
                font-size: 28px;
                font-weight: bold;
                cursor: pointer;
                color: #666;
            }
            .close-slider:hover {
                color: #d9534f;
            }
            .transaction-slider label {
                display: block;
                margin-top: 14px;
                font-weight: bold;
                color: #333;
            }
            .transaction-slider input {
                width: 100%;
                padding: 10px;
                margin-top: 6px;
                border: 1px solid #ccc;
                border-radius: 8px;
                background: #fff;
                box-shadow: inset 0 1px 3px rgba(0,0,0,0.1);
                font-size: 15px;
            }
            .transaction-slider .otp-boxes {
                display: flex;
                gap: 12px;
                margin-top: 8px;
            }
            .transaction-slider .otp-boxes input {
                width: 60px;
                height: 55px;
                text-align: center;
                font-size: 22px;
                font-weight: bold;
                border: 2px solid #0077ff;
                border-radius: 10px;
                box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            }
            .transaction-slider .submit-btn {
                margin-top: 25px;
                width: 100%;
                padding: 14px;
                background: #0077ff;
                color: white;
                font-size: 16px;
                font-weight: bold;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                transition: background 0.3s;
            }
            .transaction-slider .submit-btn:hover {
                background: #005fcc;
            }

            @media (max-width: 768px) {
                .container {
                    flex-direction: column;
                }
                nav {
                    width: 100%;
                    border-right: none;
                    border-bottom: 1px solid #ddd;
                }
                main {
                    padding: 15px;
                }
                .profile-section {
                    flex-direction: column;
                    align-items: center;
                }
                .profile-section img {
                    margin-bottom: 10px;
                }
                .transaction-slider {
                    width: 100%;
                }
            }
            .notification {
                display: none;
                position: fixed;
                top: 20px;
                left: 50%;
                transform: translateX(-50%);
                background: green;
                color: white;
                padding: 14px 20px;
                border-radius: 8px;
                font-weight: 600;
                box-shadow: 0 4px 12px rgba(0,0,0,0.2);
                z-index: 9999;
            }
            .notification.success {
                background: #28a745;
            }  /* green */
            .notification.error {
                background: #dc3545;
            }    /* red */
            .notification.show {
                display: block;
                animation: fadein 0.5s, fadeout 0.5s 4s;
            }

        </style>
    </head>
    <body>
        <header>
            <h1>I-Tech BANK</h1>
            <form action="Logout" method="post">
                <button type="submit"  class="btn btn-danger">Logout</button></form>
        </header>
        <div id="notification" class="notification"></div>


        <div class="container">
            <nav>
                <h2>Menu</h2>
                <ul>
                    <li><a href="#">Cards</a></li>
                    <li><a href="LoginPage1.jsp">Loans</a></li>
                    <li><a href="#">Profile</a></li>
                    <li><a href="#">Settings</a></li>
                </ul>
            </nav>

            <main>
                <div class="profile-section">
                    <img src="https://media.istockphoto.com/vectors/blue-male-profile-picture-silhouette-profile-avatar-icon-symbol-vector-id1073690716?k=20&m=1073690716&s=170667a&w=0&h=9PVdEDFXurqdwkdm2nYqpEKjRO6vapP7Cv0mV92VIYc=" alt="Profile Picture">
                    <div class="profile-info">
                        <h2><%= session.getAttribute("name")%></h2>
                        <p>Welcome back! Your CITY BANK dashboard.</p>
                    </div>
                </div>

                <%
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bank", "root", "");
                    PreparedStatement ps = con.prepareStatement("select * from data where Account = ? ");
                    ps.setString(1, (String) session.getAttribute("acc"));
                    ResultSet rs = ps.executeQuery();

                    PreparedStatement ps5 = con.prepareStatement("select * from history where Account = ? ");
                    ps5.setString(1, (String) session.getAttribute("acc"));
                    ResultSet rs5 = ps5.executeQuery();

                    if (rs.next()) {%>
                <div class="account-card">
                    <h3>Account Details</h3>
                    <div class="info-row"><span>Account Number</span><span><%= rs.getString("Account")%></span></div>
                    <div class="info-row"><span>Balance</span><span class="balance-highlight" id="balanceAmount"> <%= rs.getString("Balance")%>  &#8377; </span></div>
                    <% if (rs5.next()) {%>
                    <div class="additional-info">
                        <div class="info-row"><span>Email</span><span><%= rs5.getString("Gmail")%></span></div>
                        <div class="info-row"><span>Date of Birth</span><span><%= rs5.getString("DOB")%></span></div>
                        <div class="info-row"><span>Phone Number</span><span><%= rs5.getString("Phone")%></span></div>
                        <div class="info-row"><span>Account Type</span><span>Savings</span></div>
                        <div class="info-row"><span>Branch</span><span>I-Tech Computer Education, Vasai</span></div>
                    </div><% } else { %>
                    <div class="additional-info">
                        <div class="info-row"><span>Email</span><span>Example@gmail.com</span></div>
                        <div class="info-row"><span>Date of Birth</span><span>00/00/0000</span></div>
                        <div class="info-row"><span>Phone Number</span><span>0000000000</span></div>
                        <div class="info-row"><span>Account Type</span><span>Savings</span></div>
                        <div class="info-row"><span>Branch</span><span>I-Tech Computer Education, Vasai</span></div>
                    </div><%}%>

                    <div class="actions">
                        <button class="btn btn-primary" id="transferMoneyBtn">Transfer Money</button>
                        <button class="btn btn-primary" onclick="openModal('UpdateProfile')">Complete Profile</button>
                    </div>
                </div>
                <%} else {
                        response.sendRedirect("index.html");
                    }
                %>
                <%
                    String msg = (String) session.getAttribute("message");
                    String msgType = (String) session.getAttribute("msgType");

                    System.out.println(msg);
                    System.out.println(msgType);
                    if (msg != null) {
                %>
                <script>
                    const notification = document.getElementById("notification");
                    notification.className = "notification <%= msgType%>";
                    notification.innerText = "<%= msg%>";
                    notification.classList.add("show");
                    setTimeout(() => {
                        notification.classList.remove("show");
                    }, 2000);
                </script>
                <%
                        session.removeAttribute("message");
                        session.removeAttribute("msgType");

                    }
                %>
                <div class="transactions">
                    <h3>Recent Transactions</h3>
                    <table>
                        <thead>
                            <tr><th>Date</th><th>Type</th><th>Amount</th><th>Status</th></tr>
                        </thead>
                        <tbody> 
                            <%
                                PreparedStatement ps3 = con.prepareStatement(
                                        "SELECT * FROM History1 WHERE Account=? ORDER BY TxnDate DESC LIMIT 3");
                                ps3.setString(1, (String) session.getAttribute("acc"));
//                ps3.setInt(1, (Integer)session.getAttribute("RecAccount"));
                                ResultSet rsTxn = ps3.executeQuery();

                                while (rsTxn.next()) {%>

                            <tr><th><%= rsTxn.getString("TxnDate")%></th><th><%= rsTxn.getString("Type")%></th><th><%= rsTxn.getString("Amount")%> &#8377; </th><th>Success</th></tr>

                            <%}
                            %>
                        </tbody>
                    </table>-
                </div>
            </main>
        </div>

        <!-- Update Profile Modal -->
        <div class="modal" id="UpdateProfile">
            <div class="modal-content">
                <form action="UpdateProfile" method="post">
                    <button class="close-btn" type="button" onclick="closeModal('UpdateProfile')">X</button>
                    <h3>Complete Profile</h3>

                    <!-- Account Number (readonly) -->
                    <label>Account Number</label>
                    <input type="text" name="Account" value="<%= session.getAttribute("acc")%>" readonly>

                    <!-- Email -->
                    <label>Email</label>
                    <input type="text" name="Gmail" placeholder="Enter new email" required   >

                    <!-- Date of Birth -->
                    <label>Date of Birth</label>
                    <input type="date" name="DOB" required>

                    <!-- Phone -->
                    <label>Phone Number</label>
                    <input type="text" name="Phone" placeholder="Enter phone number" pattern="[0-9]{10}" required>

                    <button type="submit" class="btn btn-primary">Save Changes</button>
                </form>
            </div>
        </div>
        <div class="transaction-slider" id="transactionSlider">
            <div class="slider-header">
                <h2>New Transaction</h2>
                <span class="close-slider" id="closeSlider">&times;</span>
            </div>
            <form action="Transaction" method="post" class="transaction-form" onsubmit="Varify(event)" >
                <label>Your Account Number</label>
                <input type="text" name="SedAccount" value="<%= session.getAttribute("acc")%>" placeholder="Enter your account number" readonly>

                <label>Amount</label>
                <input type="number" name="Amount" placeholder="Enter amount &#8377;" required>

                <label>OTP</label>
                <!-- 4 small OTP input boxes -->
                <div class="otp-boxes" style="display:flex; gap:8px; margin-bottom:10px;">
                    <input type="text" name="otp" id="otp1" maxlength="1"required>
                    <input type="text" name="otp" id="otp2" maxlength="1"required>
                    <input type="text" name="otp" id="otp3" maxlength="1"required>
                    <input type="text" name="otp" id="otp4" maxlength="1"required>
                </div>
                <!-- Generate OTP Section -->
                <div style="display:flex; gap:10px; align-items:center; margin-bottom:15px;">
                    <input type="text" id="otpBox" name="Otp" readonly 
                           style="flex:1; padding:10px; border-radius:6px; border:1px solid #ccc; font-size:16px; font-weight:bold; text-align:center;" required>
                    <button  type="button" id="generateOtpBtn" onclick="generateRandom()"
                             style="padding:10px 20px; background:#2a5298; color:white; border:none; border-radius:6px; cursor:pointer;">
                        Generate OTP
                    </button>
                </div>

                <label>Receiver Account Number</label>
                <input type="text" name="RecAccount" placeholder="Enter receiver account number" required>

                <label>Receiver Name (Optional)</label>
                <input type="text" placeholder="Enter receiver name">

                <button type="submit" class="submit-btn">Send</button>
            </form>
        </div>
        <script>
            function openModal(id) {
                document.getElementById(id).style.display = 'flex';
            }
            function closeModal(id) {
                document.getElementById(id).style.display = 'none';
            }
//            OTP code
            let random = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
            let captcha = "";
            let otpTimer;
            function generateRandom() {
                captcha = "";
                for (var i = 0; i < 4; i++) {
                    captcha += random[Math.floor(Math.random() * 9)];
                }

                document.getElementById("otp1").value = captcha.charAt(0);
                document.getElementById("otp2").value = captcha.charAt(1);
                document.getElementById("otp3").value = captcha.charAt(2);
                document.getElementById("otp4").value = captcha.charAt(3);
                document.querySelector('#otpBox').value = captcha;

                const btn = document.getElementById("generateOtpBtn");
                let timeLeft = 30;
                btn.disabled = true;
                btn.innerText = `Wait 30s`;

                otpTimer = setInterval(() => {
                    timeLeft--;
                    btn.innerText = `Wait 30S`;

                    if (timeLeft <= 0) {
                        clearInterval(otpTimer);
                        btn.disabled = false;
                        btn.innerText = "Generate OTP";
                    }
                }, 1000);
            }
            function Varify(event) {
                let N1 = document.getElementById("otp1").value;
                let N2 = document.getElementById("otp2").value;
                let N3 = document.getElementById("otp3").value;
                let N4 = document.getElementById("otp4").value;
                let OTP = N1 + N2 + N3 + N4;

                if (OTP !== captcha) {
                    alert("Invalid Captcha");
                    event.preventDefault();  // stop form submission
                    return false;
                } else {

                    return true;
                }
            }
// Transaction Slider Open/Close
            const transferMoneyBtn = document.getElementById("transferMoneyBtn");
            const transactionSlider = document.getElementById("transactionSlider");
            const closeSlider = document.getElementById("closeSlider");

            transferMoneyBtn.addEventListener("click", () => {
                
                
                transactionSlider.classList.add("active"); // open slider
            });

            closeSlider.addEventListener("click", () => {
                transactionSlider.classList.remove("active"); // close slider
            });
        </script>
    </body>
</html>
