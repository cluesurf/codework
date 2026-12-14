export function AccentBadgeShowcase() @{
  <>
    <section class="panel">
      <div class="default">
        <span class="badge">Default</span>
      </div>
      <div class="highlight">
        <span class="badge">Highlight</span>
      </div>
    </section>

    <style>
      .panel {
        --accent: blue;
      }
      .highlight {
        --accent: #10b981; /* emerald */
      }
      .badge {
        color: var(--accent);
      }
    </style>
  </>
}
