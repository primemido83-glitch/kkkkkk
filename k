<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>رسالة </title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Pacifico&display=swap');
  body {
    margin: 0;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #ff9a9e 0%, #fad0c4 100%);
    font-family: 'Arial', sans-serif;
    overflow: hidden;
  }

  .message-box {
    background: rgba(255, 255, 255, 0.95);
    padding: 50px;
    border-radius: 30px;
    text-align: center;
    max-width: 600px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.2);
    animation: fadeIn 2s ease-in-out;
    position: relative;
  }

  h1 {
    font-family: 'Pacifico', cursive;
    font-size: 2.5em;
    margin-bottom: 20px;
    color: #ff4b5c;
    animation: bounce 2s infinite;
  }

  p {
    font-size: 1.3em;
    color: #333;
    line-height: 1.6;
  }

  @keyframes fadeIn {
    0% {opacity: 0; transform: translateY(-50px);}
    100% {opacity: 1; transform: translateY(0);}
  }

  @keyframes bounce {
    0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
    40% {transform: translateY(-25px);}
    60% {transform: translateY(-15px);}
  }

  .heart {
    position: absolute;
    width: 20px;
    height: 20px;
    background-color: #ff4b5c;
    transform: rotate(-45deg);
    animation: float 5s linear infinite;
  }
  .heart::before, .heart::after {
    content: '';
    position: absolute;
    width: 20px;
    height: 20px;
    background-color: #ff4b5c;
    border-radius: 50%;
  }
  .heart::before { top: -10px; left: 0; }
  .heart::after { left: 10px; top: 0; }

  @keyframes float {
    0% { transform: translate(0, 0) rotate(-45deg); opacity: 1; }
    100% { transform: translate(calc(50px - 25px), -250px) rotate(-45deg); opacity: 0; }
  }

  /* Background stars */
  .star {
    position: absolute;
    width: 2px;
    height: 2px;
    background: white;
    border-radius: 50%;
    opacity: 0.8;
    animation: twinkle 2s infinite alternate;
  }
  @keyframes twinkle {
    0% { opacity: 0.2; }
    100% { opacity: 1; }
  }
</style>
</head>
<body>
<div class="message-box">
  <h1>متزعليش ي الاءءءءءءء</h1>
  <p>انا عارف اني غلطت وانك لسه زعلانه بس صدقيني انتي غاليه عندي او وفارقه معايا عشان كده مش عايز اخسرك بجد 💌</p>
</div>

<script>
  // Floating hearts
  function createHeart() {
    const heart = document.createElement('div');
    heart.className = 'heart';
    heart.style.left = Math.random() * window.innerWidth + 'px';
    heart.style.animationDuration = 3 + Math.random() * 2 + 's';
    document.body.appendChild(heart);
    setTimeout(() => heart.remove(), 5000);
  }
  setInterval(createHeart, 250);

  // Background stars
  for(let i=0; i<100; i++) {
    const star = document.createElement('div');
    star.className = 'star';
    star.style.top = Math.random() * window.innerHeight + 'px';
    star.style.left = Math.random() * window.innerWidth + 'px';
    star.style.animationDuration = 1 + Math.random() * 2 + 's';
    document.body.appendChild(star);
  }
</script>
</body>
</html>
