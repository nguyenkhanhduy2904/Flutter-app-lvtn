# UI Kit (derived from the code; update when it changes)

## Stack and theme
- `shadcn_ui` 0.59.0 via `ShadApp.router` in `lib/main.dart`. Light and dark both use `ShadSlateColorScheme`.
- Mode: `appThemeModeProvider` (`lib/share/provider/app_theme_mode_provider.dart`), default `system`, saved in SharedPreferences. Picker: `theme_setting_page.dart`.
- No overrides for radius, font or text theme. Package defaults apply: radius 6, Geist font.
- Dark mode is automatic when you use theme colors. Raw `Colors.*` do not adapt.
- Read the theme with `ShadTheme.of(context)`. Strings: `context.l10n` (`lib/l10n/l10n_ext.dart`, en + vi).

## Colors and text (names used in the code)
- `theme.colorScheme`: `primary`, `primaryForeground`, `mutedForeground`, `muted`, `foreground`, `background`, `border`, `destructive`, `card`.
- Added by the app (`lib/share/theme/app_colors.dart`, import it to use them), each with a `...Foreground` for content on a fill: `warning` (needs attention, nothing failed), `positive` (success, healthy), `special` (rare: only when no other color fits). Errors stay `destructive`.
- `theme.textTheme`: `muted` (most used), `small`, `large`, `p`, `h4`, `h3`. Add weight with `copyWith(fontWeight: ...)`.
- Do not use Material `titleMedium`, `bodySmall` etc. in new code (see Known gaps).

## Spacing and radius (convention only, no tokens in code)
- Page and card padding 16. Gaps 4 / 8 / 12 / 16 / 24 (`SizedBox` or `spacing:`). List row padding `horizontal 16, vertical 6`.
- Radius: shadcn default 6. Custom containers use 8 or 12 (`ProductCard` 12, image thumbs 8). `AppSection` uses 18.

## Widgets (`lib/share/ui/new_component/`)
| Widget | Wraps | Use when |
|---|---|---|
| `AppButton` + `AppButtonVariant` | `ShadButton` | Any button. Variants: primary, secondary, outline, ghost, destructive, link |
| `AppInputField`, `AppForm` | `ShadInputFormField`, `ShadForm` | Text input with validator inside a form (`GlobalKey<ShadFormState>`) |
| `AppSingleSelect`, `AppMultipleSelect`, `AppSelectOption` | `ShadSelectFormField` | Select one or many. Multi supports search and load-more |
| `AppSwitch` | `ShadSwitchFormField` | Toggle in a form (no current users) |
| `AppDialog.show` | `showShadDialog` | Open dialogs. Content is a `ShadDialog` |
| `AppToast.success` / `.error` | `ShadToaster` | Feedback after an action (`ShadToaster` is set in `main.dart`) |
| `AppCard` | `ShadCard` | Titled card with footer |
| `AppSection` | Material container | Titled block on detail pages |
| `AppInfoRow` | `Row` | Icon, small label and value, optional `trailing` (order detail pages) |
| `AppLabelValueRow` | `Row` | Label left, value right: prices, payment (order detail pages) |
| `AppFitTabs<T>` | `ShadTabs` | Filter tabs that scroll when labels don't fit (order list pages) |
| `AppSeparator` | `ShadSeparator` | Divider, horizontal or vertical |
| `AppTable` + `AppTableColumn<T>` | `ShadTable` | Admin lists. Shows `noDataAvailable` when empty |
| `AppPaginate` | `AppButton` | Page back/next row (1-based). On every paginated list, never hidden: pass `enabled: false` when it can't be used |
| `AppAvatar` | `ShadAvatar` | User image |
| `AppAppBar`, `AppBackButton` | `AppBar`, `IconButton` | Every page. Back button pops, or goes to `fallbackRoute` |
| `AppLoadingOverlay` | `ModalBarrier` | Block a screen while loading (`isLoading`, `child`) |
| `AppImagePicker` | `image_picker` | Multi-image picking and preview |
| `AppBottomNav`, `specialize/main_shell.dart` | `NavigationBar` | Customer shell (home, vouchers, orders, profile) |

Domain widgets (`specialize/`): `ProductCard` (grid), `ProductItem` (row, `ShadItem`; optional `statusIcon`, `priceWidth`, `trailing`), `ProductCartItem`, `ProductImageCarousel`, `OrderSummaryItem` (order list card with status badge), `OrderProgressBar` (4 steps or a failure notice), `voucher/*` (voucher form fields).
`ShadItem.outline`, `ShadBadge`, `ShadIconButton`, `ShadRadioGroup` are used directly in pages when no wrapper exists.

## Page pattern
- `Scaffold` + `AppAppBar(title, leading: AppBackButton())`; body wrapped in `AppLoadingOverlay` for loading.
- Lists: `RefreshIndicator` + `ListView`. An empty list stays scrollable so pull-to-refresh works.
- Pagination: always render `AppPaginate` (loading, empty, error, single page included). Don't wrap it in a condition or return `SizedBox.shrink()`; disable it instead.
- Failure: centered `AppButton.outline` with `l10n.retry`. Feedback: `AppToast`. Confirmation and forms in dialogs: `AppDialog.show`.
- State comes from `ref.watch(<x>ViewModelProvider)`. Initial load in `initState` via `Future.microtask`.

## Reference pages (match these before building)
- List + filters + empty + refresh: `feature/order/presentation/view_page/order_history_page.dart`
- Detail with sections: `.../order_detail_page.dart` (`AppSection`, `OrderProgressBar`)
- Form: `feature/user/presentation/view_page/profile_edit_page.dart` (`AppForm`, `AppInputField`, `AppButton`)
- Settings list: `.../theme_setting_page.dart`
- `ShadItem` list + dialog: `feature/voucher/presentation/view_page/my_voucher_list_view_page.dart`
- Admin list rows + filter + pagination: `feature/product/new_presentation/view_page/product_management_page.dart` (`ProductItem` under a column header)
- Admin list rows + search + form dialog + pagination: `.../tag_management_page.dart` (`ShadItem` rows), `.../tag_form_dialog.dart`
- Avoid as references (large, mixed theme APIs): `order_preview_page.dart`, `product_detail_page.dart`, `customer_homepage.dart`.

## Folders
- `lib/feature/<name>/{data,presentation}`; presentation = `state/`, `view_model/` (or `vm/`), `view_page/` (or `view/`).
- Use `view_page/` and `new_presentation/`. `view/` and `presentation/` in product, ingredient, branch, auth are older.
- Shared UI: `lib/share/ui/new_component/` is current. `lib/share/ui/component/` is legacy.

## Known gaps (do not copy; no replacement defined yet)
- Legacy `ui/component/` still imported by 11 files, incl. `new_presentation/product_form_page.dart`.
- No spacing or radius tokens. Hardcoded colors (not yet moved to theme colors): `Colors.red` (`order_preview_page.dart:192,430`, `profile_page.dart:134`), `Colors.green.shade600` (`order_detail_page.dart:196`), `Colors.black26` (`app_loading_overlay.dart`).
- Hardcoded `fontSize` (9 places): `order_preview_page.dart:498`, `product_cart_item.dart:147,202`, `app_section.dart`, others.
- Hardcoded English text: select placeholders in `app_single_select.dart`, `app_multiple_select.dart`.
- Mixed APIs: `Theme.of` (30 files) vs `ShadTheme.of` (26). `ShadCard` direct (9) vs `AppCard` (3). `ShadButton` direct (20) vs `AppButton`.
- `AppSection` is custom Material, not shadcn, radius 18. `AppSwitch` unused.
- Icons mixed: `Icons.*` (68) and `LucideIcons.*` (47).
- Old pages use `SnackBar` instead of `AppToast`. `lib/share/ui/showcase_page.dart` is an empty stub; the real one is `feature/showcase/presentation/view/widget_showcase_page.dart`.
