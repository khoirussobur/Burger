# Burger
HTML
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Foody Burger 🍔</title>

    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
      crossorigin="anonymous"
    />
    <link rel="stylesheet" href="css/style.css" />
  </head>
  <body>
    <!-- LOGIN PAGE -->
    <section id="login-section">
      <div class="login-box" id="login-box">
        <div class="logo">
          <img src="Photo_1/burgerNEW.jpg" alt="Logo" class="logo-img" />
          <h1>Foody Burger</h1>
        </div>
        <p>Welcome back! Please login to continue</p>
        <form id="loginForm">
          <input type="text" id="username" placeholder="Username" required />
          <input
            type="password"
            id="password"
            placeholder="Password"
            required
          />
          <button type="submit">Login</button>
        </form>
        <p class="register-text">
          Don't have an account? <a href="#" id="registerLink">Register</a>
        </p>
      </div>

      <!-- REGISTER BOX -->
      <div class="login-box" id="register-box" style="display: none">
        <div class="logo">
          <img
            src="Photo_1/Burger-à-la-Truffe-800x533.jpg
          "
            alt="Logo"
            class="logo-img"
          />
          <h1>Register</h1>
        </div>
        <form id="registerForm">
          <input type="text" id="newUsername" placeholder="Username" required />
          <input
            type="password"
            id="newPassword"
            placeholder="Password"
            required
          />
          <button type="submit">Register</button>
        </form>
        <p class="register-text">
          Already have an account? <a href="#" id="loginLink">Login</a>
        </p>
      </div>
    </section>

    <!-- MAIN CONTENT -->
    <section id="main-content" style="display: none">
      <header>
        <div class="logo">🍔 Foody Burger</div>
        <nav>
          <a href="#home" class="active">Home</a>
          <a href="#menu">Menu</a>
          <a href="#offers">Offers</a>
          <a href="#location">Location</a>
        </nav>
        <div class="right-header">
          <i class="fa-solid fa-cart-shopping" id="cart-icon"></i>
          <span id="cart-count">0</span>
          <button class="logout-btn" onclick="logout()">Logout</button>
        </div>
      </header>

      <!-- HOME -->
      <section class="home" id="home">
        <div class="home-text">
          <h1>Fresh, Juicy & Tasty <span>Burgers</span></h1>
          <p>
            Made with 100% fresh ingredients, melted cheese, and love — just for
            you.
          </p>
          <a href="#menu" class="explore-btn">Explore Menu</a>
        </div>
        <div class="home-img">
          <img src="Photo_1/bruger (1).jpg" alt="Burger" />
        </div>
      </section>

      <!-- MENU -->
      <section class="menu" id="menu">
        <h2>🍟 Our Best Burgers</h2>
        <div class="menu-list" id="menuList"></div>
      </section>

      <!-- OFFERS -->
      <section class="offers" id="offers">
        <h2>🔥 Special Offers 🔥</h2>
        <div class="offer-container">
          <div class="offer-card">
            <img
              src="photo_2/pngtree-delicious-burger-and-fries-combo-ultimate-fast-food-feast-isolated-with-png-image_12958642.png
            "
              alt="Free Fries"
            />
            <h3>Free Fries Combo</h3>
            <p>Order any burger combo and get fries for free!</p>
          </div>
          <div class="offer-card">
            <img
              src="photo_2/drink-buy-1-get-1-design-template-d13a059172bed2de8953da79a5194ffb_screen.jpg
            "
              alt="Drink Offer"
            />
            <h3>Buy 1 Get 1 Drink</h3>
            <p>Double the drink, double the fun.</p>
          </div>
          <div class="offer-card">
            <img
              src="photo_2/Ice-Cream-Cookie-Dessert_EXPS_FT24_33498_EC_070924_9.jpg
            "
              alt="Dessert"
            />
            <h3>Free Dessert</h3>
            <p>Spend over Rp 50.000 and enjoy a sweet surprise 🍰</p>
          </div>
        </div>
      </section>

      <!-- LOCATION -->
      <section class="location" id="location">
        <h2>📍 Find Us in Jakarta Barat</h2>
        <p>Visit our main branch and enjoy your burger fresh from the grill!</p>
        <div class="map-container">
          <iframe
            src="https://www.google.com/maps?q=jakarta%20barat%20burger&output=embed"
            width="100%"
            height="400"
            style="border: 0; border-radius: 15px"
            allowfullscreen=""
            loading="lazy"
          ></iframe>
        </div>
      </section>

      <!-- CART / INVOICE MODAL -->
      <div id="cart-modal" class="modal">
        <div class="modal-content">
          <span class="close-btn" id="close-cart">&times;</span>
          <h2>🛒 Your Cart</h2>
          <div id="cart-items"></div>
          <h3 id="cart-total">Total: Rp 0</h3>
          <button id="checkout-btn" class="confirm-btn">Checkout</button>
        </div>
      </div>
    </section>

    <script src="js/script.js"></script>
  </body>
</html>



CSS 
/* ==== GLOBAL ==== */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

a {
  text-decoration: none;
}

/* ==== LOGIN PAGE ==== */
#login-section {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;

  /* Ini bagian penting */
  background: url("Photo_1/burgerNEW.jpg") center/cover no-repeat;
  position: relative;
}

#login-section::before {
  content: "";
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.55); /* efek gelap di atas gambar */
}

.login-box {
  position: relative;
  z-index: 2;
  background: rgba(255, 255, 255, 0.9);
  padding: 40px;
  border-radius: 20px;
  text-align: center;
  width: 350px;
  box-shadow: 0 5px 25px rgba(0, 0, 0, 0.3);
  animation: fadeIn 0.6s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.logo {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 10px;
  margin-bottom: 15px;
}

.logo-img {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  object-fit: cover;
}

.login-box h1 {
  color: #ff6600;
}

.login-box p {
  margin-bottom: 15px;
  color: #444;
}

.login-box input {
  width: 100%;
  padding: 12px;
  margin-bottom: 15px;
  border-radius: 8px;
  border: 1px solid #ccc;
  outline: none;
}

.login-box button {
  width: 100%;
  padding: 12px;
  border: none;
  border-radius: 8px;
  background: #ff6600;
  color: white;
  font-weight: bold;
  cursor: pointer;
  transition: 0.3s;
}

.login-box button:hover {
  background: #e65c00;
}

.register-text {
  margin-top: 10px;
  font-size: 14px;
}

.register-text a {
  color: #ff6600;
  font-weight: bold;
}

.register-text a:hover {
  text-decoration: underline;
}

/* ==== HEADER ==== */
header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  background: #ff6600;
  color: white;
}

header nav a {
  margin: 0 15px;
  color: white;
  font-weight: bold;
}

header nav a.active {
  text-decoration: underline;
}

.right-header {
  display: flex;
  align-items: center;
  gap: 10px;
}

.logout-btn {
  padding: 6px 12px;
  background: white;
  color: #ff6600;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}

/* ==== HOME ==== */
.home {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 80px;
  background: #fffaf3;
}

.home-text h1 {
  font-size: 40px;
}

.home-text span {
  color: #ff6600;
}

.home-img img {
  width: 400px;
  border-radius: 20px;
}

/* ==== MENU ==== */
.menu {
  padding: 60px 80px;
  text-align: center;
}

.menu-list {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 20px;
  margin-top: 20px;
}

.menu-card {
  background: #fff;
  border-radius: 15px;
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
  padding: 15px;
  width: 220px;
  transition: 0.3s;
}

.menu-card:hover {
  transform: scale(1.05);
}

.menu-card img {
  width: 100%;
  border-radius: 10px;
  height: 140px;
  object-fit: cover;
}

.menu-card h3 {
  margin-top: 10px;
  color: #ff6600;
}

.menu-card button {
  margin-top: 10px;
  padding: 8px 12px;
  border: none;
  background: #ff6600;
  color: white;
  border-radius: 8px;
  cursor: pointer;
}

/* ==== OFFERS & LOCATION ==== */
.offers,
.location {
  padding: 60px 80px;
  text-align: center;
}

.offer-container {
  display: flex;
  justify-content: center;
  gap: 20px;
  flex-wrap: wrap;
  margin-top: 20px;
}

.offer-card {
  background: white;
  border-radius: 15px;
  width: 250px;
  box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
  overflow: hidden;
}

.offer-card img {
  width: 100%;
  height: 160px;
  object-fit: cover;
}

/* ==== CART MODAL ==== */
.modal {
  display: none;
  position: fixed;
  justify-content: center;
  align-items: center;
  background: rgba(0, 0, 0, 0.6);
  inset: 0;
}

.modal-content {
  background: white;
  padding: 20px;
  border-radius: 15px;
  width: 400px;
  max-height: 80vh;
  overflow-y: auto;
}

.close-btn {
  float: right;
  cursor: pointer;
}

.cart-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin: 10px 0;
}

.remove-btn {
  background: red;
  color: white;
  border: none;
  border-radius: 5px;
  padding: 5px 10px;
  cursor: pointer;
}

.confirm-btn {
  margin-top: 15px;
  background: #ff6600;
  color: white;
  border: none;
  border-radius: 8px;
  padding: 10px 20px;
  cursor: pointer;
}

JS
// === LOGIN & REGISTER SYSTEM ===
const loginSection = document.getElementById("login-section");
const mainContent = document.getElementById("main-content");
const loginBox = document.getElementById("login-box");
const registerBox = document.getElementById("register-box");

document.getElementById("registerLink").onclick = () => {
  loginBox.style.display = "none";
  registerBox.style.display = "block";
};
document.getElementById("loginLink").onclick = () => {
  registerBox.style.display = "none";
  loginBox.style.display = "block";
};

// REGISTER
document.getElementById("registerForm").addEventListener("submit", (e) => {
  e.preventDefault();
  const user = {
    username: document.getElementById("newUsername").value.trim(),
    password: document.getElementById("newPassword").value.trim(),
  };
  if (!user.username || !user.password) return alert("Please fill all fields!");
  localStorage.setItem("foodyUser", JSON.stringify(user));
  alert("🎉 Registration successful! Please login.");
  registerBox.style.display = "none";
  loginBox.style.display = "block";
});

// LOGIN
document.getElementById("loginForm").addEventListener("submit", (e) => {
  e.preventDefault();
  const username = document.getElementById("username").value.trim();
  const password = document.getElementById("password").value.trim();
  const savedUser = JSON.parse(localStorage.getItem("foodyUser"));
  if (
    savedUser &&
    username === savedUser.username &&
    password === savedUser.password
  ) {
    alert("✅ Login successful!");
    loginSection.style.display = "none";
    mainContent.style.display = "block";
  } else {
    alert("❌ Invalid credentials!");
  }
});

function logout() {
  mainContent.style.display = "none";
  loginSection.style.display = "flex";
}

// === MENU BURGER ===
const menuData = [
  {
    name: "Classic Beef Burger",
    price: 30000,
    img: "photo_2/ClassicBeefBurger.jpg",
  },
  { name: "Cheese Lava Burger", price: 35000, img: "Photo_2/ChessLava.jpg" },
  {
    name: "Chicken Crunch Burger",
    price: 28000,
    img: "Photo_2/ChickenCrunchBurger.jpg",
  },
  {
    name: "Double Trouble Burger",
    price: 45000,
    img: "Photo_2/DoubleTroubleBurger.jpg",
  },
  {
    name: "Vegan Delight Burger",
    price: 33000,
    img: "Photo_2/VeganBurger.jpg",
  },
];

const menuList = document.getElementById("menuList");
menuList.innerHTML = menuData
  .map(
    (item, i) => `
  <div class="menu-card">
    <img src="${item.img}" alt="${item.name}">
    <h3>${item.name}</h3>
    <p>Rp ${item.price.toLocaleString()}</p>
    <button class="order-btn" onclick="addToCart(${i})">Add to Cart</button>
  </div>`
  )
  .join("");

// === CART SYSTEM ===
let cart = [];
const cartCount = document.getElementById("cart-count");
const cartModal = document.getElementById("cart-modal");
const cartItems = document.getElementById("cart-items");
const cartTotal = document.getElementById("cart-total");
const cartIcon = document.getElementById("cart-icon");
const closeCart = document.getElementById("close-cart");

cartIcon.addEventListener("click", () => {
  renderCart();
  cartModal.style.display = "flex";
});
closeCart.addEventListener("click", () => (cartModal.style.display = "none"));

function addToCart(index) {
  const item = menuData[index];
  const existing = cart.find((c) => c.name === item.name);
  if (existing) {
    existing.qty++;
  } else {
    cart.push({ ...item, qty: 1 });
  }
  updateCart();
  alert(`🛒 ${item.name} added to cart!`);
}

function removeFromCart(index) {
  if (confirm("Remove this item from cart?")) {
    cart.splice(index, 1);
    updateCart();
  }
}

function renderCart() {
  if (cart.length === 0) {
    cartItems.innerHTML = "<p>Your cart is empty.</p>";
    cartTotal.textContent = "Total: Rp 0";
    return;
  }
  cartItems.innerHTML = cart
    .map(
      (item, i) => `
    <div class="cart-item">
      <span>${item.name} (x${item.qty})</span>
      <span>Rp ${(item.price * item.qty).toLocaleString()}</span>
      <button class="remove-btn" onclick="removeFromCart(${i})">Cancel</button>
    </div>`
    )
    .join("");

  const total = cart.reduce((sum, item) => sum + item.price * item.qty, 0);
  cartTotal.textContent = `Total: Rp ${total.toLocaleString()}`;
}

function updateCart() {
  const count = cart.reduce((sum, item) => sum + item.qty, 0);
  cartCount.textContent = count;
  renderCart();
}

document.getElementById("checkout-btn").addEventListener("click", () => {
  if (cart.length === 0) return alert("Your cart is empty!");
  const total = cart.reduce((sum, item) => sum + item.price * item.qty, 0);
  alert(`🧾 Checkout successful!\nTotal payment: Rp ${total.toLocaleString()}`);
  cart = [];
  updateCart();
  cartModal.style.display = "none";
});
