// Recycling items database
const items = [
    { name: "Plastic Bottle", category: "Plastic", description: "Clean and dry plastic bottles" },
    { name: "Aluminum Can", category: "Metal", description: "Soda and beverage cans" },
    { name: "Newspaper", category: "Paper", description: "Old newspapers and magazines" },
    { name: "Glass Jar", category: "Glass", description: "Clean glass jars and bottles" },
    { name: "Cardboard Box", category: "Paper", description: "Flattened cardboard boxes" },
    { name: "Food Scraps", category: "Organic", description: "Fruit and vegetable waste" },
    { name: "Steel Can", category: "Metal", description: "Tin cans and steel containers" },
    { name: "Plastic Container", category: "Plastic", description: "Food storage containers" },
    { name: "Office Paper", category: "Paper", description: "White and colored paper" },
    { name: "Wine Bottle", category: "Glass", description: "Empty glass bottles" },
    { name: "Yogurt Cup", category: "Plastic", description: "Clean plastic yogurt containers" },
    { name: "Soda Can", category: "Metal", description: "Aluminum beverage cans" },
    { name: "Magazine", category: "Paper", description: "Glossy magazines and catalogs" },
    { name: "Jar Lid", category: "Metal", description: "Metal lids from jars" },
    { name: "Coffee Grounds", category: "Organic", description: "Used coffee grounds and filters" }
];

// Educational content for each category
const educationalContent = {
    Plastic: "Plastic items should be clean and dry. Look for recycling symbols #1-7. Most communities accept bottles and containers. Remember to remove caps and rinse thoroughly!",
    Metal: "Metal cans are infinitely recyclable! Rinse them out and remove labels if possible. Steel and aluminum are both valuable recyclables that save energy when recycled.",
    Paper: "Paper products are great for recycling! Keep them dry and remove any plastic windows or tape. Flatten boxes to save space. Avoid contaminating with food or grease.",
    Glass: "Glass can be recycled endlessly without loss of quality. Remove caps and lids, and rinse containers before recycling. Different colored glass may need to be separated.",
    Organic: "Organic waste can be composted to create nutrient-rich soil. This includes food scraps, yard waste, and plant materials. Composting reduces landfill waste and helps your garden!"
};

// Score tracking
let score = 0;
let correctCount = 0;
let wrongCount = 0;

// Initialize the app
function init() {
    populateItemsDropdown();
    setupFormHandler();
    resetRadios();
}

// Populate dropdown with items
function populateItemsDropdown() {
    const select = document.getElementById('itemName');
    items.forEach(item => {
        const option = document.createElement('option');
        option.value = item.name;
        option.textContent = item.name;
        select.appendChild(option);
    });
}

// Setup form submission handler
function setupFormHandler() {
    const form = document.getElementById('sortingForm');
    form.addEventListener('submit', function(e) {
        e.preventDefault();
        checkAnswer();
    });

    // Reset radio buttons when item changes
    const itemSelect = document.getElementById('itemName');
    itemSelect.addEventListener('change', resetRadios);
}

// Reset radio buttons
function resetRadios() {
    const radios = document.querySelectorAll('input[name="category"]');
    radios.forEach(radio => radio.checked = false);
}

// Check the user's answer
function checkAnswer() {
    const selectedItemName = document.getElementById('itemName').value;
    const selectedCategory = document.querySelector('input[name="category"]:checked');

    if (!selectedItemName || !selectedCategory) {
        alert('Please select both an item and a category!');
        return;
    }

    const selectedCategoryValue = selectedCategory.value;
    const item = items.find(i => i.name === selectedItemName);

    if (!item) {
        alert('Item not found!');
        return;
    }

    const isCorrect = item.category === selectedCategoryValue;

    // Update score
    if (isCorrect) {
        score += 10;
        correctCount++;
    } else {
        score = Math.max(0, score - 5);
        wrongCount++;
    }

    updateScoreDisplay();
    showResult(isCorrect, item, selectedCategoryValue);
}

// Update score display
function updateScoreDisplay() {
    document.getElementById('score').textContent = score;
    document.getElementById('correct').textContent = correctCount;
    document.getElementById('wrong').textContent = wrongCount;
}

// Show result
function showResult(isCorrect, item, selectedCategory) {
    const resultSection = document.getElementById('resultSection');
    const resultBox = document.getElementById('resultBox');
    const resultMessage = document.getElementById('resultMessage');
    const resultItem = document.getElementById('resultItem');
    const resultSelected = document.getElementById('resultSelected');
    const resultCorrect = document.getElementById('resultCorrect');
    const resultFeedback = document.getElementById('resultFeedback');
    const eduTitle = document.getElementById('eduTitle');
    const eduContent = document.getElementById('eduContent');

    // Set result class
    resultBox.className = 'result-box ' + (isCorrect ? 'correct' : 'incorrect');

    // Set message
    if (isCorrect) {
        resultMessage.textContent = '✅ Correct! Well done!';
        resultFeedback.innerHTML = '<p>🎉 Great job! You\'re helping the environment!</p>';
    } else {
        resultMessage.textContent = '❌ Incorrect! Try again!';
        resultFeedback.innerHTML = '<p>💪 Don\'t worry! Keep learning and you\'ll get better at sorting!</p>';
    }

    // Set details
    resultItem.textContent = item.name;
    resultSelected.textContent = selectedCategory;
    resultCorrect.textContent = item.category;

    // Set educational content
    eduTitle.textContent = `📚 Learn More About ${item.category} Recycling`;
    eduContent.innerHTML = `<p>${educationalContent[item.category]}</p>`;

    // Show result section with smooth scroll
    resultSection.style.display = 'block';
    resultSection.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

// Reset form
function resetForm() {
    const form = document.getElementById('sortingForm');
    form.reset();
    document.getElementById('resultSection').style.display = 'none';
    document.getElementById('itemName').scrollIntoView({ behavior: 'smooth', block: 'center' });
}

// Initialize when page loads
window.addEventListener('DOMContentLoaded', init);
