# StarWoven Designs website

The public website for **starwovendesigns.com**, deployed by Netlify from this repo's `main` branch.

- `coming-soon/`: the one-page "coming soon" site that is live right now (logo, slogan, Etsy button, email). `/etsy` redirects to the Etsy shop.
- `site/`: the full Brand Hub (Home, Shop, Custom orders, About, FAQ, Policies) with Netlify Forms for custom orders and the email list.
- `netlify.toml`: tells Netlify which folder to publish. To launch the full site, change `publish = "coming-soon"` to `publish = "site"`.

Everything here is served publicly by the website anyway. Brand source files, 3D models and the internal Mission Control dashboard live in the private `starwovendesigns/starwoven` repo.

## Full-site launch checklist
1. In Netlify, turn on **Forms → Enable form detection**, then switch `netlify.toml` to `publish = "site"`.
2. Netlify should list two forms: `custom-order` and `mothership`. Set **Forms → Notifications** to send email to hello@starwovendesigns.com.
3. Send a test custom order (with a photo) and a test email-list signup.
