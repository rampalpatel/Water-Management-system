<?php
require_once 'includes/config.php';

// Redirect if already logged in
if (isLoggedIn()) {
    if (isAdmin()) header('Location: admin/dashboard.php');
    else header('Location: user/dashboard.php');
    exit();
}

$error = '';
$success = '';
$msg = $_GET['msg'] ?? '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';
    
    if ($action === 'login') {
        $email = sanitize($_POST['email']);
        $password = $_POST['password'];
        
        $result = mysqli_query($conn, "SELECT * FROM users WHERE email='$email' AND status='active'");
        $user = mysqli_fetch_assoc($result);
        
        if ($user && password_verify($password, $user['password'])) {
            $_SESSION['user_id'] = $user['id'];
            $_SESSION['name'] = $user['name'];
            $_SESSION['email'] = $user['email'];
            $_SESSION['role'] = $user['role'];
            $_SESSION['area'] = $user['area'];
            
            if ($user['role'] === 'admin') header('Location: admin/dashboard.php');
            else header('Location: user/dashboard.php');
            exit();
        } else {
            $error = 'Invalid email or password!';
        }
    }
    
    if ($action === 'register') {
        $name = sanitize($_POST['name']);
        $email = sanitize($_POST['email']);
        $phone = sanitize($_POST['phone']);
        $area = sanitize($_POST['area']);
        $address = sanitize($_POST['address']);
        $password = password_hash($_POST['password'], PASSWORD_DEFAULT);
        
        $check = mysqli_query($conn, "SELECT id FROM users WHERE email='$email'");
        if (mysqli_num_rows($check) > 0) {
            $error = 'Email already registered!';
        } else {
            mysqli_query($conn, "INSERT INTO users (name,email,phone,password,area,address) VALUES ('$name','$email','$phone','$password','$area','$address')");
            $success = 'Registration successful! Please login.';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="hi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Jal Jeewan Mission - Water Management System</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box}
:root{--blue:#0A4DA1;--cyan:#00B4D8;--light:#CAF0F8;--dark:#03045E;--green:#06D6A0;--orange:#F77F00;--red:#E63946}
body{font-family:'Poppins',sans-serif;background:linear-gradient(135deg,#03045E 0%,#0A4DA1 40%,#0077B6 70%,#00B4D8 100%);min-height:100vh;display:flex;flex-direction:column}

/* HEADER */
.header{background:rgba(255,255,255,0.08);backdrop-filter:blur(10px);padding:15px 40px;display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid rgba(255,255,255,0.15)}
.logo{display:flex;align-items:center;gap:12px;color:#fff}
.logo-icon{width:50px;height:50px;background:linear-gradient(135deg,#00B4D8,#06D6A0);border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:24px}
.logo h1{font-size:1.3rem;font-weight:700}
.logo p{font-size:0.75rem;opacity:0.8}

/* HERO */
.hero{flex:1;display:flex;align-items:center;justify-content:center;padding:40px 20px;gap:60px;flex-wrap:wrap}
.hero-text{color:#fff;max-width:500px}
.hero-text .badge{background:rgba(0,180,216,0.3);border:1px solid var(--cyan);color:var(--light);padding:6px 16px;border-radius:20px;font-size:0.8rem;font-weight:500;display:inline-block;margin-bottom:20px}
.hero-text h2{font-size:2.8rem;font-weight:800;line-height:1.2;margin-bottom:15px}
.hero-text h2 span{color:var(--cyan)}
.hero-text p{font-size:1rem;opacity:0.85;line-height:1.7;margin-bottom:30px}
.features-grid{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.feature-card{background:rgba(255,255,255,0.1);border:1px solid rgba(255,255,255,0.15);border-radius:12px;padding:14px;display:flex;align-items:center;gap:10px;color:#fff;transition:all 0.3s}
.feature-card:hover{background:rgba(255,255,255,0.18);transform:translateY(-2px)}
.feature-card i{font-size:1.4rem;color:var(--cyan)}
.feature-card span{font-size:0.85rem;font-weight:500}

/* AUTH CARD */
.auth-card{background:#fff;border-radius:24px;padding:40px;width:100%;max-width:420px;box-shadow:0 30px 80px rgba(0,0,0,0.3)}
.auth-tabs{display:flex;background:#f1f5f9;border-radius:12px;padding:4px;margin-bottom:30px}
.tab-btn{flex:1;padding:10px;border:none;background:transparent;border-radius:10px;font-family:'Poppins',sans-serif;font-weight:600;font-size:0.9rem;cursor:pointer;transition:all 0.3s;color:#64748b}
.tab-btn.active{background:var(--blue);color:#fff;box-shadow:0 4px 12px rgba(10,77,161,0.3)}
.form-group{margin-bottom:18px}
.form-group label{display:block;font-size:0.85rem;font-weight:600;color:#374151;margin-bottom:6px}
.form-group input, .form-group select{width:100%;padding:12px 16px;border:2px solid #e5e7eb;border-radius:10px;font-family:'Poppins',sans-serif;font-size:0.9rem;transition:border-color 0.3s;outline:none}
.form-group input:focus, .form-group select:focus{border-color:var(--blue)}
.btn-primary{width:100%;padding:14px;background:linear-gradient(135deg,var(--blue),var(--cyan));color:#fff;border:none;border-radius:12px;font-family:'Poppins',sans-serif;font-weight:700;font-size:1rem;cursor:pointer;transition:all 0.3s;margin-top:5px}
.btn-primary:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(10,77,161,0.4)}
.alert{padding:12px 16px;border-radius:10px;font-size:0.85rem;margin-bottom:16px;font-weight:500}
.alert-error{background:#fee2e2;color:#dc2626;border:1px solid #fca5a5}
.alert-success{background:#d1fae5;color:#059669;border:1px solid #6ee7b7}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.auth-title{font-size:1.5rem;font-weight:700;color:var(--dark);margin-bottom:5px}
.auth-sub{font-size:0.85rem;color:#6b7280;margin-bottom:25px}
.admin-hint{background:#f0f9ff;border:1px dashed var(--cyan);border-radius:8px;padding:10px;font-size:0.8rem;color:#0369a1;text-align:center;margin-top:15px}
.form-section{display:none}
.form-section.active{display:block}

/* FOOTER */
.footer{background:rgba(0,0,0,0.3);color:rgba(255,255,255,0.7);text-align:center;padding:15px;font-size:0.8rem}

/* WAVES */
.wave-container{position:relative;overflow:hidden;height:60px}
.wave-container svg{position:absolute;bottom:0}

@media(max-width:768px){.hero{gap:30px}.hero-text h2{font-size:2rem}.features-grid{grid-template-columns:1fr}.auth-card{padding:25px}.form-row{grid-template-columns:1fr}}
</style>
</head>
<body>

<div class="header">
    <div class="logo">
        <div class="logo-icon">💧</div>
        <div>
            <h1>Jal Jeewan Mission</h1>
            <p>Water Management System</p>
        </div>
    </div>
    <div style="color:rgba(255,255,255,0.7);font-size:0.85rem;text-align:right">
        <div>🏛️ Government of India</div>
        <div>Jal Shakti Ministry</div>
    </div>
</div>

<div class="hero">
    <div class="hero-text">
        <div class="badge">🌊 Digital Water Management</div>
        <h2>स्मार्ट <span>जल प्रबंधन</span> प्रणाली</h2>
        <p>Report leakages, track water supply, request tankers, and monitor your daily water usage — all in one place. Connecting citizens with Jal Board for faster resolution.</p>
        <div class="features-grid">
            <div class="feature-card"><i class="fas fa-exclamation-triangle"></i><span>Leakage Report</span></div>
            <div class="feature-card"><i class="fas fa-clock"></i><span>Supply Schedule</span></div>
            <div class="feature-card"><i class="fas fa-truck"></i><span>Tanker Request</span></div>
            <div class="feature-card"><i class="fas fa-chart-line"></i><span>Usage Monitor</span></div>
            <div class="feature-card"><i class="fas fa-bell"></i><span>Alerts System</span></div>
            <div class="feature-card"><i class="fas fa-tachometer-alt"></i><span>Admin Dashboard</span></div>
        </div>
    </div>
    
    <div class="auth-card">
        <div class="auth-tabs">
            <button class="tab-btn active" onclick="showTab('login')">Login</button>
            <button class="tab-btn" onclick="showTab('register')">Register</button>
        </div>
        
        <?php if ($error): ?><div class="alert alert-error"><i class="fas fa-times-circle"></i> <?= $error ?></div><?php endif; ?>
        <?php if ($success): ?><div class="alert alert-success"><i class="fas fa-check-circle"></i> <?= $success ?></div><?php endif; ?>
        <?php if ($msg === 'login_required'): ?><div class="alert alert-error">Please login to continue.</div><?php endif; ?>
        
        <!-- LOGIN FORM -->
        <div id="loginSection" class="form-section active">
            <div class="auth-title">Welcome Back! 👋</div>
            <div class="auth-sub">Login to your Jal Jeewan account</div>
            <form method="POST">
                <input type="hidden" name="action" value="login">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="your@email.com" required>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter password" required>
                </div>
                <button type="submit" class="btn-primary">🔐 Login</button>
            </form>
            <div class="admin-hint">
                <strong>Demo Admin:</strong> admin@jaljeewan.gov.in / admin123<br>
                <strong>Demo User:</strong> ramesh@email.com / user123
            </div>
        </div>
        
        <!-- REGISTER FORM -->
        <div id="registerSection" class="form-section">
            <div class="auth-title">Create Account 📝</div>
            <div class="auth-sub">Register as a new citizen</div>
            <form method="POST">
                <input type="hidden" name="action" value="register">
                <div class="form-row">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" placeholder="Your name" required>
                    </div>
                    <div class="form-group">
                        <label>Phone</label>
                        <input type="text" name="phone" placeholder="9876543210" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" placeholder="your@email.com" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Area / Sector</label>
                        <select name="area" required>
                            <option value="">Select Area</option>
                            <option>Sector A</option><option>Sector B</option><option>Sector C</option>
                            <option>Sector D</option><option>Old City</option><option>New Colony</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <input type="password" name="password" placeholder="Min 6 chars" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Full Address</label>
                    <input type="text" name="address" placeholder="House No, Street, Area">
                </div>
                <button type="submit" class="btn-primary">🚀 Create Account</button>
            </form>
        </div>
    </div>
</div>

<div class="footer">
    <p>© 2024 Jal Jeewan Mission — Government of India | Jal Shakti Ministry | Developed for BSc IT Project</p>
</div>

<script>
function showTab(tab) {
    document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
    document.querySelectorAll('.form-section').forEach(s => s.classList.remove('active'));
    document.getElementById(tab + 'Section').classList.add('active');
    event.target.classList.add('active');
}
<?php if ($success): ?>showTab('login');<?php endif; ?>
</script>
</body>
</html>
