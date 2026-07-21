# Kanban Tracker

A simple Kanban board application built as a CRUD exercise in Ruby on Rails.

## Topic

A sprint-planning tool. A **Board** contains **Columns** representing workflow states (To Do, In Progress, Review, Done), and each Column holds **Cards** representing individual tasks — with a title, description, category, and a start/end date range.

## Tech Stack

- Ruby 3.3.3
- Rails 8.1.3
- MySQL
- Tailwind CSS

## Setup

1. `bundle install`
2. `rails db:create db:migrate db:seed`
3. `rails server` (or `bin/dev`)
4. Open `localhost:3000`

## Architecture

- **Board** `has_many :columns`
- **Column** `belongs_to :board`, `has_many :cards`
- **Card** `belongs_to :column` — has `title`, `task` (description), `category`, `start_date`, `end_date`
- Full CRUD is implemented on `Card` (new/create/edit/update/destroy). `Board` has `index`/`show` only — boards and columns are seeded, not created through the UI, to keep the scope focused on the core CRUD entity.
- Card **category** (`backend`, `frontend`, `devops`, `research`) drives an automatic border color on the card (`Card#color_class`), so the UI stays consistent without any manual styling per card.
- New/Edit forms share a single `_form.html.erb` partial via `form_with model: @card`, which lets Rails infer create vs. update automatically.
- Cards can be moved between columns directly from the edit form (a `column_id` select), rather than needing separate drag-and-drop logic.

## Notable Bugs Found & Fixed While Testing

Documenting these because I tested deliberately, not just "until it looked right":

- **N+1 queries on the board view** — `boards#show` was running a separate `COUNT` and `SELECT` per column for its cards. Noticed it directly in the server log; acceptable at this scale but flagged below as an optimization target.
- **Strong parameters silently dropping `category`** — updates to a card's category weren't persisting. No error was raised; Rails was just silently discarding the field because `category` was missing from `card_params`'s `permit` list. Found via `Rails.logger` (note: `puts` doesn't reliably show up when running through `bin/dev`'s multiplexed output — `Rails.logger.info` does).
- **`column_id` reaching the controller in the wrong place** — after adding a "move card to another column" select to the form, `create` still looked for `column_id` as a URL param (`params[:column_id]`) instead of inside the submitted form data (`params[:card][:column_id]`), causing a `RecordNotFound`. Fixed by building the card from `card_params` directly (`Card.new(card_params)`) instead of looking up the column separately.
- **Delete link not firing** — `link_to ..., method: :delete` doesn't trigger a real DELETE request on its own; needed `data: { turbo_method: :delete }` for Rails 7+/Turbo.
- **Missing date guard** — validated that `start_date`/`end_date` can be left blank; the custom validation only checks ordering when both are present.

## Future Improvements (Nice-to-Have)

- **N+1 optimization** — eager-load columns/cards on `boards#show` (e.g. `Board.includes(columns: :cards)`) instead of the current per-column queries.
- **Drag-and-drop** — JavaScript (Stimulus/Hotwire) for moving cards between columns visually, instead of the current edit-form select.
- **Board management via UI** — ability to create new boards from the interface, not just via `seeds.rb`.
- **One-click card creation** — a lighter-weight "quick add" button per column for a title-only card, instead of always opening the full form.
- **Automated tests (RSpec)** — model validations and controller actions were tested manually and iteratively during development; formal test coverage would be the next step for long-term maintainability.
