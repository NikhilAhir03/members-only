# Members Only

An exclusive clubhouse where members write anonymous posts, built for The Odin Project's
[Members Only](https://www.theodinproject.com/lessons/ruby-on-rails-members-only) project.
Anyone can read the secrets on the wall, but only signed-in members can see who wrote them.

## Features

- Sign up, sign in and sign out with [Devise](https://github.com/heartcombo/devise). Sign up also
  asks for a name, which is allowed through Devise's parameter sanitizer.
- `resources :posts, only: %i[index new create]`.
- A `before_action :authenticate_user!` protects `new` and `create`, so visitors are sent to the
  sign-in page.
- New posts are built through `current_user.posts`, so the author is always the signed-in member.
- The wall shows every post. The author's name appears only when `user_signed_in?` is true;
  otherwise it says "Written by an anonymous member".

## Data model

| Model | Columns | Notes |
| --- | --- | --- |
| `User` | `name`, `email`, `encrypted_password` (+ Devise columns) | has_many posts; name required |
| `Post` | `title`, `body`, `user_id` | belongs_to user; title and body required |

## Run it

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

Then open http://localhost:3000, join the club and share a secret. Sign out to see it go anonymous.

## Tests

```bash
bin/rails test
```

The model and request tests and RuboCop run on GitHub Actions after every push.
