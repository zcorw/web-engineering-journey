# Reusable Frontend Engineering

This stage follows a change in focus: from implementing one interaction to identifying recurring problems and giving them reusable interfaces.

```text
Page Implementation
→ Reusable Components
→ Framework Plugins
→ State / Architecture Abstraction
→ Framework-independent Utilities
```

## backScroll

**Problem:** Multiple list pages needed AJAX pagination and loading behavior near the bottom of the document.

**Abstraction:** A jQuery plugin with pagination settings, rendering hooks, lifecycle callbacks, and control methods.

**Key concepts:** plugin API design, request lifecycle, infinite scroll, callback contracts.

**What evolved:** A page behavior became configurable and reusable, although it remained coupled to the jQuery ecosystem.

**Original repository:** [zcorw/backScroll](https://github.com/zcorw/backScroll)

## react-return-frame

**Problem:** Modals and drawers sometimes contain several nested detail views that need forward and back navigation.

**Abstraction:** Composable React wrappers (`SingleDetail`, `MacroDetail`, and `connect`) that group views and expose navigation state and actions.

**Key concepts:** component composition, view identity, nested navigation, detail-state passing.

**What evolved:** Reuse moved from a single DOM behavior to coordination among components and an explicit navigation stack.

**Original repository:** [zcorw/react-return-frame](https://github.com/zcorw/react-return-frame)

## vue-backtrack

**Problem:** Array editing interfaces needed reliable Undo/Redo, including histories spanning several arrays.

**Abstraction:** A Vue 2 plugin that records insert, replace, delete, and swap operations and exposes single-array and grouped history controls.

**Key concepts:** operation history, immutable items, Undo/Redo, grouped state, testable state behavior.

**What evolved:** The abstraction target shifted from visible component navigation to reusable state transitions and operation semantics.

**Original repository:** [zcorw/vue-backtrack](https://github.com/zcorw/vue-backtrack)

## access-route-plugin

**Problem:** Vue administration systems repeatedly needed to construct routes and query permissions from the same authorization model.

**Abstraction:** A Vue 2 / vue-router plugin that associates route nodes with access identifiers and initializes route-aware permission state.

**Key concepts:** route metadata, authorization boundaries, plugin installation, shared infrastructure.

**What evolved:** Reuse expanded from local UI state into an application-wide architectural concern.

**Original repository:** [zcorw/access-route-plugin](https://github.com/zcorw/access-route-plugin)

## element-form-dialog

**Problem:** Enterprise forms inside dialogs repeat validation, loading, closing, and duplicate-submit handling.

**Abstraction:** A Vue 2 / Element UI dialog that defines a form contract through Promise-based `validate` and `request` methods.

**Key concepts:** async workflows, validation contracts, submission state, component slots and refs.

**What evolved:** The component captured a complete workflow and separated dialog orchestration from the form's business fields.

**Original repository:** [zcorw/element-form-dialog](https://github.com/zcorw/element-form-dialog)

## drag-modal

**Problem:** Modal movement and edge resizing were useful beyond any one Vue or React component.

**Abstraction:** A DOM utility configured by element attributes and size constraints, distributed as ES Module and UMD builds.

**Key concepts:** pointer geometry, DOM events, minimum dimensions, distribution formats.

**What evolved:** Reusable interaction logic was separated from framework component lifecycles.

**Original repository:** [zcorw/drag-modal](https://github.com/zcorw/drag-modal)

## text-select-trigger

**Problem:** Applications needed a precise text-selection callback limited to a particular DOM region.

**Abstraction:** A small JavaScript class with explicit `bind`/`unbind` lifecycle, boundary checks, mouse position, and filtering for `user-select: none` content.

**Key concepts:** Selection and Range APIs, event lifecycle, DOM boundaries, framework independence.

**What evolved:** The abstraction became smaller and more focused: a browser behavior with no framework dependency and a narrow public contract.

**Original repository:** [zcorw/text-select-trigger](https://github.com/zcorw/text-select-trigger)
