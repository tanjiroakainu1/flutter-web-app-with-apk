# MVC – Controllers

Controllers coordinate between **Models** (`core/models`) and **Views** (screens in `admin/`, `superadmin/`, `customer/`, `kitchen/`, `delivery_guy/`). They delegate to **Services** (`core/services`) for data and persistence.

- **Models**: `core/models/` – Order, FoodItem, ChatMessage, etc.
- **Views**: Role-based screens – admin, superadmin, customer, kitchen, delivery_guy.
- **Controllers**: `core/controllers/` – e.g. OrderController (uses MenuService).
- **Services**: `core/services/` – MenuService, ChatService; `core/auth/` – AuthService.

Screens may use controllers or services directly.
