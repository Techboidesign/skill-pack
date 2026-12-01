/* Reveal: blocks marked .reveal fade and rise in once, the first time they
   scroll into view. CSS alone can't do "only once" (scroll-driven animations
   reverse on scroll-up).

   - Blocks already on screen at load are left alone (never hidden: protects LCP).
   - Rows arriving together stagger, max 5 steps of --stagger.
   - Off with reduced motion; without JavaScript everything is simply visible. */

{
    const still = matchMedia("(prefers-reduced-motion: reduce)").matches;
    const step = parseFloat(getComputedStyle(document.documentElement).getPropertyValue("--stagger")) || 40;

    if (!still && "IntersectionObserver" in window) {
        const io = new IntersectionObserver((entries) => {
            entries.filter((e) => e.isIntersecting).forEach((e, i) => {
                e.target.style.setProperty("--delay", `${Math.min(i, 4) * step}ms`);
                e.target.classList.add("is-in");
                io.unobserve(e.target);
            });
        }, { rootMargin: "0px 0px -8% 0px" });

        for (const el of document.querySelectorAll(".reveal")) {
            if (el.getBoundingClientRect().top < innerHeight) continue; // on screen at load: never hide it
            el.classList.add("is-waiting");
            io.observe(el);
        }
    }
}
