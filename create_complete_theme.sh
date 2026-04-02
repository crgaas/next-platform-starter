#!/bin/bash
cd /app/laarva-theme-shopify

# Crear snippets esenciales
cat > snippets/meta-tags.liquid << 'EOF'
<link rel="canonical" href="{{ canonical_url }}">
<meta property="og:site_name" content="{{ shop.name }}">
<meta property="og:url" content="{{ canonical_url }}">
<meta property="og:title" content="{{ page_title | default: shop.name }}">
<meta property="og:type" content="website">
<meta property="og:description" content="{{ page_description | default: shop.description | default: shop.name }}">
{% if page_image %}
<meta property="og:image" content="http:{{ page_image | img_url: '1200x' }}">
<meta property="og:image:secure_url" content="https:{{ page_image | img_url: '1200x' }}">
{% endif %}
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="{{ page_title | default: shop.name }}">
<meta name="twitter:description" content="{{ page_description | default: shop.description }}">
EOF

cat > snippets/css-variables.liquid << 'EOF'
<style>
:root {
  --color-primary: {{ settings.color_primary }};
  --color-secondary: {{ settings.color_secondary }};
  --color-text: {{ settings.color_text }};
  --color-background: {{ settings.color_background }};
  --color-border: {{ settings.color_border }};
  --font-heading: {{ settings.font_heading.family }}, {{ settings.font_heading.fallback_families }};
  --font-body: {{ settings.font_body.family }}, {{ settings.font_body.fallback_families }};
  --font-size-base: {{ settings.font_size_base }}px;
}
{{ settings.font_heading | font_face: font_display: 'swap' }}
{{ settings.font_body | font_face: font_display: 'swap' }}
</style>
EOF

cat > snippets/product-card.liquid << 'EOF'
<div class="product-card" itemscope itemtype="http://schema.org/Product">
  <a href="{{ product.url }}" class="product-card__link">
    <div class="product-card__image-wrapper">
      {% if product.featured_image %}
        <img 
          src="{{ product.featured_image | img_url: '600x' }}" 
          alt="{{ product.featured_image.alt | escape }}"
          loading="lazy"
          width="600"
          height="750"
          class="product-card__image">
      {% endif %}
      {% if product.compare_at_price > product.price %}
        <span class="product-card__badge product-card__badge--sale">{{ 'products.general.sale_price' | t }}</span>
      {% endif %}
      {% unless product.available %}
        <span class="product-card__badge product-card__badge--sold-out">{{ 'products.product.sold_out' | t }}</span>
      {% endunless %}
    </div>
    <div class="product-card__info">
      <h3 class="product-card__title" itemprop="name">{{ product.title }}</h3>
      <div class="product-card__vendor">{{ product.vendor }}</div>
      <div class="product-card__price" itemprop="offers" itemscope itemtype="http://schema.org/Offer">
        <meta itemprop="priceCurrency" content="{{ cart.currency.iso_code }}">
        {% if product.compare_at_price > product.price %}
          <span class="product-card__price--compare">{{ product.compare_at_price | money }}</span>
        {% endif %}
        <span class="product-card__price--current{% if product.compare_at_price > product.price %} product-card__price--sale{% endif %}" itemprop="price" content="{{ product.price | divided_by: 100.00 }}">
          {{ product.price | money }}
        </span>
      </div>
    </div>
  </a>
</div>
EOF

echo "✓ Snippets creados"

# Crear template index mejorado
cat > templates/index.liquid << 'EOF'
{% section 'hero-banner' %}
{% section 'featured-collections' %}
{% section 'featured-products' %}
{% section 'brand-values' %}
{% section 'newsletter' %}
EOF

# Crear template product mejorado
cat > templates/product.liquid << 'EOF'
<div class="product-page">
  <div class="container">
    <div class="product-main">
      <div class="product-gallery">
        <div class="product-gallery__main">
          {% if product.featured_image %}
            <img src="{{ product.featured_image | img_url: 'master' }}" alt="{{ product.title }}" id="ProductMainImage" class="product-gallery__image">
          {% endif %}
        </div>
        {% if product.images.size > 1 %}
          <div class="product-gallery__thumbnails">
            {% for image in product.images %}
              <button type="button" class="product-gallery__thumb{% if forloop.first %} active{% endif %}" data-image-id="{{ image.id }}">
                <img src="{{ image | img_url: '150x' }}" alt="{{ image.alt }}">
              </button>
            {% endfor %}
          </div>
        {% endif %}
      </div>
      
      <div class="product-details">
        <h1 class="product-title">{{ product.title }}</h1>
        <div class="product-vendor">{{ product.vendor }}</div>
        
        <div class="product-price">
          {% if product.compare_at_price > product.price %}
            <span class="product-price__compare">{{ product.compare_at_price | money }}</span>
          {% endif %}
          <span class="product-price__current">{{ product.price | money }}</span>
        </div>

        {% form 'product', product, class: 'product-form' %}
          <select name="id" class="product-variant-select">
            {% for variant in product.variants %}
              <option value="{{ variant.id }}" {% unless variant.available %}disabled{% endunless %}>
                {{ variant.title }} - {{ variant.price | money }}
              </option>
            {% endfor %}
          </select>

          <div class="product-quantity">
            <label>{{ 'products.product.quantity' | t }}</label>
            <input type="number" name="quantity" value="1" min="1" class="product-quantity__input">
          </div>

          <button type="submit" name="add" class="btn btn-primary btn-add-to-cart" {% unless product.available %}disabled{% endunless %}>
            {% if product.available %}
              {{ 'products.product.add_to_cart' | t }}
            {% else %}
              {{ 'products.product.sold_out' | t }}
            {% endif %}
          </button>
        {% endform %}

        {% if product.description != blank %}
          <div class="product-description rte">
            {{ product.description }}
          </div>
        {% endif %}

        <div class="product-benefits">
          <div class="product-benefit">
            <span class="product-benefit__icon">🚚</span>
            <span class="product-benefit__text">{{ 'products.product.free_shipping' | t }}</span>
          </div>
          <div class="product-benefit">
            <span class="product-benefit__icon">🔄</span>
            <span class="product-benefit__text">Devolución fácil 30 días</span>
          </div>
          <div class="product-benefit">
            <span class="product-benefit__icon">🛡️</span>
            <span class="product-benefit__text">Garantía 2 años</span>
          </div>
        </div>
      </div>
    </div>

    {% if collection and collection.products.size > 1 %}
      <div class="product-recommendations">
        <h2 class="section-heading">{{ 'products.product.related_products' | t }}</h2>
        <div class="product-grid">
          {% for related_product in collection.products limit: 4 %}
            {% unless related_product.id == product.id %}
              <div class="product-grid__item">
                {% render 'product-card', product: related_product %}
              </div>
            {% endunless %}
          {% endfor %}
        </div>
      </div>
    {% endif %}
  </div>
</div>
EOF

# Crear template collection
cat > templates/collection.liquid << 'EOF'
<div class="collection-page">
  <div class="container">
    <header class="collection-header">
      <h1 class="collection-title">{{ collection.title }}</h1>
      {% if collection.description != blank %}
        <div class="collection-description rte">{{ collection.description }}</div>
      {% endif %}
    </header>

    {% paginate collection.products by 24 %}
      <div class="collection-toolbar">
        <span class="collection-count">{{ collection.products_count }} {{ 'collections.general.items_with_count.other' | t: count: collection.products_count }}</span>
        <select class="collection-sort" data-sort-by>
          <option value="manual">{{ 'collections.sorting.featured' | t }}</option>
          <option value="best-selling">{{ 'collections.sorting.best_selling' | t }}</option>
          <option value="title-ascending">{{ 'collections.sorting.az' | t }}</option>
          <option value="price-ascending">{{ 'collections.sorting.price_ascending' | t }}</option>
          <option value="price-descending">{{ 'collections.sorting.price_descending' | t }}</option>
          <option value="created-descending">{{ 'collections.sorting.date_descending' | t }}</option>
        </select>
      </div>

      {% if collection.products.size > 0 %}
        <div class="product-grid">
          {% for product in collection.products %}
            <div class="product-grid__item">
              {% render 'product-card', product: product %}
            </div>
          {% endfor %}
        </div>
        {% render 'pagination', paginate: paginate %}
      {% else %}
        <p class="collection-empty">{{ 'collections.general.no_matches' | t }}</p>
      {% endif %}
    {% endpaginate %}
  </div>
</div>
EOF

# Crear template cart
cat > templates/cart.liquid << 'EOF'
<div class="cart-page">
  <div class="container">
    <h1 class="cart-title">{{ 'cart.general.title' | t }}</h1>
    
    {% if cart.item_count > 0 %}
      <form action="{{ routes.cart_url }}" method="post" class="cart-form">
        <table class="cart-table">
          <thead>
            <tr>
              <th>{{ 'cart.label.product' | t }}</th>
              <th>{{ 'cart.label.price' | t }}</th>
              <th>{{ 'cart.label.quantity' | t }}</th>
              <th>{{ 'cart.label.total' | t }}</th>
            </tr>
          </thead>
          <tbody>
            {% for item in cart.items %}
              <tr class="cart-item">
                <td class="cart-item__product">
                  {% if item.image %}
                    <img src="{{ item.image | img_url: '100x' }}" alt="{{ item.title }}">
                  {% endif %}
                  <div>
                    <a href="{{ item.url }}">{{ item.product.title }}</a>
                    <div class="cart-item__variant">{{ item.variant.title }}</div>
                  </div>
                </td>
                <td class="cart-item__price">{{ item.price | money }}</td>
                <td class="cart-item__quantity">
                  <input type="number" name="updates[]" value="{{ item.quantity }}" min="0">
                </td>
                <td class="cart-item__total">{{ item.line_price | money }}</td>
              </tr>
            {% endfor %}
          </tbody>
        </table>

        <div class="cart-footer">
          <button type="submit" name="update" class="btn btn-secondary">{{ 'cart.general.update' | t }}</button>
          <div class="cart-summary">
            <div class="cart-summary__subtotal">
              <span>{{ 'cart.general.subtotal' | t }}</span>
              <span>{{ cart.total_price | money }}</span>
            </div>
            <p class="cart-summary__note">{{ 'cart.general.taxes_and_shipping' | t }}</p>
            <button type="submit" name="checkout" class="btn btn-primary btn-checkout">{{ 'cart.general.checkout' | t }}</button>
          </div>
        </div>
      </form>
    {% else %}
      <div class="cart-empty">
        <p>{{ 'cart.general.empty' | t }}</p>
        <a href="/collections/all" class="btn btn-primary">{{ 'general.continue_shopping' | t }}</a>
      </div>
    {% endif %}
  </div>
</div>
EOF

# Crear template page
cat > templates/page.liquid << 'EOF'
<div class="page-content">
  <div class="container">
    <h1 class="page-title">{{ page.title }}</h1>
    <div class="page-body rte">
      {{ page.content }}
    </div>
  </div>
</div>
EOF

# Crear 404
cat > templates/404.liquid << 'EOF'
<div class="error-404">
  <div class="container">
    <h1 class="error-title">404</h1>
    <h2 class="error-subtitle">{{ 'general.404.title' | t }}</h2>
    <p class="error-text">{{ 'general.404.subtext' | t }}</p>
    <a href="/" class="btn btn-primary">{{ 'general.breadcrumbs.home' | t }}</a>
  </div>
</div>
EOF

echo "✓ Templates creados"
