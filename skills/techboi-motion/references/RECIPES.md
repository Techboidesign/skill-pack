# Techboi Motion — recipes

Every recipe uses the tokens from `SKILL.md` §2 and sits in the `components` layer (see `techboi-web-rules`). Movement (`translate`, `scale`) is always inside `prefers-reduced-motion: no-preference` or cancelled under `reduce`.

## Hover (colour first)
```css
.link { text-decoration-color: transparent; transition: text-decoration-color var(--dur-fast) var(--curve); }
@media (hover: hover) and (pointer: fine) {
  .link:hover { text-decoration-color: currentColor; }
}
```

## Press feedback
```css
.button { transition: scale var(--dur-fast) var(--curve-out), background-color var(--dur-fast) var(--curve); }
@media (prefers-reduced-motion: no-preference) {
  .button:active { scale: 0.97; }
}
```

## Card image hover
```css
.card__media { transition: scale var(--dur) var(--curve-out); }
@media (hover: hover) and (pointer: fine) and (prefers-reduced-motion: no-preference) {
  .card:hover .card__media { scale: 1.03; }
}
```

## Scroll reveal (with `scripts/reveal.js`)
Mark blocks with the class `reveal` in the HTML. The script only hides blocks that start below the fold.
```css
@media (prefers-reduced-motion: no-preference) {
  .reveal.is-waiting { opacity: 0; translate: 0 var(--rise); }
  .reveal.is-waiting.is-in {
    opacity: 1;
    translate: 0 0;
    transition: opacity var(--reveal-fade) var(--curve) var(--delay, 0ms),
                translate var(--reveal-rise) var(--curve-out) var(--delay, 0ms);
  }
}
```
```html
<script src="scripts/reveal.js" defer></script>
```

## First view (page load)
Only the hero title, only opacity plus a short rise, never hidden waiting for JS.
```css
@media (prefers-reduced-motion: no-preference) {
  .display { animation: rise-in 1s var(--curve-out) both; } /* allowed: first view, ≤ 1s */
}
@keyframes rise-in { from { opacity: 0; translate: 0 0.18em; } } /* vertical only */
```

## Page transition (between pages)
```css
@media (prefers-reduced-motion: no-preference) {
  @view-transition { navigation: auto; }
  ::view-transition-old(root) { animation: fade-out var(--dur-fast) var(--curve) both; }
  ::view-transition-new(root) { animation: fade-in var(--dur) var(--curve) both; }

  .site-header { view-transition-name: site-header; } /* the header stays put */
  ::view-transition-group(site-header), ::view-transition-new(site-header) { animation: none; }
  ::view-transition-old(site-header) { display: none; }
}
@keyframes fade-in { from { opacity: 0; } }
@keyframes fade-out { to { opacity: 0; } }
```
No fade on `<main>` as well — two fades blink.

## Menu overlay (`<dialog>`)
Opens in `--dur`, closes in `--dur-fast`, one axis, no JS animation.
```css
.menu {
  opacity: 0;
  translate: 0 calc(var(--shift) * -1);
  transition: opacity var(--dur-fast) var(--curve-out), translate var(--dur-fast) var(--curve-out),
              display var(--dur-fast) allow-discrete, overlay var(--dur-fast) allow-discrete;
}
.menu[open] { opacity: 1; translate: 0 0; transition-duration: var(--dur); }
@starting-style { .menu[open] { opacity: 0; translate: 0 calc(var(--shift) * -1); } }
@media (prefers-reduced-motion: reduce) { .menu, .menu[open] { translate: none; } } /* fade only */

.menu::backdrop { background: rgb(0 0 0 / 0); transition: background var(--dur) var(--curve), display var(--dur) allow-discrete, overlay var(--dur) allow-discrete; }
.menu[open]::backdrop { background: rgb(0 0 0 / 0.4); }
@starting-style { .menu[open]::backdrop { background: rgb(0 0 0 / 0); } }
```
Browsers without `@starting-style` simply open without the fade.

## Mobile menu panel (`:target`, no JS)
```css
@media (width < 48rem) { /* mobile-only state, must never leak to wider screens */
  .site-nav { opacity: 0; visibility: hidden; transition: opacity var(--dur-fast) var(--curve-out), visibility 0s var(--dur-fast); }
  .site-nav:target { opacity: 1; visibility: visible; transition: opacity var(--dur) var(--curve-out), visibility 0s; }
}
```

## Accordion (`<details>`)
```css
@media (prefers-reduced-motion: no-preference) {
  html { interpolate-size: allow-keywords; }
  .accordion::details-content {
    block-size: 0; overflow: clip;
    transition: block-size var(--dur) var(--curve-out), content-visibility var(--dur) allow-discrete;
  }
  .accordion[open]::details-content { block-size: auto; }
}
```

## Marquee / loops (WCAG 2.2.2)
Runs longer than 5s → it needs a pause. Hover/focus pauses it; reduced motion stops it.
```css
.marquee__track { animation: marquee 40s linear infinite; } /* allowed: constant loop, linear by design */
.marquee:hover .marquee__track, .marquee:focus-within .marquee__track { animation-play-state: paused; }
@media (prefers-reduced-motion: reduce) { .marquee__track { animation: none; } }
@keyframes marquee { to { translate: -50% 0; } }
```
On touch screens, hover can't pause it — add a visible pause button if the marquee carries content people need to read.
