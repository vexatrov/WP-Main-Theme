# Changelog

## Unreleased

- Preserve block boundaries in fallback search snippets, expose the social locale, and exclude protected posts from robots indexing and core sitemaps. Add opt-in defaults for shop-specific metadata and sharing images.

## 1.0.0-rc.7 / WP Store Catalog 0.8.0

- Redesign the header with logo plus name, configurable social icons, left-side search, account/cart access and a separate important-pages menu with actual-page fallbacks. Retain desktop navigation in compact mode and add hover/focus/touch child-menu behavior through three native menu levels.
- Merge specifications/comparison into one native tab and one readable responsive table, retaining native measurements and attribute filters. Remove instructional paragraphs; add bounded public catalog search, illustrated choices and a three-product counter with server revalidation.
- Preserve native GET/no-JavaScript comparison flows and the legacy comparison fragment, extend comparison noindex handling, and add privacy/search/navigation checks and an idempotent demo-only nested-menu fixture.

## 1.0.0-rc.6 / WP Store Catalog 0.7.0

- Standardize shared H1/H2/H3 scale, Persian heading line heights, reading-start alignment, section gaps, card headings and footer copy. Article headers align with their reading column; explicit WordPress content alignment remains respected. Child themes can override the heading/spacing tokens.
- Replace sharing-image ID entry with native library selection, preview and removal. Add searchable/reorderable category guides, article product recommendations and homepage category/product choices. Replace homepage section-key entry with a named dropdown; retain existing native WooCommerce relationship searches.
- Keep all new control assets in admin/Customizer screens, preserve stored IDs/data keys and no-JavaScript fallbacks, and enforce native nonce/capability/public-query/save limits. Add focused admin search/save security contracts.

## 1.0.0-rc.5 / WP Store Catalog 0.6.0

- Add optional native-editor SEO titles, descriptions and sharing-image overrides for products, posts, pages and product/editorial taxonomies. Assigned Home/Shop/Journal pages retain their own metadata and native title pagination. Yield fallback frontend metadata/schema to the chosen SEO plugin.
- Resolve automatic descriptions from real archive/page/hero copy and sharing images from actual library/term/hero media. Preserve full native taxonomy descriptions below products when custom buying guidance is blank.
- Complement native WooCommerce Product/BreadcrumbList with factual Organization, WebSite and BlogPosting markup, retaining the isolated exact IRT-to-IRR schema adapter.
- Noindex order-tracking shortcodes independently of slug; index utility flags on page save and backfill existing pages in bounded admin batches for sitemap exclusions.
- Add the posts-as-homepage heading, cap hero image selection to layout width and retain keyboard focus visibility after AJAX cart additions.
- Correct fictional preview copy to «تتو» while preserving URLs; update future fixtures and enforce terminology in CI. The local migration is never packaged.

## 1.0.0-rc.4 / WP Store Catalog 0.5.0

- Aligned the native gallery and purchase summary in one responsive row with matching desktop column bounds, natural image sizing and stacked phone/tablet layouts.
- Moved buying guides directly below all product tabs, followed by full-width recommendation rows. All recommendation groups share the same responsive card width and square image sizing.
- Added protected category/brand editorial fields for short introductions, three optional factual highlights and safe rich buying guidance below products/pagination. Native parent queries retain child products; child navigation and brand filtering remain intact.
- Completed the guarded fictional catalog: ten descriptions/specification sets, thirty FAQs, ten explicitly fictional reviews, twenty gallery diagrams, guide links and preserved sale/enquiry/unavailable states. Existing 30/60ml variations have distinct sample images and SKUs; their prices and attributes remain native.
- Added layout hook-order, archive editorial security/rendering and full-demo HTTP regression checks. Actual validation and responsive evidence are recorded in docs/VALIDATION.md.

## 1.0.0-rc.3 / WP Store Catalog 0.4.1

- Show only unavailable stock status over full-width product imagery, dim unavailable images and reduce the area below to title, price and purchase action. Available products have no badge. Variable actions open a lazy native WooCommerce form; no-JavaScript links still open the product.
- Added current category/brand artwork beside archive headings and clearer category navigation while retaining native brand filters and brand-scoped category links.
- Renamed additional information to Specifications, added shopper-selected illustrated comparisons with curated recommendations, and grouped compatible/alternative/same-brand native product cards into compact horizontal sliders. Category and brand headings link to their respective archives.
- Added up to four shared product-message boxes editable in the Customizer; reusable defaults remain empty. Local fictional fixtures demonstrate the owner's example wording and sample archive artwork.
- Comparison query URLs follow the fallback SEO owner's noindex policy. Real stock, delivery, authenticity and warranty copy remain editable per shop.

## 1.0.0-rc.2 / WP Store Catalog 0.4.0

- Replaced the classic price-slider widget output with labeled native GET fields, added individually removable brand/price/attribute/rating selections and retained brand context through category navigation. Category brand scoping is bounded; large catalogs retain broader choices with empty-result recovery.
- Added compact card stock/option cues, stacked sale prices, an updating cache-neutral cart count/status, native AJAX/Blocks event handling and per-branch keyboard submenu disclosures. Added-to-cart links reuse the stock row to avoid increasing card height.
- Reused authoritative native cart-count fragments after classic mutations, avoiding redundant API reads; retained safe initial/Blocks fallbacks and a visible mobile badge.
- Added homepage category/product selection, latest/featured sources and section ordering; excluded protected products in all sources. Product editors can select/order four existing visible key specifications.
- Bundled Persian catalog administration translations and repeatable source-coverage/placeholder/MO checks for both text domains.
- Added an SEO fallback that yields to recognized SEO owners, preserves canonical pagination/plain routes, handles robots/sitemap utility pages and emits escaped public sharing metadata. WooCommerce remains the Product schema generator; an idempotent plugin adapter converts marked IRT schema money to matching IRR amounts without changing store/order/gateway prices.
- Extended search indexing for native imports, variation status/deletion and normalized term documents, removing the first-100-term suggestion limit. Added isolated lifecycle fixtures and a booted WordPress CI job, richer read-only release/staging checks and focused regression tests.
- Offline checks pass. Actual runtime/browser/host evidence and unresolved gates are recorded in docs/VALIDATION.md and docs/COMPLETION.md; no real gateway or production launch is claimed.

## 1.0.0-rc.1

- Replaced per-request nested SQL search normalization with stored normalized product documents and bounded rebuilds; added brand aliases, variation SKU matching, native suggestions and keyboard/error fallback behavior.
- Added inherited category-specific native attribute facets, buying guidance and guide-article links.
- Completed product summary key specifications, actual brand links and distinct unpriced/unavailable recovery actions; kept WooCommerce variation/stock/order logic.
- Added collision-safe article contents, curated article product links and support navigation/layouts.
- Expanded PHP/JS/HTTP checks for catalog states, cart changes/errors, recovery, order tracking and fictional COD checkout/receipt security. No Zarinpal callback or live email claim.
- Added offline PHP-WASM contract/syntax checks, custom asset budgets, staging preflight and release manifests. Preview data now persist locally; no runtime data are committed.
- Documented unavailable browser automation, real hosting/payment/performance checks and owner-supplied content as release gates in docs/COMPLETION.md.

## 0.9.0

- Added normalized front-end product search for Persian/Arabic letter and digit variants, spacing and common separators.
- Extended product matching to title, description, SKU and editable per-product search aliases.
- Added Search aliases to the Product guidance editor and documented alias governance.
- Added local preview fixtures and an HTTP search test. Type-ahead suggestions and relevance weighting remain deferred.

## 0.8.2

- Centered product-card plus/option icons independently of hidden button text. Removed the inherited 1.5rem flex gap that shifted the icons sideways.
- Verified simple and variable buttons in the running browser: 44px targets, zero gap, centered icon layer.


## 0.8.1

- Fixed article excerpt clipping leaking into WooCommerce product summaries and hiding purchase controls.
- Reduced mobile header/category spacing and grouped catalog sorting/result count.
- Reserved full two-line title height to align product cards; kept product purchase controls at least 44px tall.
- Visually reviewed real preview layouts on phone, tablet/laptop and desktop.


## 0.8.0

- Category routes now include configured thumbnails, sibling navigation on leaf categories and a current-category marker.
- Added a native WooCommerce brand selector alongside configurable price/attribute widgets.
- Keep active filters open and offer a scoped clear action that preserves search/sort.
- Added empty-result recovery with product search and a full-catalog link.
- No additional scripts, dependency or WooCommerce template copies.


## 0.7.0

- Compact product purchase row: small accessible action beside price; two stacked variation prices with one currency unit.
- Two-line titles and reduced card spacing.
- Refined header search, account/cart icons and menu control with no new frontend JavaScript.
- Added fictional variable-product fixture and price-range checks.


## 0.6.0

- Added native WooCommerce catalog navigation/filter area, brand-directory and Help/policies page templates.
- Expanded article layouts, related reading and homepage guide cards; fixed desktop article grids so sparse rows do not stretch cards.
- Styled native account/order/cart surfaces without replacing WooCommerce forms.
- Added disposable brand/help/tracking fixtures and route/filter checks.
- Removed duplicate Playground plugin activation from preview startup.
- Brand work and Zarinpal integration remain deferred by owner direction.


## 0.5.0 — 2026-10-24

- Product card images now fill the card width in a square canvas with no default inner padding/background/radius; child variables permit other designs. Tightened original demo vector framing.
- Added small WP Store Catalog plugin with classic product-editor fields for use cases/audience, FAQs, guide links, compatible items, alternatives and comparison choices; permission/nonce/type/limit checks preserve valid metadata.
- Added theme sections for product guidance, comparison from visible WooCommerce attributes, FAQs, public article links and two separate curated recommendation groups. Empty sections hide; generic related items remain a fallback.
- Kept native WooCommerce descriptions, attributes, galleries, variant selection and purchase behavior. Comparison is model-level; no external recommendation service or extra frontend library added.
- Added plugin packaging, demo fixtures, HTTP feature checks and PHP save/data-contract checks in CI. Product/admin and responsive verification recorded in PRODUCT-PAGES.md.
- Live preview passed catalog/cart and product-detail HTTP checks. Browser verified comparison controls and full-width square images at desktop/phone sizes; the WordPress product editor saved guidance and kept curated product/article selections.

## 2026-10-24 — reference research and layout planning

- Removed the development notice above the header from the active demo and from future seed setup; removed its unused CSS and updated the smoke assertion.
- Researched supplied MRT/Artoo/Boom references plus Killer Ink, Barber DTS and LashBase, with primary UX/accessibility/platform references.
- Added research findings, proposed storefront architecture/priorities, and a page/layout discussion inventory. No unapproved brand redesign or advanced planned functionality is represented as implemented.

## 0.4.0 — 2026-10-24

- Added compact sticky header with responsive menu access, focus protection, scroll hysteresis and anchor clearance; no dependencies added.
- Aligned product cards across homepage/shop/search/related loops and blog cards with mixed-length titles or missing images.
- Added About/Contact templates, demo Magazine page, footer introduction and About link.
- Extracted hero template part and exposed independent button/input/header tokens for child themes; glass and slider effects stay brand-specific.
- Corrected currency to tomans (IRT), including demo amounts. Theme never forces currency or converts production prices.
- Passed local navigation behavior tests and HTTP checks for standard pages, IRT currency, catalog/search, add-to-cart and guest cart isolation. Browser tests at 1440/1366/390/320px found no homepage overflow; product rows had equal image/card dimensions and button alignment. Blog rows aligned, including a missing thumbnail; compact header stayed at top and menus supported Escape. Production performance, gateways and complete accessibility audits remain pending.

## 0.3.0 — 2026-10-24

- Corrected brand scope: both tattoo shops are B2C and primarily sell body tattoo supplies, not PMU-focused.
- Added runnable WordPress Playground development server with live-mounted theme, WooCommerce, Persian locale and disposable sample catalog.
- Added Persian theme translation source/compiled catalog and locale-dependent RTL stylesheet.
- Refined shared header, mobile search/menu layout, homepage product grid and category cards.
- Added local preview setup and persistence documentation. Demo products, schematic artwork and prices are explicitly marked as samples.
- Validated the live local demo: Persian/RTL homepage, product details, product search, cart page, Store API add-to-cart and independent guest carts passed the HTTP smoke check. Browser checks covered desktop/mobile layout, menu toggle/Escape, shop archive, product add-to-cart, rendered block cart and checkout form entry. No order/payment was submitted.
- Disabled WooCommerce's initial coming-soon mode in demo setup. Cached official language archives directly after Playground's language download step failed. WooCommerce emitted an early-translation notice during activation; no storefront fatal errors were observed.

## 0.2.0 — 2026-10-24

- Saved all three supplied Instagram references in docs/BRANDS.md; visual review blocked by Instagram fetch restrictions.
- Added static storefront homepage, sanitized Customizer hero controls, category cards, and native WooCommerce latest arrivals.
- Added product search/account navigation, responsive homepage layouts, and additional product/account styles; retained native cart/checkout behavior.
- Updated setup and staging validation instructions. Live WordPress/checkout checks remain pending.

## 0.1.0 — 2026-10-24

- Created shared custom classic theme with WooCommerce hooks and no page builder.
- Added brand child-theme starter with one fixed palette and system fonts.
- Added content templates, responsive navigation, and base commerce styling.
- Added architecture, deployment, validation, repository instructions, and package script.
- Added CI for PHP/JavaScript syntax and packaging. Runtime WordPress and checkout validation pending staging.
- Local validation passed: JavaScript syntax; navigation behavior (mobile collapse/toggle, Escape focus, desktop resize); ZIP creation and required-file structure. Parent theme source is approximately 15 KB before WordPress/WooCommerce assets. PHP lint runs in CI because PHP is unavailable locally.
