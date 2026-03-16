Post.find_or_create_by!(title: "Welcome to Once Blog") do |post|
  post.body = <<~BODY
    This is Once Blog — a blog you buy once and own forever. No subscriptions, no monthly fees, no platform lock-in. Just your words on the internet, the way it was meant to be.

    We built Once Blog because we believe the best software is software you own. Software that runs on your servers, stores data in your database, and answers to nobody but you. The SaaS model has its place, but for something as personal as a blog, ownership matters.

    When you own your blog, you own your archive. Ten years from now, your posts will still be right where you left them. No company can pivot, sunset, or acqui-hire your writing into oblivion.

    Once Blog is built with Ruby on Rails and styled with vanilla CSS. No build steps, no JavaScript frameworks, no npm install. Just the web platform as it was meant to be used. Fast, simple, and reliable.

    We hope you enjoy writing here as much as we enjoyed building it.
  BODY
  post.published_at = Time.current
end

Post.find_or_create_by!(title: "The Case for Vanilla CSS") do |post|
  post.body = <<~BODY
    There's a growing movement back to basics in web development, and vanilla CSS is at the heart of it. With CSS nesting, custom properties, container queries, and the :has selector now widely supported, the gap between what you need and what CSS provides has nearly closed.

    For years, we reached for Tailwind, Bootstrap, or Sass because CSS itself felt incomplete. Missing variables, no nesting, limited layout tools. But modern CSS is a different language than the one we grew frustrated with. Custom properties give us theming. Nesting gives us organization. Grid and flexbox give us layout. And the cascade, when you work with it instead of against it, gives us maintainability.

    The benefits are real. Zero build step means instant feedback. No dependencies means no supply chain risk. No abstraction layers means the browser devtools show you exactly what's happening. And the CSS you write today will work in browsers a decade from now.

    This blog is styled entirely with vanilla CSS. No preprocessors, no utility classes, no PostCSS plugins. Just clean, modern CSS that ships directly to the browser. It loads fast, it's easy to maintain, and it looks great.

    Sometimes the best tool is the one that's already built in.
  BODY
  post.published_at = 1.day.ago
end

Post.find_or_create_by!(title: "Own Your Content") do |post|
  post.body = <<~BODY
    Every few months another platform makes a change that screws over its creators. A social network adjusts its algorithm, a blogging platform pivots to AI, a publishing tool gets acquired and gutted. The pattern is always the same: you built something valuable on rented land, and the landlord just changed the terms.

    The solution has always been the same too. Own your platform. Host your own blog. Control your own distribution. It's more work upfront, but the compounding benefits are enormous.

    When you publish on your own domain, every post strengthens your corner of the internet. Search engines index it, people bookmark it, and other sites link to it. That value accrues to you, not to some platform that might not exist in five years.

    With tools like Once Blog, owning your platform no longer means wrestling with WordPress plugins or debugging PHP. It means a clean Rails app running in a Docker container on a five dollar VPS. It means your data in a SQLite database you can back up with a single file copy.

    The web was designed to be decentralized. Every blog on its own domain is a small act of resistance against the centralization that has made the internet worse. Your words deserve a home that you control.
  BODY
  post.published_at = 3.days.ago
end
