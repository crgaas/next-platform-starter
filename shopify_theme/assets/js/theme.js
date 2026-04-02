// LAARVA PREMIUM THEME - Main JavaScript

(function() {
  'use strict';

  // Mobile Menu Toggle
  function initMobileMenu() {
    const toggle = document.querySelector('[data-mobile-menu-toggle]');
    const close = document.querySelector('[data-mobile-menu-close]');
    const menu = document.querySelector('[data-mobile-menu]');
    
    if (toggle && menu) {
      toggle.addEventListener('click', () => {
        menu.classList.add('is-open');
        document.body.style.overflow = 'hidden';
      });
      
      if (close) {
        close.addEventListener('click', () => {
          menu.classList.remove('is-open');
          document.body.style.overflow = '';
        });
      }
    }
  }

  // Product Image Gallery
  function initProductGallery() {
    const thumbs = document.querySelectorAll('[data-product-thumb]');
    const mainImage = document.getElementById('ProductMainImage');
    
    if (thumbs.length && mainImage) {
      thumbs.forEach(thumb => {
        thumb.addEventListener('click', function() {
          // Remove active class from all
          thumbs.forEach(t => t.classList.remove('active'));
          // Add active to clicked
          this.classList.add('active');
          // Change main image
          const img = this.querySelector('img');
          if (img) {
            mainImage.src = img.src.replace('150x', '800x');
          }
        });
      });
    }
  }

  // Add to Cart
  function initAddToCart() {
    const form = document.querySelector('.product-form');
    
    if (form) {
      form.addEventListener('submit', async function(e) {
        e.preventDefault();
        
        const formData = new FormData(form);
        const button = form.querySelector('button[type="submit"]');
        const originalText = button.textContent;
        
        button.textContent = 'Añadiendo...';
        button.disabled = true;
        
        try {
          const response = await fetch(window.routes.cart_add_url, {
            method: 'POST',
            body: formData
          });
          
          if (response.ok) {
            const data = await response.json();
            // Update cart count
            const cartCount = document.querySelector('[data-cart-count]');
            if (cartCount) {
              fetch('/cart.js')
                .then(res => res.json())
                .then(cart => {
                  cartCount.textContent = cart.item_count;
                });
            }
            button.textContent = '¡Añadido!';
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
    }
  }

  // Collection Sorting
  function initCollectionSort() {
    const sortSelect = document.getElementById('SortBy');
    
    if (sortSelect) {
      sortSelect.addEventListener('change', function() {
        const url = new URL(window.location.href);
        url.searchParams.set('sort_by', this.value);
        window.location.href = url.toString();
      });
      
      // Set current sort value from URL
      const urlParams = new URLSearchParams(window.location.search);
      const sortBy = urlParams.get('sort_by');
      if (sortBy) {
        sortSelect.value = sortBy;
      }
    }
  }

  // Smooth Scroll
  function initSmoothScroll() {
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
  }

  // Initialize on DOM ready
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }

  function init() {
    initMobileMenu();
    initProductGallery();
    initAddToCart();
    initCollectionSort();
    initSmoothScroll();
  }

})();
