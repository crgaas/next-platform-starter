// LAARVA THEME - Professional JavaScript
(function() {
  'use strict';

  // Product Gallery
  const initProductGallery = () => {
    const thumbs = document.querySelectorAll('.product-gallery__thumb');
    const mainImage = document.getElementById('ProductMainImage');
    
    if (thumbs.length && mainImage) {
      thumbs.forEach(thumb => {
        thumb.addEventListener('click', function() {
          thumbs.forEach(t => t.classList.remove('active'));
          this.classList.add('active');
          const img = this.querySelector('img');
          if (img) {
            mainImage.src = img.src.replace('150x', 'master');
          }
        });
      });
    }
  };

  // Add to Cart
  const initAddToCart = () => {
    const forms = document.querySelectorAll('.product-form');
    
    forms.forEach(form => {
      form.addEventListener('submit', async function(e) {
        e.preventDefault();
        
        const formData = new FormData(form);
        const button = form.querySelector('.btn-add-to-cart');
        const originalText = button.textContent;
        
        button.textContent = window.theme.strings.adding || 'Añadiendo...';
        button.disabled = true;
        
        try {
          const response = await fetch(window.theme.routes.cart_add_url, {
            method: 'POST',
            body: formData
          });
          
          if (response.ok) {
            button.textContent = '¡Añadido!';
            updateCartCount();
            setTimeout(() => {
              button.textContent = originalText;
              button.disabled = false;
            }, 2000);
          }
        } catch (error) {
          console.error('Error:', error);
          button.textContent = 'Error';
          setTimeout(() => {
            button.textContent = originalText;
            button.disabled = false;
          }, 2000);
        }
      });
    });
  };

  // Update Cart Count
  const updateCartCount = async () => {
    try {
      const response = await fetch('/cart.js');
      const cart = await response.json();
      const cartCountEl = document.querySelector('.cart-count');
      if (cartCountEl) {
        cartCountEl.textContent = cart.item_count;
      }
    } catch (error) {
      console.error('Error updating cart count:', error);
    }
  };

  // Collection Sorting
  const initCollectionSort = () => {
    const sortSelect = document.querySelector('[data-sort-by]');
    
    if (sortSelect) {
      sortSelect.addEventListener('change', function() {
        const url = new URL(window.location.href);
        url.searchParams.set('sort_by', this.value);
        window.location.href = url.toString();
      });
      
      const urlParams = new URLSearchParams(window.location.search);
      const sortBy = urlParams.get('sort_by');
      if (sortBy) {
        sortSelect.value = sortBy;
      }
    }
  };

  // Mobile Menu Toggle
  const initMobileMenu = () => {
    const toggle = document.querySelector('.header-menu-toggle');
    const nav = document.querySelector('.header-nav');
    
    if (toggle && nav) {
      toggle.addEventListener('click', () => {
        nav.classList.toggle('is-open');
        document.body.classList.toggle('menu-open');
      });
    }
  };

  // Smooth Scroll
  const initSmoothScroll = () => {
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
      anchor.addEventListener('click', function(e) {
        const href = this.getAttribute('href');
        if (href === '#') return;
        
        const target = document.querySelector(href);
        if (target) {
          e.preventDefault();
          target.scrollIntoView({
            behavior: 'smooth',
            block: 'start'
          });
        }
      });
    });
  };

  // Initialize all
  const init = () => {
    initProductGallery();
    initAddToCart();
    initCollectionSort();
    initMobileMenu();
    initSmoothScroll();
  };

  // Run on DOM ready
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }

})();
