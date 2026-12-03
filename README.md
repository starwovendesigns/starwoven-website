# StarWoven Designs website

The public website for **starwovendesigns.com**, deployed by Netlify from this repo's `main` branch.

- `coming-soon/`: the one-page "coming soon" site that is live right now (logo, slogan, Etsy button, email). `/etsy` redirects to the Etsy shop.
- `site/`: the full Brand Hub (Home, Shop, Custom orders, About, FAQ, Policies) with Netlify Forms for custom orders and the email list.
- `netlify.toml`: tells Netlify what to publish. Right now the homepage is the coming-soon page and **starwovendesigns.com/preview** shows the full Brand Hub (hidden from search engines; forms there run in preview mode and send nothing). To launch the full site, set `publish = "site"` and delete the `command` line and the `[[headers]]` block.

Everything here is served publicly by the website anyway. Brand source files, 3D models and the internal Mission Control dashboard live in the private `starwovendesigns/starwoven` repo.

> **What StarWoven makes.** Now: crochet rave wear, hats and bags, and 3D-printed lamps, buttons and LED art. Planned: tie-dye, macramé, and hand-dyed yarn (sold as skeins and used in specialty pieces). Keep brand-level copy (hero, About, meta descriptions, the coming-soon page) broad enough to cover all of it; product-specific details belong in the shop, FAQ and order form.

## Edit your content
Open `site/index.html` and look for the `EDIT ME` block near the top of the `<script>`:
- `CONFIG.etsyShop` and `CONFIG.shopifyShop`: paste your shop URLs. Any URL left blank shows "opening soon".
- `CONFIG.socials`: paste your profile URLs.
- `PRODUCTS`: names, prices, descriptions, and per-listing Etsy and Shopify links.
- `TYPES`: price ranges and turnaround for each item type. These drive the budget estimate.
- The Terms of Use are governed by Washington State law.

## Full-site launch checklist
1. In Netlify, turn on **Forms → Enable form detection**, then switch `netlify.toml` to `publish = "site"`.
2. Netlify should list two forms: `custom-order` and `mothership`. Set **Forms → Notifications** to send email to hello@starwovendesigns.com.
3. Send a test custom order (with a photo) and a test email-list signup.
