# Rails Storefront — Ruby on Rails e-commerce storefront reference implementation

Clone it. Run it. Own it. **Rails Storefront** is a complete, Apache-2.0-licensed e-commerce storefront in Ruby on Rails — full source, demo data included. A self-contained Ruby on Rails e-commerce storefront that lists products on a homepage grid, allows session-based cart management, and provides a simple mock checkout. Self-host Rails Storefront on your own infrastructure, or open it on [cenius.ai](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront) to request changes and get a Rails Storefront fresh build.


[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE) ![Stack](https://img.shields.io/badge/Stack-Ruby%20on%20Rails-3b82f6) [![Built with cenius.ai](https://img.shields.io/badge/Built%20with-cenius.ai-8b5cf6)](https://cenius.ai)

[![Open in cenius.ai](https://img.shields.io/badge/▶%20Open%20%26%20edit%20in-cenius.ai-8b5cf6?style=for-the-badge)](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront)

> **▶ [Open & edit in cenius.ai](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront)** — one click to an editable workspace: describe changes in plain English, get an instant preview, one-click deploy and host. Modifications made on the platform come with full rebrand & relicense rights.

_Local clone? See [Quick start](#quick-start) below. cenius.ai is the zero-setup path._

## Demo

![Rails Storefront — e-commerce storefront](.github/media/poster.png)

![Rails Storefront demo — e-commerce storefront built with Ruby on Rails](.github/media/hero_flagship.gif)

▶ **[See it in action](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront)** — full demo on the project page · [MP4](.github/media/demo.mp4)

## Screenshots

<img src=".github/media/shot-1.png" width="32%" alt="Rails Storefront e-commerce storefront screenshot 1"/> <img src=".github/media/shot-2.png" width="32%" alt="Rails Storefront e-commerce storefront screenshot 2"/> <img src=".github/media/shot-3.png" width="32%" alt="Rails Storefront e-commerce storefront screenshot 3"/>

## Features

- Homepage Product Grid
- Product Detail Page
- Add to Cart
- Cart Management
- Checkout Summary

## Quick start

```bash
./install.sh   # installs dependencies + seeds demo data
```

See [`INSTALL.md`](INSTALL.md) for full setup and usage instructions.

## Usage guide

### Browsing products

1. Open **http://localhost:3000**
2. Browse the product grid — 8 curated items across Books, Kitchen, and Pantry
3. Click any product card to see its detail page

### Adding to cart

1. On a product detail page, adjust the quantity (1–99) and click **Add to Cart**
2. A success message confirms the item was added
3. The cart badge in the navigation updates with the item count

### Managing the cart

1. Click **Cart** in the navigation bar
2. View each item with its name, unit price, quantity, and line total
3. Click **Remove** to delete an item from the cart
4. The total updates automatically

### Checkout

1. From the cart, click **Proceed to checkout**
2. Review the order summary
3. Click **Place Order**
4. A thank-you page confirms the mock order with an order number

**This is a mock checkout** — no payment is processed and no real order is created.

### After placing an order

- The cart is cleared
- You can continue browsing from the thank-you page
- No order history is persisted (session-based cart)

### Navigation

| Route | Description |
|---|---|
| `/` | Homepage — product grid |
| `/products/:id` | Product detail page |
| `/cart` | Shopping cart |
| `/checkout` | Checkout summary |
| (POST `/checkout`) | Place mock order → thank you page |

_Full guide: [`USAGE.md`](USAGE.md)_

## Architecture

Ruby on Rails project, delivered as a complete runnable codebase (1,676 files). Top-level layout: `app/`, `bin/`, `config/`, `db/`, `lib/`, `log/`, `public/`, `storage/`. Run `./install.sh` once to install packages and populate demo data — the app is ready to use immediately after. Installation walkthrough: [`INSTALL.md`](INSTALL.md).

## FAQ

### Can I deploy Rails Storefront on my own infrastructure?

Everything you need ships in this repo: clone it, run `./install.sh` to install dependencies and seed demo data, then follow [`INSTALL.md`](INSTALL.md) to start it. No external services required.

### What is Rails Storefront built with?

Ruby on Rails. The full source in this repository is exactly what the app runs. Highlights include add to Cart.

### Is it possible to white-label Rails Storefront for a client?

Yes. You can edit the source directly under the MIT license, or [remix it on cenius.ai](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront) — the platform route grants full rebrand and relicense rights over your derivative.

### Can I build a business on Rails Storefront?

Yes — Apache-2.0-licensed, so commercial use, modification, and distribution are all permitted. Read the full terms in [LICENSE](LICENSE).

### What if I want to add features to Rails Storefront without coding?

Open it on [cenius.ai](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront) and describe the changes you want in plain English — the platform modifies the app and gives you a new, downloadable build.

## License & rebranding

Released under the [Apache License 2.0](LICENSE) (© 2026 Cenius AI) — free for personal and commercial use. The Cenius name/logo are trademarks (see NOTICE).

**Need a customized version?** [Remix this app on cenius.ai](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront) — modifications made on the platform come with **full rebrand & relicense rights** over your derivative.

## Built with cenius.ai

This entire application — code, design, seeded demo data — was generated on **[cenius.ai](https://cenius.ai)** from a plain-English description.

- 🚀 [Build your own app on cenius.ai](https://cenius.ai)
- 🎛️ [Remix Rails Storefront on the marketplace](https://cenius.ai/marketplace/p/rails-storefront?ref=gh&utm_campaign=rails-storefront) — open it in a workspace, prompt for changes, and ship your own version.

More open-source apps: [the Cenius-ai catalog](https://github.com/Cenius-ai) · [showcase index](https://github.com/Cenius-ai/showcase)
