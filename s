<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Graduation Countdown</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: linear-gradient(135deg, #1e3c72, #2a5298);
      color: white;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;
      text-align: center;
    }
    .card {
      background: rgba(0,0,0,0.3);
      padding: 30px;
      border-radius: 15px;
      box-shadow: 0 0 20px rgba(0,0,0,0.4);
    }
    h1 {
      margin-bottom: 10px;
      font-size: 36px;
    }
    h2 {
      margin-bottom: 20px;
      font-weight: normal;
    }
    .countdown {
      font-size: 28px;
      letter-spacing: 2px;
    }
  </style>
</head>
<body>

  <div class="card">
    <h1>Class of 26 🎓</h1>
    <h2>Safa</h2>
    <p>Graduation Date: July 1, 2026</p>
    <div class="countdown" id="countdown"></div>
  </div>

  <script>
    const graduationDate = new Date("July 1, 2026 00:00:00").getTime();

    setInterval(() => {
      const now = new Date().getTime();
      const distance = graduationDate - now;

      if (distance < 0) {
        document.getElementById("countdown").innerHTML = "Congratulations Graduate! 🎉";
        return;
      }

      const days = Math.floor(distance / (1000 * 60 * 60 * 24));
      const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
      const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
      const seconds = Math.floor((distance % (1000 * 60)) / 1000);

      document.getElementById("countdown").innerHTML =
        `${days} Days : ${hours} Hours : ${minutes} Minutes : ${seconds} Seconds`;
    }, 1000);
  </script>

</body>
</html>
