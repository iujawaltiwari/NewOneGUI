<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dialer Support</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:linear-gradient(135deg,#003b88,#0056c8);
    min-height:100vh;
    color:#fff;
}

/* Header */

header{
    background:#fff;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 40px;
    box-shadow:0 2px 15px rgba(0,0,0,.1);
}

.logo img{
    height:90px;
}

.visit a{
    color:#0056c8;
    text-decoration:none;
    font-size:24px;
    font-weight:600;
}

/* Hero */

.hero{
    padding:50px 20px;
    text-align:center;
}

.hero h1{
    font-size:64px;
    font-weight:700;
    margin-bottom:10px;
}

.line{
    width:80px;
    height:4px;
    background:#8fd14f;
    margin:20px auto;
    border-radius:10px;
}

.hero p{
    font-size:22px;
    color:#d7e4ff;
}

/* Cards */

.cards{
    display:flex;
    justify-content:center;
    gap:60px;
    margin-top:60px;
    flex-wrap:wrap;
}

.card{
    width:420px;
    background:#fff;
    color:#222;
    border-radius:15px;
    padding:30px;
    box-shadow:0 15px 35px rgba(0,0,0,.25);
    transition:.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.card img{
    width:180px;
    height:auto;
    margin-bottom:20px;
}

.card h2{
    color:#003b88;
    font-size:38px;
    margin-bottom:15px;
}

.small-line{
    width:60px;
    height:4px;
    background:#8fd14f;
    margin:15px auto;
}

.card p{
    color:#555;
    font-size:18px;
    line-height:1.6;
    margin-bottom:25px;
}

.btn{
    display:block;
    background:linear-gradient(135deg,#0066ff,#0046b8);
    color:white;
    text-decoration:none;
    padding:16px;
    border-radius:8px;
    font-size:24px;
    font-weight:600;
}

.btn:hover{
    background:linear-gradient(135deg,#0056d6,#003e9e);
}

/* Footer */

footer{
    text-align:center;
    margin-top:60px;
    padding-bottom:30px;
    font-size:16px;
}

/* Mobile */

@media(max-width:900px){

.hero h1{
    font-size:42px;
}

.card{
    width:95%;
}

.logo img{
    height:70px;
}

}

</style>
</head>

<body>

<header>

    <div class="logo">
        <img src="images/dialersupport-logo.png" alt="Dialer Support">
    </div>

    <div class="visit">
        <a href="https://dialersupport.com">
            Visit Us <i class="fas fa-arrow-up-right-from-square"></i>
        </a>
    </div>

</header>

<section class="hero">

    <h1>Welcome to Dialer Support</h1>

    <div class="line"></div>

    <p>Your Complete Call Center Solution</p>

    <div class="cards">

        <!-- Agent -->

        <div class="card">

            <img src="images/agent.png">

            <h2>Agent Login</h2>

            <div class="small-line"></div>

            <p>
                Access your agent dashboard and start handling calls.
            </p>

            <a href="agent.php" class="btn">
                <i class="fas fa-right-to-bracket"></i>
                LOGIN
            </a>

        </div>

        <!-- Admin -->

        <div class="card">

            <img src="images/admin.png">

            <h2>Administration</h2>

            <div class="small-line"></div>

            <p>
                Access administration dashboard and manage campaigns, users and reports.
            </p>

            <a href="admin.php" class="btn">
                <i class="fas fa-right-to-bracket"></i>
                LOGIN
            </a>

        </div>

    </div>

</section>

<footer>
© <?php echo date('Y'); ?> Dialer Support. All rights reserved.
</footer>

</body>
</html>
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~

