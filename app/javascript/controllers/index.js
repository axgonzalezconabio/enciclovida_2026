// Import and register all your controllers
import { application } from "./application"
import SearchController from "./search_controller"

// Register search controller explicitly
application.register("search", SearchController)

// Eager load other controllers if any
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)
