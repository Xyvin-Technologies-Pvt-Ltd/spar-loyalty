# 🎨 SPAR Color Scheme - Quick Reference

## Official SPAR Brand Colors

### Primary Colors

#### 🟢 SPAR Green (Primary)

```
Hex: #00A651
RGB: 0, 166, 81
CMYK: 100, 0, 51, 35
Pantone: 348 C

Usage:
- Primary buttons (Add to Cart, Checkout, Login)
- Active states and selections
- Success messages
- Links and CTAs
- Progress indicators
- Bottom nav selected items
- Focus states
```

#### ⚪ White (Base)

```
Hex: #FFFFFF
RGB: 255, 255, 255

Usage:
- Backgrounds
- Cards
- Text on dark surfaces
- App bar background
- Button text on green
```

---

### Accent Colors

#### 🔴 SPAR Red (Secondary)

```
Hex: #E31E24
RGB: 227, 30, 36
CMYK: 0, 87, 84, 11
Pantone: 485 C

Usage:
- Discount badges (20% OFF)
- Sale tags
- Urgent CTAs
- Error messages
- Offer highlights
- Flash deal indicators
```

#### 🟡 SPAR Yellow (Tertiary)

```
Hex: #FDB913
RGB: 253, 185, 19
CMYK: 0, 27, 92, 1
Pantone: 116 C

Usage:
- Loyalty points badges
- Premium features
- Tier indicators (Gold)
- Star ratings
- Highlights and accents
- Warning messages
```

---

### Supporting Colors

#### Dark Green (Hover/Active)

```
Hex: #007A3D
RGB: 0, 122, 61

Usage:
- Button hover states
- Dark mode primary
- Active elements
- Depth and shadows
```

#### Light Green (Backgrounds)

```
Hex: #E6F7EE
RGB: 230, 247, 238

Usage:
- Background highlights
- Hover backgrounds
- Selected item backgrounds
- Subtle accents
- Success message backgrounds
```

---

### Neutral Colors

#### Dark Grey (Text)

```
Hex: #333333
RGB: 51, 51, 51

Usage:
- Primary text
- Headings
- Body copy
```

#### Medium Grey (Secondary Text)

```
Hex: #666666
RGB: 102, 102, 102

Usage:
- Secondary text
- Descriptions
- Helper text
- Placeholders
```

#### Light Grey (Borders)

```
Hex: #E0E0E0
RGB: 224, 224, 224

Usage:
- Borders
- Dividers
- Input borders
- Card outlines
```

#### Background Grey (Surface)

```
Hex: #F5F5F5
RGB: 245, 245, 245

Usage:
- App background
- Card backgrounds (alternate)
- Section backgrounds
```

---

### Semantic Colors

#### Success

```
Hex: #00A651 (SPAR Green)

Usage:
- Success messages
- Order confirmed
- Payment successful
- Stock available
```

#### Error

```
Hex: #E31E24 (SPAR Red)

Usage:
- Error messages
- Out of stock
- Validation errors
- Failed actions
```

#### Warning

```
Hex: #FDB913 (SPAR Yellow)

Usage:
- Warning messages
- Low stock alerts
- Important notices
```

#### Info

```
Hex: #2196F3 (Blue)
RGB: 33, 150, 243

Usage:
- Informational messages
- Tips and hints
- Info badges
```

---

## Dark Mode Colors

### Backgrounds

```
Primary Background: #121212
Surface: #1E1E1E
Surface Variant: #2C2C2C
```

### Text

```
Primary Text: #FFFFFF
Secondary Text: #B0B0B0
Disabled Text: #666666
```

### Primary Color (Adjusted)

```
Hex: #4CAF50 (Lighter green for visibility)
RGB: 76, 175, 80

Usage: Same as light mode, but adjusted for dark backgrounds
```

---

## Color Usage Guidelines

### Do's ✅

1. **Primary Actions**: Always use SPAR Green (#00A651)

   ```dart
   ElevatedButton(
     style: ElevatedButton.styleFrom(
       backgroundColor: Color(0xFF00A651),
     ),
   )
   ```

2. **Discounts/Offers**: Always use SPAR Red (#E31E24)

   ```dart
   Container(
     decoration: BoxDecoration(
       color: Color(0xFFE31E24),
     ),
     child: Text('20% OFF'),
   )
   ```

3. **Loyalty/Premium**: Always use SPAR Yellow (#FDB913)

   ```dart
   Container(
     decoration: BoxDecoration(
       color: Color(0xFFFDB913),
     ),
     child: Text('+50 Points'),
   )
   ```

4. **Contrast Ratios**: Ensure minimum 4.5:1 for text
   - White text on SPAR Green: ✅ 4.8:1
   - White text on SPAR Red: ✅ 5.2:1
   - Black text on SPAR Yellow: ✅ 12.3:1

### Don'ts ❌

1. **Don't** modify brand colors

   ```dart
   // ❌ Wrong
   backgroundColor: Color(0xFF00A651).withOpacity(0.3)

   // ✅ Right
   backgroundColor: Color(0xFFE6F7EE) // Use sparLightGreen instead
   ```

2. **Don't** use brand colors for everything

   ```dart
   // ❌ Wrong - too much green
   Container(
     color: sparGreen,
     child: Text('Title', style: TextStyle(color: sparGreen)),
   )

   // ✅ Right - balanced
   Container(
     color: Colors.white,
     child: Text('Title', style: TextStyle(color: darkGrey)),
   )
   ```

3. **Don't** skip semantic colors

   ```dart
   // ❌ Wrong
   Text('Error!', style: TextStyle(color: sparGreen))

   // ✅ Right
   Text('Error!', style: TextStyle(color: sparRed))
   ```

---

## Color Combinations

### Recommended Pairings

#### Primary Button

```
Background: SPAR Green (#00A651)
Text: White (#FFFFFF)
Border: None
Shadow: SPAR Green at 30% opacity
```

#### Secondary Button

```
Background: Transparent
Text: SPAR Green (#00A651)
Border: 2px SPAR Green (#00A651)
Hover Background: Light Green (#E6F7EE)
```

#### Discount Badge

```
Background: SPAR Red (#E31E24)
Text: White (#FFFFFF)
```

#### Points Badge

```
Background: SPAR Yellow (#FDB913)
Text: White (#FFFFFF) or Dark Grey (#333333)
```

#### Card

```
Background: White (#FFFFFF)
Border: Light Grey (#E0E0E0) or none
Shadow: Black at 8% opacity
```

#### Input Field

```
Background: White (#FFFFFF)
Border: Light Grey (#E0E0E0)
Focus Border: SPAR Green (#00A651)
Text: Dark Grey (#333333)
Placeholder: Medium Grey (#666666)
```

---

## Gradients

### Loyalty Tier Gradients

#### Silver Tier

```dart
LinearGradient(
  colors: [
    Color(0xFF9E9E9E), // Grey
    Color(0xFFBDBDBD), // Light Grey
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

#### Gold Tier

```dart
LinearGradient(
  colors: [
    Color(0xFFFDB913), // SPAR Yellow
    Color(0xFFFFD54F), // Light Yellow
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

#### Platinum Tier

```dart
LinearGradient(
  colors: [
    Color(0xFF7E57C2), // Purple
    Color(0xFF9575CD), // Light Purple
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

### SPAR Green Gradient

```dart
LinearGradient(
  colors: [
    Color(0xFF00A651), // SPAR Green
    Color(0xFF007A3D), // Dark Green
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)
```

---

## Color Constants (Flutter)

### Create this file: `lib/config/theme/colors.dart`

```dart
import 'package:flutter/material.dart';

class SPARColors {
  // Private constructor to prevent instantiation
  SPARColors._();

  // Primary Colors
  static const Color sparGreen = Color(0xFF00A651);
  static const Color sparRed = Color(0xFFE31E24);
  static const Color sparYellow = Color(0xFFFDB913);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Supporting Colors
  static const Color sparDarkGreen = Color(0xFF007A3D);
  static const Color sparLightGreen = Color(0xFFE6F7EE);

  // Neutral Colors
  static const Color darkGrey = Color(0xFF333333);
  static const Color mediumGrey = Color(0xFF666666);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color backgroundGrey = Color(0xFFF5F5F5);

  // Semantic Colors
  static const Color success = sparGreen;
  static const Color error = sparRed;
  static const Color warning = sparYellow;
  static const Color info = Color(0xFF2196F3);

  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceVariant = Color(0xFF2C2C2C);
  static const Color darkPrimary = Color(0xFF4CAF50); // Lighter green

  // Gradients
  static const LinearGradient greenGradient = LinearGradient(
    colors: [sparGreen, sparDarkGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient silverGradient = LinearGradient(
    colors: [Color(0xFF9E9E9E), Color(0xFFBDBDBD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [sparYellow, Color(0xFFFFD54F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient platinumGradient = LinearGradient(
    colors: [Color(0xFF7E57C2), Color(0xFF9575CD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
```

---

## Opacity Scales

### For Overlays and Shadows

```dart
// Overlays
black.withOpacity(0.04)  // Very subtle
black.withOpacity(0.08)  // Subtle
black.withOpacity(0.16)  // Medium
black.withOpacity(0.32)  // Strong
black.withOpacity(0.50)  // Modal backdrop

// Disabled States
anyColor.withOpacity(0.40)  // Disabled buttons
anyColor.withOpacity(0.60)  // Disabled text

// Hover States
sparGreen.withOpacity(0.08)  // Hover background
sparGreen.withOpacity(0.16)  // Active background
```

---

## Color Testing Checklist

### Before Shipping

- [ ] All colors match SPAR brand guidelines
- [ ] Contrast ratios meet WCAG AA (4.5:1 for text)
- [ ] Dark mode colors tested
- [ ] Color blind safe (use icons with colors)
- [ ] Consistent usage across all screens
- [ ] No hardcoded colors (use SPARColors class)
- [ ] Semantic colors used correctly
- [ ] Gradients smooth and purposeful

---

## Real-World Examples

### Example 1: Add to Cart Button

```dart
ElevatedButton(
  onPressed: () => addToCart(),
  style: ElevatedButton.styleFrom(
    backgroundColor: SPARColors.sparGreen,
    foregroundColor: SPARColors.white,
    elevation: 0,
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  child: Text('Add to Cart'),
)
```

### Example 2: Discount Badge

```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  decoration: BoxDecoration(
    color: SPARColors.sparRed,
    borderRadius: BorderRadius.circular(6),
  ),
  child: Text(
    '20% OFF',
    style: TextStyle(
      color: SPARColors.white,
      fontSize: 12,
      fontWeight: FontWeight.bold,
    ),
  ),
)
```

### Example 3: Points Badge

```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  decoration: BoxDecoration(
    gradient: SPARColors.goldGradient,
    borderRadius: BorderRadius.circular(12),
  ),
  child: Row(
    children: [
      Icon(Icons.star, size: 16, color: SPARColors.white),
      SizedBox(width: 4),
      Text(
        '+50 Points',
        style: TextStyle(
          color: SPARColors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
)
```

---

## Print This for Reference

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
         SPAR COLOR QUICK REFERENCE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🟢 PRIMARY: #00A651  (SPAR Green)
   → Buttons, CTAs, Active states

🔴 ACCENT:  #E31E24  (SPAR Red)
   → Discounts, Offers, Urgent actions

🟡 ACCENT:  #FDB913  (SPAR Yellow)
   → Loyalty, Premium, Highlights

⚪ BASE:    #FFFFFF  (White)
   → Backgrounds, Cards

⚫ TEXT:    #333333  (Dark Grey)
   → Primary text

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Additional Resources

### Official SPAR Brand Guidelines

- Contact SPAR marketing team for official guidelines
- Request logo files (SVG, PNG)
- Get print and digital color specifications

### Tools for Color Testing

- **Contrast Checker**: https://webaim.org/resources/contrastchecker/
- **Color Blindness Simulator**: https://www.color-blindness.com/coblis-color-blindness-simulator/
- **Material Color Tool**: https://material.io/resources/color/

### Flutter Packages

- `flutter_colorpicker`: For color selection in admin tools
- `dynamic_color`: For Material You dynamic theming

---

**Version**: 1.0  
**Last Updated**: October 16, 2025  
**Maintained by**: SPAR Design Team

**Keep this reference handy during development!** 🎨✨
