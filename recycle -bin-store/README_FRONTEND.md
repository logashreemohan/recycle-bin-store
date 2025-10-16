# 🌱 Recycle Bin Sorter - Frontend Only

A pure **HTML/CSS/JavaScript** web application that helps users learn and simulate sorting recyclables into the correct categories.

## ✨ Features

- ✅ **No Backend Required** - Pure frontend, works directly in browser
- 🎮 **15 Different Items** to sort (Plastic, Metal, Paper, Glass, Organic)
- 🏆 **Score Tracking** - Earn points for correct answers
- 📚 **Educational Content** - Learn about each recycling category
- 🎨 **Beautiful UI** - Gradient designs and smooth animations
- 📱 **Responsive Design** - Works on desktop, tablet, and mobile
- 💾 **No Installation** - Just open index.html in any browser!

## 🚀 How to Run

### Option 1: Double-click to open
Simply double-click `index.html` and it will open in your default browser!

### Option 2: Open with specific browser
Right-click `index.html` → Open with → Choose your browser (Chrome, Firefox, Edge, etc.)

### Option 3: Using Live Server (for developers)
If you have VS Code or similar:
1. Install "Live Server" extension
2. Right-click `index.html`
3. Select "Open with Live Server"

## 📁 Project Structure

```
recycle-bin-store/
├── index.html          ← Main HTML page
├── style.css           ← All styling
├── app.js              ← JavaScript logic
└── README_FRONTEND.md  ← This file
```

## 🎮 How to Use

1. **Open `index.html`** in any web browser
2. **Select an item** from the dropdown menu
3. **Choose a recycling category** (Plastic, Metal, Paper, Glass, or Organic)
4. **Click "Check Answer"** to see if you're correct
5. **Earn points** for correct answers!
6. **Learn** from the educational content

## 🎯 Scoring System

- ✅ **Correct Answer**: +10 points
- ❌ **Wrong Answer**: -5 points (minimum 0)
- 📊 **Track your progress** with correct/wrong counters

## 📦 Items to Sort

**Plastic (5 items):**
- Plastic Bottle
- Plastic Container
- Yogurt Cup

**Metal (4 items):**
- Aluminum Can
- Steel Can
- Soda Can
- Jar Lid

**Paper (4 items):**
- Newspaper
- Cardboard Box
- Office Paper
- Magazine

**Glass (2 items):**
- Glass Jar
- Wine Bottle

**Organic (2 items):**
- Food Scraps
- Coffee Grounds

## 🛠️ Technologies Used

- **HTML5** - Structure
- **CSS3** - Styling with gradients and animations
- **JavaScript (Vanilla)** - Interactivity and logic
- **No frameworks** - Pure, lightweight code
- **No backend** - All client-side

## 🌟 Key Features Explained

### Score Tracking
Real-time score updates as you answer questions

### Educational Content
After each answer, learn specific tips about that recycling category

### Responsive Design
Automatically adapts to any screen size

### Smooth Animations
Fade-in effects and smooth scrolling for better UX

## 🔧 Customization

Want to add more items? Edit `app.js`:

```javascript
const items = [
    { name: "Your Item", category: "Plastic", description: "Description here" },
    // Add more items...
];
```

Want to change colors? Edit `style.css`:

```css
.category-card.plastic {
    background: linear-gradient(135deg, #YOUR-COLOR-1, #YOUR-COLOR-2);
}
```

## 📱 Browser Compatibility

Works on all modern browsers:
- ✅ Chrome
- ✅ Firefox
- ✅ Safari
- ✅ Edge
- ✅ Opera

## 🎓 Perfect For

- 🏫 Educational purposes
- 👶 Teaching kids about recycling
- 🌍 Environmental awareness programs
- 💻 Learning web development basics
- 📖 Portfolio projects

## 📝 License

Open source - feel free to use, modify, and share!

## 🌍 Make a Difference

Every time someone learns to recycle correctly, we help protect our planet! 

---

**Made with ❤️ for the environment**
