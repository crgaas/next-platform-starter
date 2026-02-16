<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ABARITE - Marketplace Profesional</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>
:root{
  --primary:#0f172a;
  --primary-light:#1e293b;
  --accent:#ff6600;
  --accent-hover:#ff4500;
  --blue:#2563eb;
  --bg:#f8fafc;
  --card:#ffffff;
  --text:#111827;
  --muted:#6b7280;
  --radius:14px;
  --shadow:0 8px 25px rgba(0,0,0,0.06);
  --transition:all 0.3s ease;
}
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Inter',sans-serif;background:var(--bg);color:var(--text);line-height:1.6;}
a{text-decoration:none;color:inherit;cursor:pointer;}
img{width:100%;display:block;border-radius:8px;}
.container{width:92%;max-width:1400px;margin:auto;}
h1,h2,h3,h4{font-weight:700;}
header{background:linear-gradient(90deg,var(--primary),var(--primary-light));color:white;padding:18px 0;position:sticky;top:0;z-index:1000;box-shadow:0 4px 15px rgba(0,0,0,0.15);}
.header-flex{display:flex;align-items:center;justify-content:space-between;}
.logo{font-size:22px;font-weight:800;letter-spacing:2px;cursor:pointer;}
.nav a{margin-left:30px;font-weight:500;position:relative;transition:var(--transition);}
.nav a:after{content:"";position:absolute;width:0%;height:2px;bottom:-4px;left:0;background:var(--accent);transition:0.3s;}
.nav a:hover:after{width:100%;}
.sidebar{position:fixed;left:-300px;top:0;width:280px;height:100%;background:white;padding:30px 20px;box-shadow:2px 0 30px rgba(0,0,0,0.1);transition:var(--transition);overflow-y:auto;z-index:2000;}
.sidebar.active{left:0;}
.sidebar h3{margin-bottom:20px;display:flex;justify-content:space-between;align-items:center;}
.sidebar-close{cursor:pointer;font-size:18px;color:var(--accent);}
.category-title{font-weight:600;margin:20px 0 8px;}
.subcategory{padding-left:15px;font-size:14px;color:var(--blue);margin-bottom:8px;cursor:pointer;transition:0.2s;}
.subcategory:hover{color:var(--accent);}
.page{display:none;padding:80px 0;}
.page.active{display:block;}
.hero{background:url("https://source.unsplash.com/1600x800/?warehouse,technology") center/cover;padding:160px 20px;text-align:center;color:white;position:relative;}
.hero:before{content:"";position:absolute;inset:0;background:rgba(15,23,42,0.65);}
.hero-content{position:relative;z-index:2;}
.hero h1{font-size:48px;margin-bottom:20px;}
.hero p{font-size:20px;margin-bottom:35px;color:#e2e8f0;}
.btn{padding:14px 28px;border-radius:50px;border:none;font-weight:600;cursor:pointer;transition:var(--transition);}
.btn-primary{background:var(--accent);color:white;}
.btn-primary:hover{background:var(--accent-hover);transform:translateY(-2px);box-shadow:0 6px 18px rgba(0,0,0,0.15);}
.card{background:var(--card);padding:30px;border-radius:var(--radius);box-shadow:var(--shadow);transition:var(--transition);}
.card:hover{transform:translateY(-5px);}
.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:30px;margin-top:60px;text-align:center;}
.stat-number{font-size:32px;font-weight:800;color:var(--blue);margin-bottom:8px;}
.products, .services-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:30px;}
.product-card, .service-card{background:white;border-radius:var(--radius);overflow:hidden;box-shadow:var(--shadow);transition:var(--transition);display:flex;flex-direction:column;}
.product-card:hover, .service-card:hover{transform:translateY(-6px);}
.product-card img, .service-card img{height:220px;object-fit:cover;}
.product-content, .service-content{padding:20px;flex:1;display:flex;flex-direction:column;}
.product-content h4, .service-content h4{color:var(--blue);margin-bottom:10px;cursor:pointer;}
.price{font-weight:700;margin-bottom:15px;}
.product-detail{display:grid;grid-template-columns:1fr 1fr;gap:60px;align-items:center;}
.blog-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:30px;}
.blog-card{background:white;border-radius:var(--radius);overflow:hidden;box-shadow:var(--shadow);transition:var(--transition);cursor:pointer;}
.blog-card:hover{transform:translateY(-5px);}
.blog-card img{height:220px;object-fit:cover;}
.blog-card div{padding:20px;}
footer{background:var(--primary);color:#cbd5e1;padding:50px 0;margin-top:100px;}
footer h4{color:white;margin-bottom:15px;}
.footer-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:30px;}
.search-bar{margin:20px 0;display:flex;gap:10px;}
.search-bar input{flex:1;padding:12px;border-radius:6px;border:1px solid #ccc;}
.search-bar button{padding:12px 20px;border:none;background:var(--accent);color:white;border-radius:6px;cursor:pointer;}
.upload-container{display:flex;flex-direction:column;gap:15px;margin-top:15px;}
.upload-container input[type="file"]{padding:10px;border-radius:8px;border:1px solid #ccc;}
.upload-preview img{width:100%;max-height:250px;object-fit:cover;border-radius:8px;border:1px solid #ccc;}

/* ===== DROPDOWN MI CUENTA ===== */
.user-dropdown{
  position:relative;
  display:inline-block;
  margin-left:30px;
}
.user-btn{
  background:transparent;
  border:none;
  color:white;
  font-weight:500;
  cursor:pointer;
  font-size:15px;
}
.user-menu{
  display:none;
  position:absolute;
  right:0;
  top:35px;
  background:white;
  color:var(--text);
  min-width:180px;
  border-radius:10px;
  box-shadow:0 8px 25px rgba(0,0,0,0.15);
  overflow:hidden;
  z-index:3000;
}
.user-menu a{
  display:block;
  padding:12px 15px;
  cursor:pointer;
  color:var(--text);
}
.user-menu a:hover{
  background:var(--bg);
}

@media(max-width:900px){
  .product-detail{grid-template-columns:1fr;}
  .hero h1{font-size:32px;}
}
</style>
</head>
<body>
<header>
<div class="container header-flex">
  <div style="display:flex;align-items:center;gap:20px;width:100%">
    <div style="font-size:24px;cursor:pointer" onclick="toggleSidebar()">☰</div>
    <div class="logo" onclick="showPage('home')">ABARITE</div>
    <div class="search-bar" style="margin:0 0 0 20px;max-width:400px;">
      <input type="text" placeholder="Buscar productos..." id="searchInput">
      <button onclick="searchProducts()">🔍</button>
    </div>
  </div>
  <div class="nav" style="display:flex;align-items:center;gap:15px;">
    <a onclick="showPage('tienda')">Tienda</a>
    <a onclick="showPage('blog')">Blog</a>
    <a onclick="showPage('vender')">Vender</a>
    <a onclick="showPage('servicios')">Ofrecer Servicios</a>
    <a onclick="showPage('buscarServicios')">Buscar Servicios</a>
    <a onclick="showPage('ayuda')">Ayuda</a>
    <a onclick="showPage('contacto')">Contacto</a>

    <!-- DROPDOWN MI CUENTA -->
    <div class="user-dropdown">
      <button class="user-btn">Mi Cuenta ⬇</button>
      <div class="user-menu">
        <a onclick="showPage('login')">Iniciar Sesión</a>
        <a onclick="showPage('pedidos')">Ver Pedidos</a>
        <a onclick="cerrarSesion()">Cerrar Sesión</a>
      </div>
    </div>
  </div>
</div>
</header>

<div class="sidebar" id="sidebar">
  <h3>🛍️ Categorías <span class="sidebar-close" onclick="toggleSidebar()">❌</span></h3>
  <div id="categories"></div>
</div>

<!-- PÁGINAS PRINCIPALES -->
<div id="home" class="page active">
  <section class="hero">
    <div class="hero-content">
      <h1>Marketplace Profesional</h1>
      <p>Envíos 24-48h • Pagos seguros • Soporte 24/7</p>
      <button class="btn btn-primary" onclick="showPage('tienda')">Explorar tienda</button>
    </div>
  </section>
</div>

<div id="tienda" class="page">
  <div class="container">
    <h2 style="margin-bottom:40px">Tienda</h2>
    <div class="products" id="productList"></div>
  </div>
</div>

<!-- LOGIN Y PEDIDOS PÁGINAS VACÍAS -->
<div id="login" class="page"><div class="container"><h2>Login</h2><p>Página de inicio de sesión</p></div></div>
<div id="pedidos" class="page"><div class="container"><h2>Pedidos</h2><p>Ver pedidos aquí</p></div></div>

<script>
const categoriesData={
  "Electrónica 🖥️":["Smartphones 📱","Ordenadores 💻","Audio 🎧","Cámaras 📷"],
  "Hogar 🏠":["Cocina 🍳","Decoración 🖼️","Muebles 🛋️","Iluminación 💡"],
  "Moda 👗":["Ropa 👕","Calzado 👟","Accesorios 👜","Joyas 💍"],
  "Deporte 🏀":["Fitness 🏋️","Ciclismo 🚴","Natación 🏊","Running 🏃"]
};
const fallbackImage = "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=600&q=80";
const imageMap = {
  "Smartphones 📱": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=600&q=80",
  "Ordenadores 💻": "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=600&q=80",
  "Audio 🎧": "https://images.unsplash.com/photo-1518444028785-8d3b5b6d7f65?auto=format&fit=crop&w=600&q=80",
  "Cámaras 📷": "https://images.unsplash.com/photo-1519183071298-a2962eadc1b6?auto=format&fit=crop&w=600&q=80"
};

// Carga categorías y subcategorías
function loadCategories(){
  const c=document.getElementById("categories");c.innerHTML="";
  for(let cat in categoriesData){
    let title=document.createElement("div");
    title.className="category-title";
    title.innerText=cat;
    c.appendChild(title);
    categoriesData[cat].forEach(sub=>{
      let s=document.createElement("div");
      s.className="subcategory";
      s.innerText=sub;
      s.onclick=()=>filterCategory(cat,sub);
      c.appendChild(s);
    });
  }
}

// Productos dummy
const products=[];
let id=1;
for(let cat in categoriesData){
  categoriesData[cat].forEach(sub=>{
    for(let i=1;i<=3;i++){
      products.push({
        id:id++, title:`${sub} Premium ${i}`, category:cat, price:Math.floor(Math.random()*400)+50,
        img: imageMap[sub] || fallbackImage, desc:"Producto profesional con garantía incluida y envío 24-48h."
      });
    }
  });
}

// Carga productos
function loadProducts(list=products){
  const grid=document.getElementById("productList");grid.innerHTML="";
  list.forEach(p=>{
    grid.innerHTML+=`<div class="product-card">
      <img src="${p.img}" onerror="this.src='${fallbackImage}'">
      <div class="product-content">
        <h4 onclick="viewProduct(${p.id})">${p.title}</h4>
        <div class="price">${p.price}€</div>
        <button class="btn btn-primary" onclick="viewProduct(${p.id})">Ver producto</button>
      </div>
    </div>`;
  });
}

// Filtrar por categoría/subcategoría
function filterCategory(cat,sub){
  showPage("tienda");
  loadProducts(products.filter(p=>p.category===cat && p.title.includes(sub)));
}

// Funciones dropdown
const userDropdown = document.querySelector(".user-dropdown");
const userMenu = document.querySelector(".user-menu");
userDropdown.addEventListener("mouseenter", ()=>{ userMenu.style.display="block"; });
userDropdown.addEventListener("mouseleave", ()=>{ userMenu.style.display="none"; });
function cerrarSesion(){ alert("Sesión cerrada ✅"); }

// Navegación
function showPage(id){document.querySelectorAll(".page").forEach(p=>p.classList.remove("active"));document.getElementById(id).classList.add("active");window.scrollTo(0,0);}

// Inicialización
loadCategories();
loadProducts();
</script>
// ===============================
// SECCIONES DINÁMICAS HOME
// ===============================

function loadHomeSections(){

  // Cargar categorías destacadas
  const categoriasContainer = document.getElementById("categoriasHome");
  categoriasContainer.innerHTML="";

  Object.keys(categoriesData).forEach(cat=>{
    categoriasContainer.innerHTML += `
      <div class="product-card" onclick="showPage('tienda')">
        <img src="https://source.unsplash.com/600x400/?${cat}">
        <div class="product-content">
          <h4>${cat}</h4>
          <p>Descubre lo mejor en ${cat}</p>
        </div>
      </div>`;
  });

  // Productos aleatorios
  const productosRandom = [...products].sort(()=>0.5 - Math.random());

  const ofertas = productosRandom.slice(0,4);
  const vendidos = productosRandom.slice(4,8);

  const ofertasContainer = document.getElementById("ofertasHome");
  const vendidosContainer = document.getElementById("masVendidosHome");

  ofertasContainer.innerHTML="";
  vendidosContainer.innerHTML="";

  ofertas.forEach(p=>{
    ofertasContainer.innerHTML += `
      <div class="product-card">
        <img src="${p.img}">
        <div class="product-content">
          <h4 onclick="viewProduct(${p.id})">${p.title}</h4>
          <div class="price">${p.price}€</div>
          <button class="btn btn-primary" onclick="viewProduct(${p.id})">Ver producto</button>
        </div>
      </div>`;
  });

  vendidos.forEach(p=>{
    vendidosContainer.innerHTML += `
      <div class="product-card">
        <img src="${p.img}">
        <div class="product-content">
          <h4 onclick="viewProduct(${p.id})">${p.title}</h4>
          <div class="price">${p.price}€</div>
          <button class="btn btn-primary" onclick="viewProduct(${p.id})">Ver producto</button>
        </div>
      </div>`;
  });

}

loadHomeSections();

<script>
  // ...todo tu JavaScript actual...
</script>

<!-- FOOTER -->
<footer>
  <div class="container footer-grid">
    <!-- Sección Sobre Nosotros -->
    <div>
      <h4>Sobre ABARITE</h4>
      <p>ABARITE es tu marketplace profesional de confianza. Productos y servicios con garantía y soporte 24/7.</p>
    </div>

    <!-- Sección Enlaces -->
    <div>
      <h4>Enlaces</h4>
      <a href="#" onclick="showPage('home')">Inicio</a><br>
      <a href="#" onclick="showPage('tienda')">Tienda</a><br>
      <a href="#" onclick="showPage('blog')">Blog</a><br>
      <a href="#" onclick="showPage('contacto')">Contacto</a>
    </div>

    <!-- Sección Legal -->
    <div>
      <h4>Legal</h4>
      <a href="#">Política de privacidad</a><br>
      <a href="#">Términos y condiciones</a><br>
      <a href="#">Política de cookies</a>
    </div>

    <!-- Sección Redes / Newsletter -->
    <div>
      <h4>Síguenos</h4>
      <a href="#" target="_blank">Facebook</a><br>
      <a href="#" target="_blank">Instagram</a><br>
      <a href="#" target="_blank">LinkedIn</a><br><br>
      <h4>Suscríbete</h4>
      <input type="email" placeholder="Tu email" style="padding:10px;border-radius:6px;border:none;width:80%;margin-bottom:8px;">
      <button class="btn btn-primary" style="padding:10px 20px;">Suscribirse</button>
    </div>
  </div>

  <div style="text-align:center;margin-top:30px;color:#94a3b8;">
    &copy; 2026 ABARITE. Todos los derechos reservados.
  </div>
</footer>

</body>
<div id="home" class="page active">

  <!-- HERO PRINCIPAL -->
  <section class="hero">
    <div class="hero-content">
      <h1>Descubre millones de productos en ABARITE</h1>
      <p>Envíos rápidos • Pagos 100% seguros • Marketplace profesional</p>
      <button class="btn btn-primary" onclick="showPage('tienda')">Comprar ahora</button>
    </div>
  </section>

  <div class="container">

    <!-- CATEGORÍAS DESTACADAS -->
    <h2 style="margin:60px 0 30px;">Explora por Categorías</h2>
    <div class="products" id="categoriasHome"></div>

    <!-- OFERTAS DEL DÍA -->
    <h2 style="margin:80px 0 30px;">🔥 Ofertas del Día</h2>
    <div class="products" id="ofertasHome"></div>

    <!-- BANNER PROMOCIONAL -->
    <div style="margin:80px 0;background:linear-gradient(90deg,#2563eb,#1e40af);color:white;padding:60px;border-radius:20px;text-align:center;">
      <h2 style="font-size:32px;margin-bottom:15px;">Vende en ABARITE</h2>
      <p style="margin-bottom:25px;">Miles de clientes están esperando tus productos.</p>
      <button class="btn btn-primary" onclick="showPage('vender')">Empieza a vender</button>
    </div>

    <!-- MÁS VENDIDOS -->
    <h2 style="margin:60px 0 30px;">⭐ Más Vendidos</h2>
    <div class="products" id="masVendidosHome"></div>

  </div>
</div>

</html>

</body>
</html>
