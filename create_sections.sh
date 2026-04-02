#!/bin/bash
cd /app/laarva-theme-shopify/sections

# Header mejorado
cat > header.liquid << 'EOF'
<header class="site-header" data-section-id="{{ section.id }}">
  <div class="container">
    <div class="header-grid">
      <div class="header-logo">
        {% if section.settings.logo != blank %}
          <a href="/" class="logo-link">
            <img src="{{ section.settings.logo | img_url: 'x100' }}" alt="{{ shop.name }}" width="{{ settings.logo_width }}" loading="eager">
          </a>
        {% else %}
          <a href="/" class="logo-text">{{ shop.name }}</a>
        {% endif %}
      </div>

      <nav class="header-nav" role="navigation">
        <ul class="nav-menu">
          {% for link in linklists[section.settings.menu].links %}
            <li class="nav-item{% if link.active %} nav-item--active{% endif %}">
              <a href="{{ link.url }}" class="nav-link">{{ link.title }}</a>
            </li>
          {% endfor %}
        </ul>
      </nav>

      <div class="header-actions">
        <a href="/search" class="header-icon" aria-label="{{ 'general.search' | t }}">
          <svg width="20" height="20" fill="none" stroke="currentColor"><circle cx="9" cy="9" r="7" stroke-width="2"/><path d="M14 14l4 4" stroke-width="2" stroke-linecap="round"/></svg>
        </a>
        <a href="/account" class="header-icon" aria-label="Cuenta">
          <svg width="20" height="20" fill="none" stroke="currentColor"><circle cx="10" cy="6" r="4" stroke-width="2"/><path d="M3 18c0-3.866 3.134-7 7-7s7 3.134 7 7" stroke-width="2"/></svg>
        </a>
        <a href="/cart" class="header-icon header-cart" aria-label="{{ 'general.cart' | t }}">
          <svg width="20" height="20" fill="none" stroke="currentColor"><path d="M3 3h3l3 13h10l3-10H9" stroke-width="2" stroke-linecap="round"/><circle cx="9" cy="19" r="1" fill="currentColor"/><circle cx="17" cy="19" r="1" fill="currentColor"/></svg>
          <span class="cart-count">{{ cart.item_count }}</span>
        </a>
        <button class="header-menu-toggle" aria-label="Menu">
          <span class="menu-icon"></span>
        </button>
      </div>
    </div>
  </div>
</header>

{% schema %}
{
  "name": "Header",
  "settings": [
    {"type": "image_picker", "id": "logo", "label": "Logo"},
    {"type": "link_list", "id": "menu", "default": "main-menu", "label": "Menú"}
  ]
}
{% endschema %}
EOF

# Footer mejorado
cat > footer.liquid << 'EOF'
<footer class="site-footer">
  <div class="container">
    <div class="footer-grid">
      <div class="footer-column">
        <h3 class="footer-heading">{{ shop.name }}</h3>
        <p class="footer-text">{{ section.settings.footer_text }}</p>
        {% if settings.social_instagram_link != blank or settings.social_facebook_link != blank %}
          <div class="footer-social">
            {% if settings.social_instagram_link != blank %}
              <a href="{{ settings.social_instagram_link }}" target="_blank" rel="noopener" aria-label="Instagram">
                <svg width="24" height="24" fill="currentColor"><path d="M12 2c2.717 0 3.056.01 4.122.06 1.065.05 1.79.217 2.428.465.66.254 1.216.598 1.772 1.153.509.5.902 1.105 1.153 1.772.247.637.415 1.363.465 2.428.047 1.066.06 1.405.06 4.122 0 2.717-.01 3.056-.06 4.122-.05 1.065-.218 1.79-.465 2.428a4.883 4.883 0 01-1.153 1.772c-.5.509-1.105.902-1.772 1.153-.637.247-1.363.415-2.428.465-1.066.047-1.405.06-4.122.06-2.717 0-3.056-.01-4.122-.06-1.065-.05-1.79-.218-2.428-.465a4.89 4.89 0 01-1.772-1.153 4.904 4.904 0 01-1.153-1.772c-.248-.637-.415-1.363-.465-2.428C2.013 15.056 2 14.717 2 12c0-2.717.01-3.056.06-4.122.05-1.066.217-1.79.465-2.428a4.88 4.88 0 011.153-1.772A4.897 4.897 0 015.45 2.525c.638-.248 1.362-.415 2.428-.465C8.944 2.013 9.283 2 12 2zm0 5a5 5 0 100 10 5 5 0 000-10zm6.5-.25a1.25 1.25 0 10-2.5 0 1.25 1.25 0 002.5 0zM12 9a3 3 0 110 6 3 3 0 010-6z"/></svg>
              </a>
            {% endif %}
            {% if settings.social_facebook_link != blank %}
              <a href="{{ settings.social_facebook_link }}" target="_blank" rel="noopener" aria-label="Facebook">
                <svg width="24" height="24" fill="currentColor"><path d="M9.198 21.5h4v-8.01h3.604l.396-3.98h-4V7.5a1 1 0 011-1h3v-4h-3a5 5 0 00-5 5v2.01h-2l-.396 3.98h2.396v8.01z"/></svg>
              </a>
            {% endif %}
          </div>
        {% endif %}
      </div>

      <div class="footer-column">
        <h4 class="footer-heading">{{ 'layout.footer.shop' | t | default: 'Tienda' }}</h4>
        <ul class="footer-menu">
          <li><a href="/collections/all">Productos</a></li>
          <li><a href="/pages/sobre-nosotros">Sobre Nosotros</a></li>
          <li><a href="/pages/contacto">Contacto</a></li>
        </ul>
      </div>

      <div class="footer-column">
        <h4 class="footer-heading">{{ 'layout.footer.customer_care' | t | default: 'Atención al Cliente' }}</h4>
        <ul class="footer-menu">
          <li><a href="/pages/envios-devoluciones">Envíos y Devoluciones</a></li>
          <li><a href="/pages/faq">Preguntas Frecuentes</a></li>
          <li><a href="/pages/politica-privacidad">Política de Privacidad</a></li>
        </ul>
      </div>

      <div class="footer-column">
        <h4 class="footer-heading">{{ 'layout.footer.newsletter_title' | t }}</h4>
        <p class="footer-text">Recibe ofertas exclusivas y novedades</p>
        {% form 'customer' %}
          <input type="hidden" name="contact[tags]" value="newsletter">
          <div class="footer-newsletter">
            <input type="email" name="contact[email]" placeholder="{{ 'layout.footer.newsletter_email' | t }}" required>
            <button type="submit" class="btn btn-secondary">{{ 'layout.footer.newsletter_submit' | t }}</button>
          </div>
        {% endform %}
      </div>
    </div>

    <div class="footer-bottom">
      <p class="footer-copyright">&copy; {{ 'now' | date: '%Y' }} {{ shop.name }}. Todos los derechos reservados.</p>
      {% if section.settings.show_payment_icons %}
        <div class="footer-payment">
          {% for type in shop.enabled_payment_types %}
            {{ type | payment_type_svg_tag: class: 'payment-icon' }}
          {% endfor %}
        </div>
      {% endif %}
    </div>
  </div>
</footer>

{% schema %}
{
  "name": "Footer",
  "settings": [
    {"type": "text", "id": "footer_text", "label": "Texto del footer", "default": "Accesorios premium para el hombre moderno"},
    {"type": "checkbox", "id": "show_payment_icons", "label": "Mostrar iconos de pago", "default": true}
  ]
}
{% endschema %}
EOF

# Hero banner
cat > hero-banner.liquid << 'EOF'
<div class="hero-banner" style="{% if section.settings.image %}background-image: url('{{ section.settings.image | img_url: '2048x' }}');{% endif %}">
  <div class="hero-overlay"></div>
  <div class="container">
    <div class="hero-content">
      <h1 class="hero-title">{{ section.settings.title }}</h1>
      <p class="hero-subtitle">{{ section.settings.subtitle }}</p>
      {% if section.settings.button_text != blank %}
        <a href="{{ section.settings.button_link }}" class="btn btn-primary btn-hero">{{ section.settings.button_text }}</a>
      {% endif %}
    </div>
  </div>
</div>

{% schema %}
{
  "name": "Hero Banner",
  "settings": [
    {"type": "image_picker", "id": "image", "label": "Imagen de fondo"},
    {"type": "text", "id": "title", "label": "Título", "default": "Accesorios Premium"},
    {"type": "textarea", "id": "subtitle", "label": "Subtítulo", "default": "Para el hombre moderno"},
    {"type": "text", "id": "button_text", "label": "Texto del botón", "default": "Descubrir"},
    {"type": "url", "id": "button_link", "label": "Enlace del botón"}
  ],
  "presets": [{"name": "Hero Banner"}]
}
{% endschema %}
EOF

# Featured collections
cat > featured-collections.liquid << 'EOF'
<div class="featured-collections">
  <div class="container">
    <h2 class="section-heading">{{ section.settings.title }}</h2>
    <div class="collections-grid">
      {% for block in section.blocks %}
        {% assign collection = collections[block.settings.collection] %}
        {% if collection %}
          <div class="collection-card">
            <a href="{{ collection.url }}">
              {% if collection.image %}
                <img src="{{ collection.image | img_url: '600x' }}" alt="{{ collection.title }}" loading="lazy">
              {% elsif collection.products.first.featured_image %}
                <img src="{{ collection.products.first.featured_image | img_url: '600x' }}" alt="{{ collection.title }}" loading="lazy">
              {% endif %}
              <div class="collection-card__overlay">
                <h3 class="collection-card__title">{{ collection.title }}</h3>
                <span class="collection-card__count">{{ collection.products_count }} productos</span>
              </div>
            </a>
          </div>
        {% endif %}
      {% endfor %}
    </div>
  </div>
</div>

{% schema %}
{
  "name": "Colecciones Destacadas",
  "settings": [
    {"type": "text", "id": "title", "label": "Título", "default": "Nuestras Colecciones"}
  ],
  "blocks": [
    {
      "type": "collection",
      "name": "Colección",
      "settings": [
        {"type": "collection", "id": "collection", "label": "Colección"}
      ]
    }
  ],
  "presets": [{"name": "Colecciones Destacadas"}]
}
{% endschema %}
EOF

# Featured products
cat > featured-products.liquid << 'EOF'
<div class="featured-products">
  <div class="container">
    <h2 class="section-heading">{{ section.settings.title }}</h2>
    {% assign collection = collections[section.settings.collection] %}
    {% if collection %}
      <div class="product-grid">
        {% for product in collection.products limit: 8 %}
          <div class="product-grid__item">
            {% render 'product-card', product: product %}
          </div>
        {% endfor %}
      </div>
    {% endif %}
  </div>
</div>

{% schema %}
{
  "name": "Productos Destacados",
  "settings": [
    {"type": "text", "id": "title", "label": "Título", "default": "Productos Destacados"},
    {"type": "collection", "id": "collection", "label": "Colección"}
  ],
  "presets": [{"name": "Productos Destacados"}]
}
{% endschema %}
EOF

# Brand values
cat > brand-values.liquid << 'EOF'
<div class="brand-values">
  <div class="container">
    <div class="values-grid">
      <div class="value-item">
        <div class="value-icon">🚚</div>
        <h3 class="value-title">Envío Gratuito</h3>
        <p class="value-text">En pedidos superiores a 50€</p>
      </div>
      <div class="value-item">
        <div class="value-icon">🛡️</div>
        <h3 class="value-title">Garantía Premium</h3>
        <p class="value-text">2 años en todos los productos</p>
      </div>
      <div class="value-item">
        <div class="value-icon">💳</div>
        <h3 class="value-title">Pago Seguro</h3>
        <p class="value-text">Transacciones 100% seguras</p>
      </div>
      <div class="value-item">
        <div class="value-icon">🔄</div>
        <h3 class="value-title">Devoluciones Fáciles</h3>
        <p class="value-text">30 días sin complicaciones</p>
      </div>
    </div>
  </div>
</div>

{% schema %}
{
  "name": "Valores de Marca",
  "presets": [{"name": "Valores de Marca"}]
}
{% endschema %}
EOF

# Newsletter
cat > newsletter.liquid << 'EOF'
<div class="newsletter-section">
  <div class="container">
    <div class="newsletter-content">
      <h2 class="newsletter-title">{{ section.settings.title }}</h2>
      <p class="newsletter-subtitle">{{ section.settings.subtitle }}</p>
      {% form 'customer' %}
        <input type="hidden" name="contact[tags]" value="newsletter">
        <div class="newsletter-form">
          <input type="email" name="contact[email]" placeholder="Tu email" required class="newsletter-input">
          <button type="submit" class="btn btn-primary">Suscribirse</button>
        </div>
      {% endform %}
    </div>
  </div>
</div>

{% schema %}
{
  "name": "Newsletter",
  "settings": [
    {"type": "text", "id": "title", "label": "Título", "default": "Únete a Nuestra Comunidad"},
    {"type": "textarea", "id": "subtitle", "label": "Subtítulo", "default": "Recibe ofertas exclusivas"}
  ],
  "presets": [{"name": "Newsletter"}]
}
{% endschema %}
EOF

echo "✓ Sections creadas"
