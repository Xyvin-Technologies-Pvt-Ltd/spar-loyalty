# 🧩 SPAR Design Components Specification

## Component Library Reference

This document provides detailed specifications for all reusable components in the SPAR app.

---

## 🎨 Color Tokens

### Primary Colors

```dart
// Light Theme
static const sparGreen = Color(0xFF00A651);      // Primary brand
static const sparRed = Color(0xFFE31E24);        // Accent/Offers
static const sparYellow = Color(0xFFFDB913);     // Loyalty/Premium
static const sparDarkGreen = Color(0xFF007A3D);  // Hover/Active states
static const sparLightGreen = Color(0xFFE6F7EE); // Backgrounds

// Neutrals
static const white = Color(0xFFFFFFFF);
static const black = Color(0xFF000000);
static const darkGrey = Color(0xFF333333);
static const mediumGrey = Color(0xFF666666);
static const lightGrey = Color(0xFFE0E0E0);
static const backgroundGrey = Color(0xFFF5F5F5);

// Semantic
static const success = Color(0xFF00A651);
static const error = Color(0xFFE31E24);
static const warning = Color(0xFFFDB913);
static const info = Color(0xFF2196F3);

// Dark Theme
static const darkBackground = Color(0xFF121212);
static const darkSurface = Color(0xFF1E1E1E);
static const darkSurfaceVariant = Color(0xFF2C2C2C);
static const darkPrimary = Color(0xFF4CAF50);    // Lighter green for dark mode
```

---

## 🔘 Buttons

### 1. Primary Button (Green)

```dart
class SPARPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;

  // Design Specs:
  // Background: sparGreen (#00A651)
  // Text: White, 16px, SemiBold
  // Padding: 16px vertical, 24px horizontal
  // Border Radius: 12px
  // Height: 56px
  // Shadow: Elevation 2
  // Hover: darken 10%
  // Active: scale 0.98
  // Disabled: 40% opacity
}
```

**Usage**: Add to Cart, Checkout, Place Order, Login

### 2. Secondary Button (Outlined Green)

```dart
class SPARSecondaryButton extends StatelessWidget {
  // Design Specs:
  // Background: Transparent
  // Border: 2px solid sparGreen
  // Text: sparGreen, 16px, SemiBold
  // Padding: 16px vertical, 24px horizontal
  // Border Radius: 12px
  // Height: 56px
  // Hover: sparLightGreen background
  // Active: scale 0.98
}
```

**Usage**: Buy Now, Cancel, Back actions

### 3. Text Button

```dart
class SPARTextButton extends StatelessWidget {
  // Design Specs:
  // Background: Transparent
  // Text: sparGreen, 14px, Medium
  // Padding: 8px vertical, 12px horizontal
  // No border
  // Hover: underline
  // Active: scale 0.95
}
```

**Usage**: See All, View More, Learn More

### 4. Icon Button

```dart
class SPARIconButton extends StatelessWidget {
  // Design Specs:
  // Size: 44x44 dp (touch target)
  // Icon Size: 24px
  // Background: Transparent or sparLightGreen (if contained)
  // Border Radius: 22px (circular)
  // Ripple: sparGreen at 20% opacity
  // Active: scale 0.95
}
```

**Usage**: Back, Close, More, Share, Wishlist

### 5. Floating Action Button

```dart
class SPARFloatingButton extends StatelessWidget {
  // Design Specs:
  // Size: 56x56 dp
  // Background: sparGreen
  // Icon: White, 24px
  // Elevation: 4
  // Border Radius: 28px
  // Shadow: Elevation 4 with sparGreen tint
}
```

**Usage**: Cart (floating), Add Product, Create New

---

## 📦 Cards

### 1. Product Card (Grid)

```dart
class ProductCard extends StatelessWidget {
  // Design Specs:
  // Width: 170dp
  // Background: White
  // Border Radius: 16px
  // Padding: 12px
  // Shadow: Elevation 2

  // Structure:
  // - Image (16:9 ratio, rounded 12px)
  // - Wishlist icon (top right, absolute)
  // - Discount badge (top left, red background)
  // - Product name (2 lines, 14px, Medium)
  // - Weight (12px, grey)
  // - Price row:
  //   - Original (12px, grey, strikethrough)
  //   - Discounted (16px, sparGreen, bold)
  // - Add button (full width, 36px height)
}
```

### 2. Horizontal Product Card

```dart
class HorizontalProductCard extends StatelessWidget {
  // Design Specs:
  // Height: 120dp
  // Background: White
  // Border Radius: 12px
  // Padding: 12px

  // Structure (Left to Right):
  // - Image (100x100, rounded 8px)
  // - Content (flex):
  //   - Name (2 lines)
  //   - Rating + reviews
  //   - Price
  //   - Add button
}
```

### 3. Cart Item Card

```dart
class CartItemCard extends StatelessWidget {
  // Design Specs:
  // Background: White
  // Border Radius: 12px
  // Padding: 16px
  // Margin: 8px vertical

  // Structure:
  // - Image (80x80, left)
  // - Details (center, flex):
  //   - Name
  //   - Weight
  //   - Price per unit
  // - Stepper (bottom)
  // - Remove icon (top right)

  // Swipe Actions:
  // - Left: Delete (red)
  // - Right: Wishlist (yellow)
}
```

### 4. Order Card

```dart
class OrderCard extends StatelessWidget {
  // Design Specs:
  // Background: White
  // Border Radius: 16px
  // Padding: 16px
  // Margin: 12px
  // Border: 2px solid sparLightGreen (if active)

  // Structure:
  // - Header:
  //   - Order ID + Date
  //   - Status badge (right)
  // - Items preview (thumbnails)
  // - Total amount
  // - ETA (if active)
  // - Actions:
  //   - Track Order / View Details
  //   - Reorder
}
```

### 5. Loyalty Card

```dart
class LoyaltyCard extends StatelessWidget {
  // Design Specs:
  // Width: Full width - 32px margin
  // Height: 200dp
  // Background: Gradient based on tier
  // Border Radius: 20px
  // Padding: 24px
  // Shadow: Elevation 4 with tier color tint

  // Structure:
  // - SPAR logo (top left, white)
  // - Tier badge (top right)
  // - Points (center, large)
  // - "Points" label
  // - QR code (bottom right, optional)
  // - Member since (bottom left)

  // Tier Gradients:
  // - Silver: Grey to Light Grey
  // - Gold: Amber to Yellow
  // - Platinum: Purple to Deep Purple
}
```

### 6. Offer Card

```dart
class OfferCard extends StatelessWidget {
  // Design Specs:
  // Background: sparRed gradient
  // Border Radius: 16px
  // Padding: 20px
  // Text: White

  // Structure:
  // - Icon (left, large)
  // - Content:
  //   - Offer title (18px, bold)
  //   - Description (14px)
  //   - Timer (if applicable)
  // - Arrow icon (right)
}
```

---

## 📝 Input Fields

### 1. Text Input

```dart
class SPARTextField extends StatelessWidget {
  // Design Specs:
  // Background: White
  // Border: 1px solid lightGrey
  // Border Radius: 12px
  // Height: 56px
  // Padding: 16px horizontal
  // Text: 16px, Regular
  // Label: 12px, Medium, grey (floating)
  // Focus: 2px solid sparGreen border
  // Error: 2px solid error border
  // Icon: 24px (leading/trailing)
}
```

### 2. Search Bar

```dart
class SPARSearchBar extends StatelessWidget {
  // Design Specs:
  // Background: backgroundGrey
  // Border: None
  // Border Radius: 24px (pill shape)
  // Height: 48px
  // Padding: 16px horizontal
  // Text: 16px, Regular
  // Placeholder: mediumGrey
  // Icon: Search (left, 24px)
  // Clear button (right, when text entered)
  // Focus: Light shadow
}
```

### 3. Stepper (Quantity Selector)

```dart
class SPARStepper extends StatelessWidget {
  // Design Specs:
  // Background: backgroundGrey
  // Border Radius: 8px
  // Height: 40px
  // Structure:
  // - Minus button (40x40, left)
  // - Quantity text (center, 16px, bold)
  // - Plus button (40x40, right)
  // Buttons:
  //   - Icon: 18px
  //   - Color: sparGreen
  //   - Active: sparLightGreen background
  //   - Disabled: 40% opacity
}
```

---

## 🏷️ Badges & Labels

### 1. Discount Badge

```dart
class DiscountBadge extends StatelessWidget {
  // Design Specs:
  // Background: sparRed
  // Text: White, 12px, Bold
  // Padding: 4px horizontal, 6px vertical
  // Border Radius: 6px
  // Position: Absolute top-left on product images
  // Format: "XX% OFF"
}
```

### 2. Status Badge

```dart
class StatusBadge extends StatelessWidget {
  // Design Specs:
  // Background: Based on status
  //   - Success: sparLightGreen
  //   - Warning: sparYellow at 20% opacity
  //   - Error: sparRed at 20% opacity
  //   - Info: info at 20% opacity
  // Text: Matching dark color, 12px, Medium
  // Padding: 6px horizontal, 4px vertical
  // Border Radius: 12px (pill)
  // Icon: Optional, 16px (left)
}
```

### 3. Loyalty Tier Badge

```dart
class TierBadge extends StatelessWidget {
  // Design Specs:
  // Background: Tier color
  // Text: White, 10px, Bold, uppercase
  // Padding: 8px horizontal, 4px vertical
  // Border Radius: 8px
  // Icon: Star (left, 14px)
}
```

### 4. Points Badge

```dart
class PointsBadge extends StatelessWidget {
  // Design Specs:
  // Background: sparYellow gradient
  // Text: White, 12px, Bold
  // Padding: 8px horizontal, 6px vertical
  // Border Radius: 12px
  // Icon: Star (left, 16px)
  // Format: "+XX Points"
}
```

---

## 🧭 Navigation

### 1. Bottom Navigation Bar

```dart
class SPARBottomNav extends StatelessWidget {
  // Design Specs:
  // Background: White (light), darkSurface (dark)
  // Height: 68px
  // Shadow: Elevation 8
  // Items: 5 tabs
  // Selected:
  //   - Icon: sparGreen, 28px
  //   - Label: sparGreen, 12px, SemiBold
  //   - Indicator: 4px height, full width, sparGreen
  // Unselected:
  //   - Icon: mediumGrey, 24px
  //   - Label: mediumGrey, 12px, Regular

  // Tabs:
  // 1. Home (home icon)
  // 2. Categories (grid icon)
  // 3. Offers (tag icon)
  // 4. Orders (package icon)
  // 5. Profile (person icon)
}
```

### 2. App Bar

```dart
class SPARAppBar extends StatelessWidget implements PreferredSizeWidget {
  // Design Specs:
  // Background: White (light), darkSurface (dark)
  // Height: 56px + status bar
  // Elevation: 0 (flat), 2 on scroll
  // Title: 20px, SemiBold
  // Leading: Back icon (if applicable)
  // Actions: Icon buttons (44x44 touch targets)

  // Variants:
  // - Default: Title + actions
  // - Search: Search bar embedded
  // - Logo: SPAR logo + location
}
```

### 3. Tabs

```dart
class SPARTabs extends StatelessWidget {
  // Design Specs:
  // Background: Transparent
  // Height: 48px
  // Tab:
  //   - Text: 14px, Medium
  //   - Padding: 16px horizontal
  //   - Selected: sparGreen text + 2px bottom indicator
  //   - Unselected: mediumGrey text
  // Indicator:
  //   - Height: 2px
  //   - Color: sparGreen
  //   - Width: Full tab width
}
```

---

## 📊 Data Display

### 1. Rating Display

```dart
class RatingDisplay extends StatelessWidget {
  // Design Specs:
  // Star size: 16px
  // Color: sparYellow (filled), lightGrey (empty)
  // Rating text: 14px, SemiBold, next to stars
  // Review count: 12px, grey, in parentheses
  // Format: ⭐⭐⭐⭐⭐ 4.5 (234)
}
```

### 2. Price Display

```dart
class PriceDisplay extends StatelessWidget {
  // Design Specs:
  // Current price:
  //   - Size: 18px (card), 24px (detail)
  //   - Weight: Bold
  //   - Color: sparGreen
  //   - Prefix: "OMR "
  // Original price:
  //   - Size: 14px (card), 16px (detail)
  //   - Weight: Regular
  //   - Color: mediumGrey
  //   - Style: Strikethrough
  // Savings:
  //   - Format: "Save OMR XX"
  //   - Size: 12px
  //   - Color: sparRed
  //   - Weight: Medium
}
```

### 3. Progress Bar

```dart
class SPARProgressBar extends StatelessWidget {
  // Design Specs:
  // Height: 8px
  // Background: lightGrey
  // Foreground: sparGreen gradient
  // Border Radius: 4px
  // Animation: Smooth transition
  // Label: Above/below (optional)
}
```

### 4. Timer Countdown

```dart
class CountdownTimer extends StatelessWidget {
  // Design Specs:
  // Background: sparRed or sparYellow
  // Text: White, 14px, Bold
  // Padding: 8px horizontal, 6px vertical
  // Border Radius: 8px
  // Icon: Clock (left, 16px)
  // Format: "Ends in 02:34:56"
  // Updates: Every second
}
```

---

## 🎭 Modals & Dialogs

### 1. Bottom Sheet

```dart
class SPARBottomSheet extends StatelessWidget {
  // Design Specs:
  // Background: White (light), darkSurface (dark)
  // Border Radius: 24px (top corners only)
  // Max Height: 90% of screen
  // Handle: 40x4 dp, centered, grey
  // Padding: 20px
  // Shadow: Elevation 16
  // Backdrop: Black at 50% opacity
  // Animation: Slide up from bottom
}
```

### 2. Alert Dialog

```dart
class SPARAlertDialog extends StatelessWidget {
  // Design Specs:
  // Background: White (light), darkSurface (dark)
  // Border Radius: 20px
  // Width: 90% of screen, max 400dp
  // Padding: 24px
  // Title: 20px, SemiBold, center aligned
  // Content: 16px, Regular, center aligned
  // Actions: Horizontal, right aligned
  // Shadow: Elevation 8
  // Backdrop: Black at 50% opacity
}
```

### 3. Toast/Snackbar

```dart
class SPARToast extends StatelessWidget {
  // Design Specs:
  // Background: darkGrey (90% opacity)
  // Text: White, 14px, Medium
  // Padding: 16px horizontal, 12px vertical
  // Border Radius: 8px
  // Position: Bottom, 80dp from bottom
  // Duration: 3 seconds
  // Icon: Optional, 20px (left)
  // Action: Optional, sparYellow text (right)
}
```

---

## 🎨 Loading States

### 1. Skeleton Loader

```dart
class SkeletonLoader extends StatelessWidget {
  // Design Specs:
  // Base color: lightGrey
  // Highlight color: backgroundGrey
  // Animation: Shimmer effect, sparLightGreen tint
  // Border Radius: Match content shape
  // Duration: 1.5 seconds loop
}
```

### 2. Spinner

```dart
class SPARSpinner extends StatelessWidget {
  // Design Specs:
  // Size: 40x40 dp (default), 24x24 (small), 64x64 (large)
  // Color: sparGreen
  // Style: Circular, Material Design
  // Background: Optional overlay
}
```

### 3. Pull to Refresh

```dart
class SPARRefreshIndicator extends StatelessWidget {
  // Design Specs:
  // Color: sparGreen
  // Background: White circle with shadow
  // Animation: Circular spinner → SPAR logo pulse
  // Trigger distance: 80dp
}
```

---

## 🎬 Empty States

### Empty Cart

- **Illustration**: Shopping cart with leaves (brand themed)
- **Title**: "Your cart is empty"
- **Subtitle**: "Add products to get started"
- **CTA**: "Start Shopping" (primary button)

### No Orders

- **Illustration**: Package with checkmark
- **Title**: "No orders yet"
- **Subtitle**: "Your orders will appear here"
- **CTA**: "Browse Products"

### No Search Results

- **Illustration**: Magnifying glass with question mark
- **Title**: "No results found"
- **Subtitle**: "Try different keywords"
- **CTA**: "Clear filters" or "Browse categories"

### No Wishlist Items

- **Illustration**: Heart with plus icon
- **Title**: "Your wishlist is empty"
- **Subtitle**: "Save items you love"
- **CTA**: "Explore Products"

---

## 🖼️ Image Specifications

### Product Images

- **Aspect Ratio**: 1:1 (square) or 4:3
- **Resolution**: Min 800x800 px
- **Format**: WebP (preferred), JPEG, PNG
- **Background**: White or transparent
- **Compression**: Optimized for web

### Banner Images

- **Aspect Ratio**: 16:9 or 2:1
- **Resolution**: Min 1200x600 px
- **Format**: WebP (preferred), JPEG
- **Text**: Readable on mobile
- **File Size**: < 200KB

### Icons

- **Size**: 24x24 dp (standard), 48x48 dp (large)
- **Format**: SVG (preferred), PNG (2x, 3x)
- **Style**: Material Design, rounded corners
- **Color**: Single color (tintable)

---

## 📱 Responsive Breakpoints

### Mobile

- **Small**: 320 - 360 dp (narrow phones)
- **Medium**: 360 - 400 dp (standard phones)
- **Large**: 400+ dp (large phones)

### Tablet

- **Small**: 600 - 720 dp
- **Large**: 720+ dp

### Design Considerations

- **Touch Targets**: Min 44x44 dp
- **Margins**: 16dp (mobile), 24dp (tablet)
- **Grid**: 2 columns (mobile), 3-4 columns (tablet)
- **Font Scaling**: Support up to 200%

---

## ♿ Accessibility Checklist

### Visual

- ✅ Contrast ratio min 4.5:1 for text
- ✅ Contrast ratio min 3:1 for UI elements
- ✅ Focus indicators visible (2px outline)
- ✅ Text scalable up to 200%
- ✅ Color not sole indicator (use icons/text too)

### Interaction

- ✅ Touch targets min 44x44 dp
- ✅ Keyboard navigation support
- ✅ Swipe gestures have button alternatives
- ✅ Haptic feedback for important actions
- ✅ Clear error messages

### Content

- ✅ Alt text for all images
- ✅ Semantic labels for screen readers
- ✅ Proper heading hierarchy
- ✅ Status announcements
- ✅ RTL support for Arabic

---

## 🎯 Component Usage Guidelines

### Do's ✅

- Use components consistently across the app
- Follow spacing and sizing guidelines
- Maintain brand colors
- Test on multiple devices
- Support dark mode
- Provide loading states
- Handle errors gracefully

### Don'ts ❌

- Don't modify component structure without reason
- Don't use custom colors outside design system
- Don't skip accessibility features
- Don't use tiny touch targets
- Don't hardcode strings (use localization)
- Don't ignore edge cases (empty states, errors)

---

**Component Library Version**: 1.0.0  
**Last Updated**: October 2025  
**Maintained by**: SPAR Design Team
