# SimpleStore — Usage Guide

## Browsing products

1. Open **http://localhost:3000**
2. Browse the product grid — 8 curated items across Books, Kitchen, and Pantry
3. Click any product card to see its detail page

## Adding to cart

1. On a product detail page, adjust the quantity (1–99) and click **Add to Cart**
2. A success message confirms the item was added
3. The cart badge in the navigation updates with the item count

## Managing the cart

1. Click **Cart** in the navigation bar
2. View each item with its name, unit price, quantity, and line total
3. Click **Remove** to delete an item from the cart
4. The total updates automatically

## Checkout

1. From the cart, click **Proceed to checkout**
2. Review the order summary
3. Click **Place Order**
4. A thank-you page confirms the mock order with an order number

**This is a mock checkout** — no payment is processed and no real order is created.

## After placing an order

- The cart is cleared
- You can continue browsing from the thank-you page
- No order history is persisted (session-based cart)

## Navigation

| Route | Description |
|---|---|
| `/` | Homepage — product grid |
| `/products/:id` | Product detail page |
| `/cart` | Shopping cart |
| `/checkout` | Checkout summary |
| (POST `/checkout`) | Place mock order → thank you page |
